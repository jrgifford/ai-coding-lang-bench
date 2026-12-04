#!/usr/bin/env ruby
# frozen_string_literal: true
# encoding: utf-8
#
# Generates results/report.md from results/results.json + results/meta.json
#

require 'json'
require 'optparse'

BASE_DIR    = File.expand_path(__dir__)
options = {}
OptionParser.new do |parser|
  parser.banner = 'Usage: ruby report.rb [--results-dir PATH]'
  parser.on('--results-dir PATH', 'Read results.json + meta.json and write report.md in PATH') do |path|
    options[:results_dir] = path
  end
end.parse!
abort 'Unexpected arguments; use --results-dir PATH' unless ARGV.empty?
RESULTS_DIR = options[:results_dir] ? File.expand_path(options[:results_dir]) : File.join(BASE_DIR, 'results')

results = JSON.parse(File.read(File.join(RESULTS_DIR, 'results.json')))
meta    = JSON.parse(File.read(File.join(RESULTS_DIR, 'meta.json')))

def fmt(n)
  n.to_s.reverse.gsub(/(\d{3})(?=\d)/, '\1,').reverse
end

def stddev(values)
  return 0.0 if values.size <= 1
  mean = values.sum / values.size.to_f
  Math.sqrt(values.sum { |v| (v - mean)**2 } / (values.size - 1).to_f)
end

def claude_field(record, phase, field)
  cd = record["#{phase}_claude"]
  cd ? (cd[field] || 0) : 0
end

def total_tokens(cd)
  return 0 unless cd
  (cd['input_tokens'] || 0) + (cd['output_tokens'] || 0) +
    (cd['cache_creation_tokens'] || 0) + (cd['cache_read_tokens'] || 0)
end

