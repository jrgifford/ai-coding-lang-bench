#!/usr/bin/env ruby
# frozen_string_literal: true

require 'fileutils'
require 'json'
require 'open3'
require 'optparse'
require 'rbconfig'
require_relative 'lib/evaluation/report'

module PublishedResults
  ROOT = File.expand_path(__dir__)
  ID = /\A\d{8}T\d{6}Z-[0-9a-f]{6}\z/
  IDENTITY = %w[configuration harness model effort language trial].freeze
  METADATA = %w[schema_version id created_at image_id cli_versions versions configurations trials seed jobs
                protocol protocol_digest protocol_history execution_epochs billing_mode].freeze

  def self.read(path)
    JSON.parse(File.read(path))
  end

  def self.phase(data)
    row = data.slice(*%w[status started_at active_trials_at_start generation_jobs elapsed_seconds agent_success exit_code
                        loc usage_complete actual_models actual_efforts accounting_errors])
    row['usage'] = data['usage']&.slice(*%w[input_tokens output_tokens cache_creation_tokens cache_read_tokens total_tokens cost_usd]) if data.key?('usage')
    row['tests'] = data['tests']&.slice(*%w[success passed failed total]) if data.key?('tests')
    row['attempts'] = data['attempts'].map { |attempt| phase(attempt) } if data.key?('attempts')
    row
  end

  def self.generation(directory)
    meta = read(File.join(directory, 'meta.json')).slice(*METADATA)
    raise ArgumentError, 'Expected a schema-v2 generation campaign' unless meta['schema_version'] == 2
    rows = read(File.join(directory, 'results.json')).map do |row|
      row.slice(*IDENTITY, 'execution_profile', 'subagents').merge('phases' => row.fetch('phases').transform_values { |data| phase(data) })
    end
    phases = rows.sum { |row| %w[v1 v2].count { |v| row.dig('phases', v, 'status') == 'completed' } }
    meta.merge!('snapshot_status' => phases == rows.size * 2 ? 'completed' : 'partial',
                'completed_phases' => phases, 'planned_phases' => rows.size * 2)
    [meta, rows]
  end

  def self.evaluation(directory)
    state = read(File.join(directory, 'evaluation.json'))
    raise ArgumentError, 'Expected a schema-v1 evaluation' unless state['schema_version'] == 1
    source_ids = state.fetch('sources').to_h { |source| [source.fetch('directory'), source.fetch('meta').fetch('id')] }
    meta = state.slice(*%w[schema_version id created_at completed_at status jobs seeds repeats timeout command_timeout pending_phases evaluator_digest])
    meta['campaigns'] = state.fetch('campaigns').map { |path| source_ids.fetch(path) }
    meta['sources'] = state.fetch('sources').map do |source|
      source.slice('meta_sha256', 'results_sha256').merge('campaign' => source_ids.fetch(source.fetch('directory')))
    end
    rows = state.fetch('artifacts').map do |artifact|
      build = artifact['build']&.slice(*%w[status build_commands_success tree_sha256 entry_count frozen_archive_sha256])
      runs = artifact.fetch('runs').map do |run|
        summary = run.slice(*%w[kind seed repeat status passed fingerprint checks container_exit_code])
        summary['failed_check_count'] = run['failed_checks'].size if run.key?('failed_checks')
        summary['attempt_count'] = (run['attempts'] || []).size
        summary
      end
      artifact.slice(*IDENTITY, *%w[key image_id phase archive_sha256 status generation_jobs]).merge(
        'campaign' => source_ids.fetch(artifact.fetch('campaign')), 'build' => build, 'runs' => runs)
    end
    [meta, rows]
  end

  def self.publish(kind, directory)
    meta, rows = kind == 'runs' ? generation(directory) : evaluation(directory)
    id = meta.fetch('id')
    raise ArgumentError, 'Invalid snapshot ID' unless ID.match?(id)
    target = File.join(ROOT, 'results/published', kind, id)
    FileUtils.mkdir_p(target)
    {'meta.json' => meta, 'results.json' => rows}.each do |name, value|
      path = File.join(target, name)
      File.write("#{path}.tmp", JSON.pretty_generate(value) + "\n")
      File.rename("#{path}.tmp", path)
    end
    if kind == 'runs'
      _out, err, status = Open3.capture3(RbConfig.ruby, File.join(ROOT, 'report.rb'), '--results-dir', target)
      raise "Report generation failed: #{err}" unless status.success?
      detail = "Published snapshot: **#{meta['snapshot_status']}** (#{meta['completed_phases']}/#{meta['planned_phases']} phases complete)."
      report = File.read(File.join(target, 'report.md'))
    else
      detail = "Published snapshot: **#{meta['status']}**. Generation campaign IDs link to the corresponding entries in `results/published/runs/`."
      report = Evaluation::Report.render(meta, rows)
      report = report.lines.reject { |line| line.start_with?('- Full checks, expected/actual values') }.join
    end
    report.sub!(/\A[^\n]*\n/) { |heading| "#{heading}\n#{detail} Raw logs, generated artifacts, and machine-local paths are not included.\n" }
    File.write(File.join(target, 'report.md'), report.rstrip + "\n")
    relative = target.delete_prefix("#{ROOT}/")
    puts relative
  end

  def self.cli(args)
    inputs = []
    parser = OptionParser.new do |p|
      p.banner = 'Usage: ruby publish-results.rb --campaign DIR [--evaluation DIR]'
      p.on('--campaign DIR') { |dir| inputs << ['runs', dir] }
      p.on('--evaluation DIR') { |dir| inputs << ['evaluations', dir] }
    end
    parser.parse!(args)
    raise ArgumentError, parser.to_s if inputs.empty? || !args.empty?
    inputs.each { |kind, directory| publish(kind, directory) }
    0
  rescue ArgumentError, KeyError, SystemCallError, JSON::ParserError => error
    warn error.message
    1
  end
end

exit PublishedResults.cli(ARGV) if $PROGRAM_NAME == __FILE__
