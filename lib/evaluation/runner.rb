# frozen_string_literal: true
require 'json'
require 'digest'
require 'fileutils'
require 'optparse'
require 'securerandom'
require 'time'
require 'monitor'
require_relative '../bench/process'
require_relative 'docker'
require_relative 'report'

module Evaluation
  class Runner
    def initialize(base, commands: Bench::Commands.new, docker_class: Docker)
      @base, @commands, @docker_class = base, commands, docker_class
      @lock = Monitor.new
    end

    def cli(argv)
      options = {campaigns: [], phases: %w[v1 v2]}
      parser = OptionParser.new do |p|
        p.banner = 'Usage: ruby evaluate.rb --campaign RESULTS_DIR [options]'
        p.on('--campaign DIR', 'Generation campaign; repeat to combine frozen corpora') { |v| options[:campaigns] << File.expand_path(v) }
        p.on('--output DIR', 'New evaluation directory') { |v| options[:output] = File.expand_path(v) }
        p.on('--resume DIR', 'Resume the exact frozen evaluation plan') { |v| options[:resume] = File.expand_path(v) }
        p.on('--configs CSV', Array) { |v| options[:configs] = v }
        p.on('--lang CSV', Array) { |v| options[:languages] = v }
        p.on('--trial N', Integer, 'Select one generation trial number') { |v| options[:trial] = v }
        p.on('--phases CSV', Array) { |v| options[:phases] = v }
        p.on('--seeds CSV', Array, 'Shared scenario seeds (default: 17,101,2027)') { |v| options[:seeds] = v.map { |s| Integer(s, 10) } }
        p.on('--repeats N', Integer, 'Replays of baseline and EACH seed (default: 3)') { |v| options[:repeats] = v }
        p.on('--jobs N', Integer, 'Concurrent implementations (default: 5)') { |v| options[:jobs] = v }
        p.on('--timeout N', Integer, 'Whole replay/build deadline in seconds (default: 180)') { |v| options[:timeout] = v }
        p.on('--command-timeout N', Integer, 'Seeded command deadline in seconds (default: 5)') { |v| options[:command_timeout] = v }
        p.on('--dry-run', 'Plan only: no containers, compilation or model calls') { options[:dry_run] = true }
        p.on('-h', '--help') { puts p; return 0 }
      end
      parser.parse!(argv)
      raise ArgumentError, 'Unexpected arguments' unless argv.empty?
      if options[:resume]
        prohibited = %i[output configs languages trial seeds repeats timeout command_timeout]
        raise ArgumentError, '--resume permits only --jobs and --dry-run' if options[:campaigns].any? ||
          prohibited.any? { |key| options.key?(key) } || options[:phases] != %w[v1 v2]
        @directory = options[:resume]
        @state = JSON.parse(File.read(File.join(@directory, 'evaluation.json')))
        raise ArgumentError, 'Evaluator changed; start a new evaluation' unless @state.fetch('evaluator_digest') == evaluator_digest
        @state['jobs'] = options[:jobs] if options[:jobs]
      else
        raise ArgumentError, '--campaign is required' if options[:campaigns].empty?
        raise ArgumentError, '--phases must contain v1 and/or v2' unless options[:phases].any? && (options[:phases] - %w[v1 v2]).empty?
        id = "#{Time.now.utc.strftime('%Y%m%dT%H%M%SZ')}-#{SecureRandom.hex(3)}"
        @directory = options[:output] || File.join(@base, 'results/evaluations', id)
        raise ArgumentError, 'Output directory already exists; use --resume' if File.exist?(@directory)
        seeds = (options[:seeds] || [17, 101, 2027]).uniq
        raise ArgumentError, 'At least one shared seed is required' if seeds.empty?
        artifacts, pending, sources = discover(options)
        raise ArgumentError, 'No completed phase artifacts match the selection' if artifacts.empty?
        @state = {'schema_version' => 1, 'id' => id, 'created_at' => Time.now.utc.iso8601,
          'status' => 'planned', 'campaigns' => options[:campaigns], 'sources' => sources,
          'jobs' => options[:jobs] || 5, 'seeds' => seeds, 'repeats' => options[:repeats] || 3,
          'timeout' => options[:timeout] || 180, 'command_timeout' => options[:command_timeout] || 5,
          'pending_phases' => pending, 'evaluator_digest' => evaluator_digest, 'artifacts' => artifacts}
        artifacts.each { |a| plan_replays(a) }
      end
      %w[jobs repeats timeout command_timeout].each { |key| raise ArgumentError, "#{key} must be positive" unless @state.fetch(key).positive? }
      if options[:dry_run]
        puts JSON.pretty_generate({'implementations' => @state['artifacts'].size, 'jobs' => @state['jobs'],
          'seeds' => @state['seeds'], 'repeats' => @state['repeats'],
          'replays' => @state['artifacts'].sum { |a| a['runs'].size }, 'pending_generation_phases' => @state['pending_phases'], 'model_calls' => 0})
        return 0
      end
      raise 'Generation is active; evaluation must run as a separate stage' if generation_active?
      FileUtils.mkdir_p(@directory)
      File.open(File.join(@directory, '.lock'), File::RDWR | File::CREAT, 0o600) do |lock|
        raise 'Evaluation is already running' unless lock.flock(File::LOCK_EX | File::LOCK_NB)
        begin
          execute
        rescue StandardError, Interrupt => error
          update do
            @state['status'] = error.is_a?(Interrupt) ? 'interrupted' : 'error'
            @state['error'] = error.message
          end
          raise
        end
      end
    rescue OptionParser::ParseError, ArgumentError, KeyError, JSON::ParserError => error
      warn error.message
      2
    rescue Interrupt
      warn "Interrupted. Resume: ruby evaluate.rb --resume #{@directory}"
      130
    rescue StandardError => error
      warn "#{error.class}: #{error.message}"
      1
    end

    def evaluator_digest
      paths = ['evaluate.rb', 'lib/bench/process.rb', 'SPEC-v1.txt', 'SPEC-v2.txt', 'test-v1.sh', 'test-v2.sh'] +
        Dir.glob(File.join(@base, 'lib/evaluation/*.rb')).map { |p| p.delete_prefix("#{@base}/") }
      Digest::SHA256.hexdigest(paths.sort.map { |path| "#{path}\0#{File.binread(File.join(@base, path))}" }.join("\0"))
    end

    def discover(options)
      artifacts, pending, sources = [], 0, []
      options.fetch(:campaigns).uniq.each do |campaign|
        metadata_bytes = File.binread(File.join(campaign, 'meta.json'))
        results_bytes = File.binread(File.join(campaign, 'results.json'))
        meta, rows = [metadata_bytes, results_bytes].map { |bytes| JSON.parse(bytes) }
        raise ArgumentError, 'Only schema-v2 generation campaigns are supported' unless meta['schema_version'] == 2
        image = meta.fetch('image_id')
        raise ArgumentError, 'Campaign lacks a pinned image ID' unless /\Asha256:[0-9a-f]{64}\z/.match?(image)
        sources << {'directory' => campaign, 'meta_sha256' => Digest::SHA256.hexdigest(metadata_bytes),
          'results_sha256' => Digest::SHA256.hexdigest(results_bytes), 'meta' => meta}
        rows.each do |record|
          next if options[:configs] && !options[:configs].include?(record['configuration'])
          next if options[:languages] && !options[:languages].include?(record['language'])
          next if options[:trial] && options[:trial] != record['trial']
          options.fetch(:phases).uniq.each do |phase|
            data = record.fetch('phases').fetch(phase, {})
            unless data['status'] == 'completed'
              pending += 1
              next
            end
            archive = File.realpath(File.join(campaign, data.fetch('log_path'), 'artifacts.tar'))
            raise ArgumentError, 'Archive must be inside its campaign' unless archive.start_with?(File.realpath(campaign) + '/')
            digest = Digest::SHA256.file(archive).hexdigest
            identity = [campaign, record['configuration'], record['language'], record['trial'], phase, digest]
            key = Digest::SHA256.hexdigest(JSON.generate(identity))[0, 24]
            artifact = record.slice('configuration', 'harness', 'model', 'effort', 'language', 'trial').merge(
              'key' => key, 'phase' => phase, 'campaign' => campaign, 'archive' => archive,
              'archive_sha256' => digest, 'image_id' => image, 'resources' => meta.fetch('config').fetch('resources'),
              'generation_jobs' => data.fetch('generation_jobs', 1), 'generation_tests' => data['tests'],
              'status' => 'pending', 'runs' => [])
            artifacts << artifact
          end
        end
      end
      [artifacts, pending, sources]
    end

    def plan_replays(artifact)
      artifact['volume'] = "minigit-eval-#{Digest::SHA256.hexdigest(@state.fetch('id') + artifact.fetch('key'))[0, 24]}"
      @state.fetch('repeats').times do |index|
        artifact['runs'] << {'kind' => 'baseline', 'repeat' => index + 1, 'status' => 'pending', 'attempts' => []}
        @state.fetch('seeds').each do |seed|
          artifact['runs'] << {'kind' => 'seeded', 'seed' => seed, 'repeat' => index + 1, 'status' => 'pending', 'attempts' => []}
        end
      end
    end

    def generation_active?
      paths = Dir.glob(File.join(@base, 'results/runs/*/.lock')) + @state.fetch('campaigns').map { |p| File.join(p, '.lock') }
      paths.uniq.any? do |path|
        next false unless File.file?(path)
        File.open(path, File::RDONLY) { |file| !file.flock(File::LOCK_EX | File::LOCK_NB) }
      end
    end

    def checkpoint
      @lock.synchronize do
        path = File.join(@directory, 'evaluation.json')
        File.write("#{path}.tmp", JSON.pretty_generate(@state) + "\n")
        File.rename("#{path}.tmp", path)
        report = File.join(@directory, 'report.md')
        File.write("#{report}.tmp", Report.render(@state, @state.fetch('artifacts')))
        File.rename("#{report}.tmp", report)
      end
    end

    def update
      @lock.synchronize { yield; checkpoint }
    end

    def finished?(artifact)
      artifact['build']&.fetch('status') == 'failed' || artifact.fetch('runs').all? { |run| %w[completed timeout].include?(run['status']) }
    end

    def execute
      @state.fetch('artifacts').each do |artifact|
        raise "Source archive changed: #{artifact['archive']}" unless Digest::SHA256.file(artifact.fetch('archive')).hexdigest == artifact.fetch('archive_sha256')
      end
      helpers = File.join(@directory, 'helpers')
      unless File.directory?(helpers)
        FileUtils.mkdir_p(helpers)
        Dir.glob(File.join(@base, 'lib/evaluation/*.rb')).each { |path| FileUtils.cp(path, helpers) }
      end
      Dir.glob(File.join(@base, 'lib/evaluation/*.rb')).each do |path|
        snapshot = File.join(helpers, File.basename(path))
        raise 'Evaluator helper snapshot changed' unless File.file?(snapshot) && Digest::SHA256.file(snapshot).hexdigest == Digest::SHA256.file(path).hexdigest
      end
      @helpers = helpers
      update { @state['status'] = 'running'; @state.delete('error') }
      puts "Evaluation: #{@directory} (#{@state['artifacts'].size} implementations; #{@state['jobs']} workers; no model calls)"
      run_pool
      update { @state['status'] = 'completed'; @state['completed_at'] = Time.now.utc.iso8601 }
      puts "Complete. Report: #{File.join(@directory, 'report.md')}"
      0
    end

    def run_pool
      pending = @state.fetch('artifacts').reject { |a| a['status'] == 'completed' && finished?(a) }
      @halt = false
      errors = []
      threads = [@state.fetch('jobs'), pending.size].min.times.map do
        Thread.new do
          loop do
            artifact = @lock.synchronize { @halt ? nil : pending.shift }
            break unless artifact
            begin
              evaluate_artifact(artifact)
            rescue StandardError => error
              update { @halt = true; artifact['status'] = 'error'; artifact['error'] = error.message; errors << error }
            end
          end
        end
      end
      begin
        threads.each(&:join)
      rescue Interrupt
        @lock.synchronize { @halt = true }
        # No agents or long model calls are involved. In-flight bounded replays
        # finish and checkpoint; no additional replay is started.
        threads.each(&:join)
        raise
      end
      raise errors.first unless errors.empty?
    end

    def evaluate_artifact(artifact)
      driver = @docker_class.new(@commands, @helpers, artifact.fetch('resources'))
      directory = File.join(@directory, 'artifacts', artifact.fetch('key'))
      FileUtils.mkdir_p(directory)
      update { artifact['status'] = 'running'; artifact.delete('error') }
      if artifact.dig('build', 'status') == 'failed'
        driver.remove_volume(artifact.fetch('volume')) if driver.volume_exists?(artifact.fetch('volume'))
        update { artifact['status'] = 'completed' }
        return
      end
      if artifact.dig('build', 'status') != 'ready'
        driver.remove_volume(artifact.fetch('volume')) if driver.volume_exists?(artifact.fetch('volume'))
        attempt = artifact.fetch('build_attempts', []).size + 1
        build_directory = File.join(directory, "build-#{attempt}")
        FileUtils.mkdir_p(build_directory)
        update do
          artifact['build_attempts'] ||= []
          artifact['build_attempts'] << {'status' => 'running', 'directory' => build_directory.delete_prefix("#{@directory}/")}
        end
        build = driver.prepare(artifact, build_directory, @state.fetch('timeout'))
        build['directory'] = build_directory.delete_prefix("#{@directory}/")
        update { artifact['build'] = build; artifact['build_attempts'][-1] = build }
      else
        build_directory = File.join(@directory, artifact.fetch('build').fetch('directory'))
        driver.restore(artifact, build_directory) unless driver.volume_exists?(artifact.fetch('volume'))
        actual = driver.tree_digest(artifact, build_directory)
        raise 'Frozen tree changed; refusing to reuse it' unless actual.fetch('tree_sha256') == artifact.dig('build', 'tree_sha256')
      end
      if artifact.dig('build', 'status') == 'failed'
        update { artifact['status'] = 'completed' }
        driver.remove_volume(artifact.fetch('volume'))
        return
      end
      artifact.fetch('runs').each do |run|
        next if %w[completed timeout].include?(run['status'])
        break if @lock.synchronize { @halt }
        label = run['kind'] == 'baseline' ? 'baseline' : "seed-#{run['seed']}"
        logs = File.join(directory, label, "repeat-#{run['repeat']}", "attempt-#{run['attempts'].size + 1}")
        FileUtils.mkdir_p(logs)
        update do
          run['status'] = 'running'
          run['attempts'] << {'status' => 'running', 'log_path' => logs.delete_prefix("#{@directory}/")}
        end
        begin
          result = driver.replay(artifact, run, logs, @state.fetch('timeout'), @state.fetch('command_timeout'))
          update { run.merge!(result); run['attempts'][-1].merge!(result) }
        rescue StandardError => error
          update { run['status'] = 'error'; run['attempts'][-1].merge!('status' => 'error', 'error' => error.message) }
          raise
        end
      end
      if finished?(artifact)
        update { artifact['status'] = 'completed' }
        driver.remove_volume(artifact.fetch('volume'))
      end
    end
  end
end