# Campaign summaries use latest completed attempts only; retries remain visible below.
module CampaignReport
  EXPECTED_TESTS = { 'v1' => 11, 'v2' => 30 }.freeze # test-v1.sh and test-v2.sh

  def self.cell(value)
    value.nil? ? 'unknown' : value.to_s.gsub('|', '\\|').gsub(/\r?\n/, ' ')
  end

  def self.row(values)
    '| ' + values.map { |value| cell(value) }.join(' | ') + ' |'
  end

  def self.table(report, headers)
    report << row(headers)
    report << row(headers.map { '---' })
  end

  def self.mean(values, precision = 1)
    return 'unknown' if values.empty?

    format("%.#{precision}f", values.sum / values.size.to_f)
  end

  def self.cost(value)
    value.is_a?(Numeric) ? format('$%.4f', value) : 'unknown'
  end

  def self.valid_pass?(phase, name)
    tests = phase['tests'] || {}
    phase['status'] == 'completed' && phase['agent_success'] == true && tests['success'] == true &&
      tests['total'] == EXPECTED_TESTS.fetch(name) && tests['passed'] == EXPECTED_TESTS.fetch(name) &&
      tests['failed'] == 0
  end

  def self.generate(results, meta)
    profile = lambda do |record|
      record['execution_profile'] || begin
        jobs = (record['phases'] || {}).values.map { |phase| phase.fetch('generation_jobs', 1) }.uniq.sort
        "jobs=#{jobs.empty? ? 1 : jobs.join('+')}"
      end
    end
    show_profile = results.any? { |record| profile.call(record) != 'jobs=1' }
    groups = results.group_by { |record| [record['configuration'], record['language'], profile.call(record)] }
    # A configuration ID must not hide conflicting harness/model/effort identities.
    results.group_by { |record| record['configuration'] }.each do |id, records|
      identities = records.map { |record| record.values_at('harness', 'model', 'effort') }.uniq
      abort "Configuration #{id.inspect} has conflicting harness/model/effort identities" if identities.size > 1
    end

    report = ['# Coding Agent Language Benchmark Campaign Report', '', '## Environment']
    %w[schema_version id created_at image_id trials].each { |key| report << "- #{key}: #{cell(meta[key])}" }
    %w[cli_versions configurations protocol execution_epochs protocol_history].each do |key|
      report << "- #{key}: #{cell(meta[key].nil? ? nil : JSON.generate(meta[key]))}"
    end
    report << '' << '## Language Versions'
    table(report, ['Language', 'Version'])
    results.map { |record| record['language'] }.uniq.each do |language|
      report << row([language, (meta['versions'] || {})[language]])
    end
    report << '' << '## Summary Rules'
    report << '- Groups are configuration + language + execution policy; harness, exact model, and effort are shown explicitly.'
    report << '- jobs=N is the worker-pool limit, not a promise that N trials were busy at every instant. Serial and parallel timing samples are not pooled. jobs=1+5 identifies a paired trial spanning the handoff; raw phase policies are shown below.' if show_profile
    report << '- Counts use recorded trial rows. Missing phases are counted; entirely absent trial rows are not inferred.'
    report << '- Generation means use latest status=completed phases only (including unsuccessful agents); missing, running, quota, error, and other incomplete phases are excluded. Numeric means omit unknown measurements.'
    report << '- A valid pass requires agent_success, tests.success, zero failed tests, and all expected tests passed: v1=11, v2=30. Completed means the attempt finished, not that it passed.'
    report << '- Token means use completed phases with usage_complete=true and known values. Usage complete counts are over completed phases.'
    report << '- Cost is reported/estimated API-equivalent USD, NOT a subscription bill. Cost means use known costs of completed phases only; unknown cost is never zero. Prior attempts are not included in means or costs.'
    report << '' << '## Results Summary'
    table(report, ['Configuration', 'Harness', 'Model', 'Effort', 'Language', 'Phase', 'Completed/Trials',
                   'Valid Pass/Trials', 'Completed Failures', 'Agent Failures', 'Missing', 'Running', 'Quota',
                   'Error', 'Other Incomplete', 'Mean Seconds', 'Mean LOC', 'Usage Complete/Completed',
                   'Mean API-equivalent Cost', 'Known Cost/Completed'])
    groups.each do |(configuration, language, execution_profile), records|
      configuration = "#{configuration} [#{execution_profile}]" if show_profile
      identity = records.first.values_at('harness', 'model', 'effort')
      EXPECTED_TESTS.each_key do |name|
        phases = records.map { |record| (record['phases'] || {})[name] || {} }
        completed = phases.select { |phase| phase['status'] == 'completed' }
        passed = completed.count { |phase| valid_pass?(phase, name) }
        costs = completed.filter_map { |phase| (phase['usage'] || {})['cost_usd'] }.select { |value| value.is_a?(Numeric) }
        known_statuses = %w[completed running quota error]
        report << row([configuration, *identity, language, name, "#{completed.size}/#{records.size}",
                       "#{passed}/#{records.size}", completed.size - passed,
                       completed.count { |phase| phase['agent_success'] == false },
                       phases.count { |phase| phase['status'].nil? },
                       *%w[running quota error].map { |status| phases.count { |phase| phase['status'] == status } },
                       phases.count { |phase| phase['status'] && !known_statuses.include?(phase['status']) },
                       mean(completed.map { |phase| phase['elapsed_seconds'] }.grep(Numeric)),
                       mean(completed.map { |phase| phase['loc'] }.grep(Numeric)),
                       "#{completed.count { |phase| phase['usage_complete'] == true }}/#{completed.size}",
                       costs.empty? ? 'unknown' : cost(costs.sum / costs.size.to_f), "#{costs.size}/#{completed.size}"])
      end
    end
    report << '' << '## Token Summary'
    token_fields = %w[input_tokens output_tokens cache_creation_tokens cache_read_tokens total_tokens]
    table(report, ['Configuration', 'Harness', 'Model', 'Effort', 'Language', 'Phase', 'Usage Complete/Completed',
                   'Mean Input', 'Mean Output', 'Mean Cache Create', 'Mean Cache Read', 'Mean Total'])
    groups.each do |(configuration, language, execution_profile), records|
      configuration = "#{configuration} [#{execution_profile}]" if show_profile
      EXPECTED_TESTS.each_key do |name|
        completed = records.filter_map { |record| (record['phases'] || {})[name] }.select { |phase| phase['status'] == 'completed' }
        usages = completed.select { |phase| phase['usage_complete'] == true }.map { |phase| phase['usage'] || {} }
        report << row([configuration, *records.first.values_at('harness', 'model', 'effort'), language, name,
                       "#{usages.size}/#{completed.size}",
                       *token_fields.map { |field| mean(usages.map { |usage| usage[field] }.grep(Numeric)) }])
      end
    end
    report << '' << '## Raw Phases'
    table(report, ['Configuration', 'Harness', 'Model', 'Effort', 'Language', 'Trial', 'Phase', 'Status',
                   'Retries', 'Agent Success', 'Exit Code', 'Seconds', 'LOC', 'Tests Passed/Total',
                   'Tests Failed', 'Tests Success', 'Valid Pass', 'Usage Complete', 'Input', 'Output',
                   'Cache Create', 'Cache Read', 'Total Tokens', 'API-equivalent Cost'])
    results.each do |record|
      EXPECTED_TESTS.each_key do |name|
        phase = (record['phases'] || {})[name] || {}
        tests = phase['tests'] || {}
        usage = phase['usage'] || {}
        report << row([*record.values_at('configuration', 'harness', 'model', 'effort', 'language', 'trial'),
                       name, phase['status'] || 'missing', (phase['attempts'] || []).size,
                       *phase.values_at('agent_success', 'exit_code', 'elapsed_seconds', 'loc'),
                       "#{cell(tests['passed'])}/#{cell(tests['total'])}", tests['failed'], tests['success'],
                       valid_pass?(phase, name), phase['usage_complete'],
                       *token_fields.map { |field| usage[field] }, cost(usage['cost_usd'])])
      end
    end
    if show_profile
      report << '' << '## Execution Policy'
      table(report, ['Configuration', 'Language', 'Trial', 'Phase', 'Worker Limit', 'Active Trials at Phase Start'])
      results.each do |record|
        EXPECTED_TESTS.each_key do |name|
          phase = (record['phases'] || {})[name] || {}
          report << row([record['configuration'], record['language'], record['trial'], name,
            phase.empty? ? nil : phase.fetch('generation_jobs', 1), phase['active_trials_at_start']])
        end
      end
    end
    report << ''
    report.join("\n") + "\n"
  end
