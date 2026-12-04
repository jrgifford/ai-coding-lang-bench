# frozen_string_literal: true
require 'optparse'
require 'securerandom'
require 'digest'
require 'time'
require 'monitor'
require_relative 'config'
require_relative 'process'
require_relative 'adapters'
require_relative 'docker'

module Bench
  class Runner
    def initialize(base, commands: Commands.new, container_class: TrialContainer, proxy_class: AuthProxy)
      @base, @commands = base, commands
      @container_class, @proxy_class = container_class, proxy_class
      @state_lock = Monitor.new
      @active_containers = {}
    end

    def cli(argv)
      options = {config: File.join(@base, 'benchmark-config.json'), trials: 3, start: 1}
      parser = OptionParser.new do |p|
        p.banner = 'Usage: ruby benchmark.rb [options]'
        p.on('--config PATH', 'Campaign configuration JSON') { |v| options[:config] = v }
        p.on('--configs IDS', 'Comma-separated configuration IDs') { |v| options[:ids] = v.split(',') }
        p.on('--lang LANGS', '-l', 'Comma-separated language configurations') { |v| options[:languages] = v.split(',') }
        p.on('--trials N', '-t', Integer) { |v| options[:trials] = v }
        p.on('--start N', '-s', Integer) { |v| options[:start] = v }
        p.on('--seed N', Integer, 'Reproducible trial ordering') { |v| options[:seed] = v }
        p.on('--jobs N', Integer, 'Concurrent paired trials (new campaigns default: 5)') { |v| options[:jobs] = v }
        p.on('--upgrade-execution', 'Apply a verified execution-only checkpoint migration') { options[:upgrade_execution] = true }
        p.on('--resume DIR', 'Resume a campaign; do not change its selection') { |v| options[:resume] = File.expand_path(v) }
        p.on('--dry-run', 'Print plan without Docker, credentials, or result writes') { options[:dry_run] = true }
        p.on('--build', 'Build the pinned image, without model calls') { options[:build] = true }
        p.on('--check', 'Check image, CLIs, and toolchains without model calls') { options[:check] = true }
        p.on('--list-configs') { options[:list] = true }
        p.on('-h', '--help') { puts p; return 0 }
      end
      original = argv.dup
      parser.parse!(argv)
      raise ArgumentError, "Unexpected arguments: #{argv.join(' ')}" unless argv.empty?
      modes = %i[build check list dry_run].count { |key| options[key] }
      raise ArgumentError, 'Choose only one of --build, --check, --list-configs, --dry-run' if modes > 1
      if options[:resume] && %i[build check list].any? { |key| options[key] }
        raise ArgumentError, '--resume cannot be combined with build/check/list modes'
      end
      raise ArgumentError, '--jobs must be positive' if options[:jobs] && !options[:jobs].positive?
      raise ArgumentError, '--upgrade-execution requires --resume' if options[:upgrade_execution] && !options[:resume]
      @config = Bench.load_config(options[:config])
      if options[:list]
        @config.fetch('configurations').each { |c| puts "#{c['id']}\t#{c['harness']}\t#{c['model']}\t#{c['effort']}" }
        return 0
      end
      return build if options[:build]
      return check if options[:check]
      if options[:resume]
        forbidden = original.any? { |v| v.match?(/\A--(?:configs|lang|trials|start|seed|config)(?:=|\z)/) || %w[-l -t -s].include?(v) }
        raise ArgumentError, 'Resume uses the saved selection/config; do not pass selection flags' if forbidden
        @directory = options[:resume]
        @meta = JSON.parse(File.read(File.join(@directory, 'meta.json')))
        raise ArgumentError, 'Not a schema-v2 campaign' unless @meta['schema_version'] == 2
        if @meta['protocol_digest'] != protocol_digest
          unless options[:upgrade_execution] && verified_execution_migration?(@meta['protocol_digest'])
            raise ArgumentError, 'Runner/spec files changed; start a new campaign or use a verified --upgrade-execution migration'
          end
          (@meta['protocol_history'] ||= []) << {'digest' => @meta['protocol_digest'], 'until' => Time.now.utc.iso8601,
            'reason' => 'verified serial-to-worker-pool execution migration; task, image, tools and evaluator unchanged'}
          @meta['protocol_digest'] = protocol_digest
        end
        @config = @meta.fetch('config')
        rows = JSON.parse(File.read(File.join(@directory, 'results.json')))
        configure_jobs(rows, options[:jobs] || @meta['jobs'] || 1)
      else
        raise ArgumentError, 'Trials and start must be positive' unless options[:trials].positive? && options[:start].positive?
        languages = options[:languages] || LANGUAGES.keys
        raise ArgumentError, 'Unknown, duplicate, or empty languages' if languages.empty? || languages.uniq != languages || (languages - LANGUAGES.keys).any?
        ids = options[:ids] || @config['configurations'].map { |c| c['id'] }
        selected = @config['configurations'].select { |c| ids.include?(c['id']) }
        raise ArgumentError, 'Unknown or empty configurations' if ids.empty? || ids.sort != selected.map { |c| c['id'] }.sort
        seed = options[:seed] || SecureRandom.random_number(2**31)
        rows = (options[:start]...(options[:start] + options[:trials])).flat_map do |trial|
          selected.product(languages).map do |c, language|
            c.merge('configuration' => c['id'], 'language' => language, 'trial' => trial, 'phases' => {})
          end.shuffle(random: Random.new(seed + trial))
        end
        if options[:dry_run]
          puts JSON.pretty_generate({configurations: selected, languages: languages, trials: options[:trials],
            paired_trials: rows.size, generation_phases: rows.size * 2, seed: seed, jobs: options[:jobs] || 5,
            isolation: 'one credential-free Docker container per paired trial; host auth proxy; internal-only network'})
          return 0
        end
        id = "#{Time.now.utc.strftime('%Y%m%dT%H%M%SZ')}-#{SecureRandom.hex(3)}"
        @directory = File.join(@base, 'results', 'runs', id)
        FileUtils.mkdir_p(@directory)
        @meta = {'schema_version' => 2, 'id' => id, 'created_at' => Time.now.utc.iso8601,
          'config' => @config, 'configurations' => selected, 'trials' => options[:trials], 'seed' => seed,
          'protocol_digest' => protocol_digest, 'billing_mode' => 'subscription',
          'protocol' => 'v2: full v2 specification; fresh agent sessions per phase; restored evaluator; randomized trial order; high effort; native subscription transports; Pi delegation explicitly permitted with parent model; credential-free containers + Unix-socket relay to host broker; no warmup; bounded paired-trial worker pool with per-phase execution-policy metadata'}
        configure_jobs(rows, options[:jobs] || 5)
      end
      if options[:dry_run]
        puts "Resume plan: #{rows.count { |r| !complete?(r) }} unfinished paired trials in #{@directory}"
        return 0
      end
      FileUtils.mkdir_p(@directory)
      File.open(File.join(@directory, '.lock'), File::RDWR | File::CREAT, 0o600) do |lock|
        raise 'Campaign is already running' unless lock.flock(File::LOCK_EX | File::LOCK_NB)
        execute(rows)
      end
    rescue OptionParser::ParseError, ArgumentError, KeyError, JSON::ParserError => e
      warn e.message
      2
    rescue Interrupt
      warn "Interrupted. Resume with: ruby benchmark.rb --resume #{@directory}"
      130
    rescue StandardError => e
      warn "#{e.class}: #{e.message}"
      warn "Resume with: ruby benchmark.rb --resume #{@directory}" if @directory
      1
    end

    def protocol_digest
      paths = ['benchmark.rb', 'benchmark-config.json', 'Dockerfile', 'auth_proxy.py', 'SPEC-v1.txt', 'SPEC-v2.txt', 'test-v1.sh', 'test-v2.sh'] +
        Dir.glob(File.join(@base, '{lib/bench,docker}/**/*')).select { |p| File.file?(p) }.map { |p| p.delete_prefix("#{@base}/") }
      Digest::SHA256.hexdigest(paths.sort.map { |p| "#{p}\0#{File.read(File.join(@base, p))}" }.join("\0"))
    end

    def verified_execution_migration?(from_digest)
      path = File.join(@base, 'execution-migrations.json')
      return false unless File.file?(path)
      receipt = JSON.parse(File.read(path))[from_digest]
      return false unless receipt
      return false unless receipt['target_runner_sha256'] == Digest::SHA256.file(File.join(@base, 'lib/bench/runner.rb')).hexdigest
      receipt.fetch('unchanged_files').all? do |relative, digest|
        file = File.join(@base, relative)
        File.file?(file) && Digest::SHA256.file(file).hexdigest == digest
      end
    end

    def configure_jobs(rows, jobs)
      previous_jobs = @meta['jobs'] || 1
      rows.each do |record|
        record['phases'].each_value do |phase|
          phase['generation_jobs'] ||= previous_jobs
          phase.fetch('attempts', []).each { |attempt| attempt['generation_jobs'] ||= previous_jobs }
        end
      end
      @meta['execution_epochs'] ||= []
      if @meta['execution_epochs'].empty? && rows.any? { |r| !r['phases'].empty? }
        @meta['execution_epochs'] << {'jobs' => previous_jobs, 'started_at' => @meta['created_at'], 'protocol' => 'original serial campaign'}
      end
      if @meta['execution_epochs'].last&.fetch('jobs') != jobs
        @meta['execution_epochs'] << {'jobs' => jobs, 'started_at' => Time.now.utc.iso8601,
          'completed_phases_before' => rows.sum { |r| r['phases'].values.count { |p| p['status'] == 'completed' } }}
      end
      @meta['jobs'] = jobs
      rows.each { |record| update_execution_profile(record) }
    end

    def update_execution_profile(record)
      jobs = record['phases'].values.map { |phase| phase['generation_jobs'] || 1 }.uniq.sort
      record['execution_profile'] = "jobs=#{jobs.empty? ? @meta.fetch('jobs', 1) : jobs.join('+')}"
    end

    def build
      args = @config.fetch('versions').flat_map { |name, version| ['--build-arg', "#{name.upcase}_VERSION=#{version}"] }
      result = @commands.run(['docker', 'build', '-t', @config.fetch('image'), *args, @base], timeout: 1800)
      puts result[:stdout]
      warn result[:stderr]
      result[:success] ? 0 : 1
    end

    def image_info
      JSON.parse(@commands.check(['docker', 'image', 'inspect', @config.fetch('image')])).first
    end

    def inventory
      command = (LANGUAGES.transform_values { |v| v[:version] }.merge('pi' => 'pi --version',
        'codex' => 'codex --version', 'claude' => 'claude --version',
        'subagents' => %q{node -p "require('/opt/pi/node_modules/pi-subagents/package.json').version"}))
      info = {}
      command.each do |name, shell|
        result = @commands.run(['docker', 'run', '--rm', '--network', 'none', '--cap-drop', 'ALL',
          '--security-opt', 'no-new-privileges', @config.fetch('image'), 'sh', '-c', shell])
        raise "Missing toolchain/CLI: #{name}" unless result[:success]
        info[name] = (result[:stdout] + result[:stderr]).strip.lines.first.to_s.strip
      end
      @config.fetch('versions').each do |name, version|
        actual = info.fetch(name)[/\d+\.\d+\.\d+/]
        raise "Image #{name} version does not match #{version}" unless actual == version
      end
      info
    end

    def check
      image = image_info
      info = inventory
      puts JSON.pretty_generate({image_id: image.fetch('Id'), versions: info, inference_calls: 0})
      0
    end

    def save(rows)
      @state_lock.synchronize do
        {'meta.json' => @meta, 'results.json' => rows}.each do |name, data|
          path = File.join(@directory, name)
          temporary = "#{path}.tmp"
          File.write(temporary, JSON.pretty_generate(data) + "\n")
          File.rename(temporary, path)
        end
      end
    end

    def persist_phase(record, phase, data, rows)
      @state_lock.synchronize do
        # Store an immutable-by-convention deep snapshot. Worker-local data may
        # change while another worker serializes the campaign checkpoint.
        record['phases'][phase] = JSON.parse(JSON.generate(data))
        update_execution_profile(record)
        save(rows)
      end
    end

    def halt_requested?
      @state_lock.synchronize { @halt }
    end

    def complete?(record)
      %w[v1 v2].all? { |phase| record.dig('phases', phase, 'status') == 'completed' }
    end

    def execute(rows)
      info = image_info
      if @meta['image_id']
        raise 'Saved image ID is unavailable or changed' unless info.fetch('Id') == @meta['image_id']
      else
        @meta['image_id'] = info.fetch('Id')
        @meta['versions'] = inventory
        @meta['cli_versions'] = @meta['versions'].slice('pi', 'codex', 'claude', 'subagents')
        @config['image'] = @meta['image_id'] # Never execute a mutable tag after preflight.
      end
      save(rows)
      puts "Campaign: #{@directory} (#{rows.size} paired trials; #{@meta.fetch('jobs', 1)} workers)"
      run_pool(rows)
      puts "Complete. ruby report.rb --results-dir #{@directory}"
      0
    end

    def run_pool(rows)
      pending = rows.each_with_index.reject { |record, _index| complete?(record) }
      errors = []
      @halt = false
      workers = [@meta.fetch('jobs', 1), pending.size].min.times.map do
        Thread.new do
          loop do
            item = @state_lock.synchronize { @halt ? nil : pending.shift }
            break unless item
            record, index = item
            puts "[#{index + 1}/#{rows.size}] #{record['configuration']} / #{record['language']} / trial #{record['trial']}"
            begin
              trial(record, rows)
            rescue StandardError, Interrupt => error
              @state_lock.synchronize { @halt = true; errors << error }
            end
          end
        end
      end
      begin
        workers.each(&:join)
      rescue Interrupt
        containers = @state_lock.synchronize { @halt = true; @active_containers.values.dup }
        containers.each { |container| @commands.run(['docker', 'kill', container.name]) }
        workers.each(&:join)
        raise
      end
      save(rows)
      raise errors.first unless errors.empty?
    end

    def quota?(_record, out, err, success)
      # Host-produced diagnostics catch limits in delegated requests even when
      # the parent model handles the child tool error and exits successfully.
      proxy_log = File.join(File.dirname(out), 'proxy.log')
      if File.exist?(proxy_log)
        return true if Adapters.events(proxy_log).any? { |event| event['status'] == 429 }
      end
      errors = Adapters.events(out).select do |e|
        %w[error turn.failed].include?(e['type']) || e['is_error'] || %w[error aborted].include?(e.dig('message', 'stopReason'))
      end
      text = errors.to_json
      text += File.read(err) unless success
      /(?:\b429\b|rate_limit|usage_limit|quota_exceeded|usage limit|rate limit|hit your limit)/i.match?(text)
    end

    def trial(record, rows)
      key = Digest::SHA256.hexdigest([@meta['id'], record['configuration'], record['language'], record['trial']].join('/'))[0, 20]
      volume = @state_lock.synchronize { record['volume'] ||= "minigit-bench-#{key}" }
      container = @container_class.new(@commands, @config, "minigit-bench-#{key}", volume)
      proxy = @proxy_class.new(@base, @commands)
      finished = false
      data = nil
      active_phase = nil
      @state_lock.synchronize { @active_containers[key] = container }
      begin
        # The named volume preserves v1 for an interrupted v2, but no host directory is mounted.
        if record.dig('phases', 'v1', 'status') == 'completed'
          existing = @commands.run(['docker', 'volume', 'inspect', volume])
          raise 'Checkpoint volume is missing; cannot reconstruct v2 input' unless existing[:success]
        end
        container.start
        %w[v1 v2].each do |phase|
          next if record.dig('phases', phase, 'status') == 'completed'
          break if halt_requested?
          active_phase = phase
          previous = record['phases'][phase]
          attempts = previous ? (previous.fetch('attempts', []) + [previous.reject { |k, _| k == 'attempts' }]) : []
          attempt = attempts.size + 1
          logs = File.join(@directory, 'logs', key, "#{phase}-#{attempt}")
          FileUtils.mkdir_p(logs)
          data = {'status' => 'running', 'started_at' => Time.now.utc.iso8601, 'attempts' => attempts,
            'generation_jobs' => @meta.fetch('jobs', 1),
            'active_trials_at_start' => @state_lock.synchronize { @active_containers.size },
            'log_path' => logs.delete_prefix("#{@directory}/")}
          persist_phase(record, phase, data, rows)
          @commands.check(['docker', 'start', container.name])
          proxy.start(record.fetch('harness'), record.fetch('model'), container.network, logs, image: @config.fetch('image'))
          root = container.prepare(phase)
          Adapters.files(record, proxy.endpoint).each { |path, content| container.write("#{root}/#{path}", content) }
          prompt = Bench.prompt(phase, record.fetch('language'))
          if record['subagents']
            prompt += ' You may use the enabled subagents plugin when useful. Wait for all delegated work to finish before your final response.'
          end
          File.write(File.join(logs, 'prompt.txt'), prompt)
          out, err = %w[stdout.jsonl stderr.log].map { |f| File.join(logs, f) }
          result = container.generate(record, root, proxy.endpoint, prompt, out, err)
          usage, usage_complete, protocol_success = Adapters.usage(record, out)
          data.merge!('elapsed_seconds' => result[:elapsed_seconds], 'exit_code' => result[:exit_code],
            'agent_success' => result[:success] && protocol_success, 'usage' => usage, 'usage_complete' => usage_complete)
          if quota?(record, out, err, result[:success])
            data['status'] = 'quota'
            @state_lock.synchronize { @halt = true }
            container.archive(File.join(logs, 'artifacts.tar'))
            persist_phase(record, phase, data, rows)
            raise 'Subscription usage limit reached; checkpoint saved. No automatic retry or model fallback.'
          end
          unless (result[:success] && protocol_success) || result[:timed_out]
            container.archive(File.join(logs, 'artifacts.tar'))
            raise 'Agent process failed; inspect its logs before resuming (no automatic fallback).'
          end
          if result[:timed_out]
            data['status'] = 'completed'
            data['error'] = 'generation_timeout'
          else
            metrics = container.metrics(root, record['language'], record['model'], record['effort'])
            data['loc'] = metrics['loc']
            if record['harness'] == 'pi'
              data.merge!('usage' => metrics['pi_usage'], 'usage_complete' => metrics['usage_complete'],
                'sessions' => metrics['sessions'], 'actual_models' => metrics['actual_models'],
                'actual_efforts' => metrics['actual_efforts'], 'accounting_errors' => metrics['errors'])
              data['agent_success'] &&= (metrics['errors'] - ['missing_summary_usage']).empty?
            end
            data['tests'] = container.tests(phase, File.join(logs, 'tests.stdout'), File.join(logs, 'tests.stderr'))
            data['status'] = 'completed'
          end
          container.archive(File.join(logs, 'artifacts.tar'))
          persist_phase(record, phase, data, rows)
          puts "  #{record['configuration']} / #{record['language']} / trial #{record['trial']} / #{phase}: #{data['elapsed_seconds']}s, agent=#{data['agent_success']}, tests=#{data.dig('tests', 'passed')}/#{EXPECTED_TESTS[phase]}"
          proxy.stop
        end
        finished = complete?(record)
      rescue StandardError, Interrupt => exception
        if data && data['status'] == 'running'
          data['status'] = 'error'
          data['error'] = exception.is_a?(Interrupt) ? 'interrupted' : exception.message
          persist_phase(record, active_phase, data, rows)
        end
        raise
      ensure
        proxy.stop
        container.cleanup(remove_volume: finished)
        @state_lock.synchronize { @active_containers.delete(key) }
      end
    end
  end
end