end

if meta['schema_version'] == 2 || results.any? { |record| record.key?('configuration') || record.key?('phases') }
  text = CampaignReport.generate(results, meta)
  report_path = File.join(RESULTS_DIR, 'report.md')
  File.write(report_path, text)
  puts "Report written to: #{report_path}\n\n#{text}"
  exit
end

languages = results.map { |r| r['language'] }.uniq
versions  = meta['versions'] || {}

# ---------------------------------------------------------------------------
report = []

report << '# Claude Code Language Benchmark Report'
report << ''
report << '## Environment'
report << "- Date: #{meta['date']}"
report << "- Claude Version: #{meta['claude_version']}"
report << "- Trials per language: #{meta['trials']}"
report << ''

report << '## Language Versions'
report << '| Language | Version |'
report << '|----------|---------|'
languages.each { |l| report << "| #{l.capitalize} | #{versions[l] || 'unknown'} |" }
report << ''

# ---------------------------------------------------------------------------
# Results Summary (per-language averages)
# ---------------------------------------------------------------------------
report << '## Results Summary'
report << '| Language | v1 Time | v1 Turns | v1 LOC | v1 Tests | v2 Time | v2 Turns | v2 LOC | v2 Tests | Total Time | Avg Cost |'
report << '|----------|---------|----------|--------|----------|---------|----------|--------|----------|------------|----------|'

languages.each do |lang|
  lr = results.select { |r| r['language'] == lang }
  n  = lr.size.to_f
  next if n.zero?

  # v1 time
  v1_times = lr.map { |r| r['v1_time'] || 0 }
  v1_avg = (v1_times.sum / n).round(1)
  v1_sd  = stddev(v1_times).round(1)

  # v2 time
  v2_times = lr.map { |r| r['v2_time'] || 0 }
  v2_avg = (v2_times.sum / n).round(1)
  v2_sd  = stddev(v2_times).round(1)

  # total time
  total_times = lr.map { |r| (r['v1_time'] || 0) + (r['v2_time'] || 0) }
  total_avg = (total_times.sum / n).round(1)
  total_sd  = stddev(total_times).round(1)

  # turns
  v1_turns = (lr.sum { |r| claude_field(r, 'v1', 'num_turns') } / n).round(1)
  v2_turns = (lr.sum { |r| claude_field(r, 'v2', 'num_turns') } / n).round(1)

  # LOC
  v1_loc = (lr.sum { |r| r['v1_loc'] } / n).round(0)
  v2_loc = (lr.sum { |r| r['v2_loc'] } / n).round(0)

  # test results
  v1_pass = lr.count { |r| r['v1_pass'] }
  v2_pass = lr.count { |r| r['v2_pass'] }
  v1_tests = "#{v1_pass}/#{lr.size}"
  v2_tests = "#{v2_pass}/#{lr.size}"

  # cost
  total_cost = lr.sum do |r|
    %w[v1 v2].sum { |ph| claude_field(r, ph, 'cost_usd') }
  end
  avg_cost = total_cost / n

  report << "| #{lang.capitalize} " \
            "| #{v1_avg}s\u00B1#{v1_sd}s " \
            "| #{v1_turns} " \
            "| #{v1_loc} " \
            "| #{v1_tests} " \
            "| #{v2_avg}s\u00B1#{v2_sd}s " \
            "| #{v2_turns} " \
            "| #{v2_loc} " \
            "| #{v2_tests} " \
            "| #{total_avg}s\u00B1#{total_sd}s " \
            "| $#{'%.2f' % avg_cost} |"
end
report << ''

# ---------------------------------------------------------------------------
# Token Summary (per-language averages)
# ---------------------------------------------------------------------------
report << '## Token Summary'
report << '| Language | Avg Input | Avg Output | Avg Cache Create | Avg Cache Read | Avg Total | Avg Cost |'
report << '|----------|-----------|------------|------------------|----------------|-----------|----------|'

languages.each do |lang|
  lr = results.select { |r| r['language'] == lang }
  n  = lr.size.to_f
  next if n.zero?

  sum_input = sum_output = sum_cache_create = sum_cache_read = 0
  sum_cost = 0.0

  lr.each do |r|
    %w[v1 v2].each do |ph|
      sum_input        += claude_field(r, ph, 'input_tokens')
      sum_output       += claude_field(r, ph, 'output_tokens')
      sum_cache_create += claude_field(r, ph, 'cache_creation_tokens')
      sum_cache_read   += claude_field(r, ph, 'cache_read_tokens')
      sum_cost         += claude_field(r, ph, 'cost_usd')
    end
  end

  avg_total = ((sum_input + sum_output + sum_cache_create + sum_cache_read) / n).round(0)

  report << "| #{lang.capitalize} " \
            "| #{fmt((sum_input / n).round(0))} " \
            "| #{fmt((sum_output / n).round(0))} " \
            "| #{fmt((sum_cache_create / n).round(0))} " \
            "| #{fmt((sum_cache_read / n).round(0))} " \
            "| #{fmt(avg_total)} " \
            "| $#{'%.4f' % (sum_cost / n)} |"
end
report << ''

# ---------------------------------------------------------------------------
# Full Results (all trials)
# ---------------------------------------------------------------------------
report << '## Full Results'
report << '| Language | Trial | v1 Time | v1 Turns | v1 LOC | v1 Tests | v2 Time | v2 Turns | v2 LOC | v2 Tests | Total Time | Cost |'
report << '|----------|-------|---------|----------|--------|----------|---------|----------|--------|----------|------------|------|'

results.each do |r|
  v1t = r['v1_pass'] ? 'PASS' : 'FAIL'
  v2t = r['v2_pass'] ? 'PASS' : 'FAIL'
  v1_tests = "#{r['v1_passed_count']}/#{r['v1_total_count']} #{v1t}"
  v2_tests = "#{r['v2_passed_count']}/#{r['v2_total_count']} #{v2t}"

  v1_turns = claude_field(r, 'v1', 'num_turns')
  v2_turns = claude_field(r, 'v2', 'num_turns')

  total_time = ((r['v1_time'] || 0) + (r['v2_time'] || 0)).round(1)
  cost = %w[v1 v2].sum { |ph| claude_field(r, ph, 'cost_usd') }

  report << "| #{r['language'].capitalize} | #{r['trial']} " \
            "| #{r['v1_time']}s | #{v1_turns} | #{r['v1_loc']} | #{v1_tests} " \
            "| #{r['v2_time']}s | #{v2_turns} | #{r['v2_loc']} | #{v2_tests} " \
            "| #{total_time}s | $#{'%.2f' % cost} |"
end
report << ''

# ---------------------------------------------------------------------------
# Full Tokens (all trials)
# ---------------------------------------------------------------------------
report << '## Full Tokens'
report << '| Language | Trial | Phase | Input | Output | Cache Create | Cache Read | Total | Cost USD |'
report << '|----------|-------|-------|-------|--------|--------------|------------|-------|----------|'

results.each do |r|
  %w[v1 v2].each do |phase|
    cd = r["#{phase}_claude"]
    if cd
      tot = total_tokens(cd)
      report << "| #{r['language'].capitalize} | #{r['trial']} | #{phase} " \
                "| #{fmt(cd['input_tokens'] || 0)} | #{fmt(cd['output_tokens'] || 0)} " \
                "| #{fmt(cd['cache_creation_tokens'] || 0)} | #{fmt(cd['cache_read_tokens'] || 0)} " \
                "| #{fmt(tot)} | $#{'%.4f' % (cd['cost_usd'] || 0)} |"
    else
      report << "| #{r['language'].capitalize} | #{r['trial']} | #{phase} | - | - | - | - | - | - |"
    end
  end
end
report << ''

# ---------------------------------------------------------------------------
# Write
# ---------------------------------------------------------------------------

report_path = File.join(RESULTS_DIR, 'report.md')
File.write(report_path, report.join("\n") + "\n")
puts "Report written to: #{report_path}"
puts
puts report.join("\n")
