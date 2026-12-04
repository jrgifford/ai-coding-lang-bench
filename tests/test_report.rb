# frozen_string_literal: true

require 'minitest/autorun'
require 'json'
require 'tmpdir'
require 'fileutils'
require 'open3'
require 'rbconfig'

class ReportTest < Minitest::Test
  ROOT = File.expand_path('..', __dir__)

  def setup
    @directory = Dir.mktmpdir('report-test-')
  end

  def teardown
    FileUtils.remove_entry(@directory)
  end

  # Independently authored observations: all 11 v1 tests pass in ten seconds.
  def completed_phase
    {
      'status' => 'completed', 'elapsed_seconds' => 10, 'agent_success' => true, 'exit_code' => 0,
      'usage' => { 'input_tokens' => 100, 'output_tokens' => 20, 'cache_read_tokens' => 30,
                   'cache_creation_tokens' => 5, 'total_tokens' => 155, 'cost_usd' => 0 },
      'usage_complete' => true, 'tests' => { 'success' => true, 'passed' => 11, 'failed' => 0, 'total' => 11 },
      'loc' => 40, 'attempts' => []
    }
  end

  def record(configuration: 'alpha', harness: 'pi', model: 'vendor/model-a-exact', trial: 1, phases: {})
    { 'configuration' => configuration, 'harness' => harness, 'model' => model, 'effort' => 'high',
      'language' => 'ruby', 'trial' => trial, 'phases' => phases }
  end

  def write_campaign(records, meta: {})
    metadata = { 'schema_version' => 2, 'id' => 'fixture-campaign', 'created_at' => '2026-05-01T12:00:00Z',
                 'image_id' => 'image-fixture', 'cli_versions' => { 'pi' => '1.2', 'codex' => '3.4' },
                 'versions' => { 'ruby' => 'ruby fixture' }, 'trials' => 2,
                 'configurations' => ['alpha', 'beta'], 'protocol' => { 'effort' => 'high' } }.merge(meta)
    File.write(File.join(@directory, 'results.json'), JSON.generate(records))
    File.write(File.join(@directory, 'meta.json'), JSON.generate(metadata))
  end

  def generate
    stdout, stderr, status = Open3.capture3(RbConfig.ruby, File.join(ROOT, 'report.rb'), '--results-dir', @directory)
    assert status.success?, "#{stdout}\n#{stderr}"
    File.read(File.join(@directory, 'report.md'))
  end

  def table_rows(report, section)
    report.split("## #{section}\n", 2).last.split("\n## ", 2).first.lines
          .select { |line| line.start_with?('| ') }.drop(2)
          .map { |line| line.strip.split(' | ')[0..-1].tap { |cells| cells[0] = cells[0].delete_prefix('| '); cells[-1] = cells[-1].delete_suffix(' |') } }
  end

  def summary(report, configuration, phase = 'v1')
    table_rows(report, 'Results Summary').find { |row| row[0] == configuration && row[5] == phase }
  end

  def test_report_groups_exact_models_and_harnesses_without_pooling
    beta = completed_phase.merge('elapsed_seconds' => 90, 'loc' => 400)
    beta['usage']['cost_usd'] = 2
    write_campaign([record(phases: { 'v1' => completed_phase }),
                    record(configuration: 'beta', harness: 'codex', model: 'vendor/model-b-exact', phases: { 'v1' => beta })])
    report = generate
    assert_equal ['alpha', 'pi', 'vendor/model-a-exact', 'high', 'ruby', 'v1', '1/1', '1/1', '0', '0',
                  '0', '0', '0', '0', '0', '10.0', '40.0', '1/1', '$0.0000', '1/1'], summary(report, 'alpha')
    assert_equal ['beta', 'codex', 'vendor/model-b-exact', 'high', 'ruby', 'v1', '1/1', '1/1', '0', '0',
                  '0', '0', '0', '0', '0', '90.0', '400.0', '1/1', '$2.0000', '1/1'], summary(report, 'beta')
    assert_includes report, 'fixture-campaign'
    assert_includes report, 'image-fixture'
    assert_includes report, 'ruby fixture'
    assert_includes report, 'NOT a subscription bill'
  end

  def test_serial_and_parallel_timings_are_distinct_cohorts
    parallel = completed_phase.merge('elapsed_seconds' => 90, 'generation_jobs' => 5)
    write_campaign([record(phases: {'v1' => completed_phase}), record(trial: 2, phases: {'v1' => parallel})])
    report = generate
    assert_equal '10.0', summary(report, 'alpha [jobs=1]')[15]
    assert_equal '90.0', summary(report, 'alpha [jobs=5]')[15]
    assert_includes report, 'Serial and parallel timing samples are not pooled'
    assert_equal %w[1 unknown 5 unknown], table_rows(report, 'Execution Policy').map { |row| row[4] }
  end

  def test_report_excludes_missing_running_quota_error_and_incomplete_from_means
    records = [record(phases: { 'v1' => completed_phase })]
    %w[running quota error incomplete].each_with_index do |status, index|
      phase = completed_phase.merge('status' => status, 'elapsed_seconds' => 9999, 'loc' => 9999)
      phase['usage']['cost_usd'] = 999
      records << record(trial: index + 2, phases: { 'v1' => phase })
    end
    records << record(trial: 6)
    write_campaign(records)
    report = generate
    assert_equal ['1/6', '1/6', '0', '0', '1', '1', '1', '1', '1', '10.0', '40.0', '1/1', '$0.0000', '1/1'],
                 summary(report, 'alpha')[6..]
    assert_equal ['0/6', '0/6', '0', '0', '6', '0', '0', '0', '0', 'unknown', 'unknown', '0/0', 'unknown', '0/0'],
                 summary(report, 'alpha', 'v2')[6..]
    tokens = table_rows(report, 'Token Summary').first
    assert_equal ['1/1', '100.0', '20.0', '5.0', '30.0', '155.0'], tokens[6..]
  end

  def test_report_distinguishes_zero_missing_and_partial_costs
    missing = completed_phase
    missing['usage'].delete('cost_usd')
    nil_cost = completed_phase
    nil_cost['usage']['cost_usd'] = nil
    write_campaign([record(phases: { 'v1' => completed_phase }), record(trial: 2, phases: { 'v1' => missing }),
                    record(configuration: 'beta', phases: { 'v1' => nil_cost })])
    report = generate
    assert_equal ['$0.0000', '1/2'], summary(report, 'alpha')[18..]
    assert_equal ['unknown', '0/1'], summary(report, 'beta')[18..]
    assert_equal ['$0.0000', 'unknown', 'unknown', 'unknown', 'unknown', 'unknown'],
                 table_rows(report, 'Raw Phases').map(&:last)
  end

  def test_report_averages_completed_measurements_with_explicit_known_denominators
    second = completed_phase.merge('elapsed_seconds' => 30, 'loc' => 80,
                                   'usage' => { 'input_tokens' => 300, 'output_tokens' => 40,
                                                'cache_creation_tokens' => 5, 'cache_read_tokens' => 0,
                                                'total_tokens' => 345, 'cost_usd' => 1 })
    unknown = completed_phase.merge('elapsed_seconds' => nil, 'loc' => nil, 'usage' => nil, 'usage_complete' => false)
    write_campaign([record(phases: { 'v1' => completed_phase }), record(trial: 2, phases: { 'v1' => second }),
                    record(trial: 3, phases: { 'v1' => unknown })])
    report = generate
    assert_equal ['20.0', '60.0', '2/3', '$0.5000', '2/3'], summary(report, 'alpha')[15..]
    assert_equal ['2/3', '200.0', '30.0', '5.0', '15.0', '250.0'], table_rows(report, 'Token Summary').first[6..]
  end

  def test_report_requires_agent_success_and_exact_test_counts_for_valid_pass
    unsuccessful = completed_phase.merge('agent_success' => false, 'exit_code' => 1)
    short = completed_phase.merge('tests' => { 'success' => true, 'passed' => 10, 'failed' => 0, 'total' => 10 })
    bad_tests = completed_phase.merge('tests' => { 'success' => false, 'passed' => 11, 'failed' => 0, 'total' => 11 })
    v2 = completed_phase.merge('tests' => { 'success' => true, 'passed' => 30, 'failed' => 0, 'total' => 30 })
    write_campaign([record(phases: { 'v1' => unsuccessful, 'v2' => v2 }),
                    record(trial: 2, phases: { 'v1' => short, 'v2' => completed_phase }),
                    record(trial: 3, phases: { 'v1' => bad_tests })])
    report = generate
    assert_equal ['3/3', '0/3', '3', '1'], summary(report, 'alpha')[6..9]
    assert_equal ['2/3', '1/3', '1', '0'], summary(report, 'alpha', 'v2')[6..9]
    assert_equal '10.0', summary(report, 'alpha')[15] # unsuccessful agents still completed attempts
  end

  def test_report_shows_retry_count_and_usage_completeness_without_summing_prior_attempts
    phase = completed_phase.merge('usage_complete' => false,
                                  'attempts' => [{ 'status' => 'quota', 'elapsed_seconds' => 700 },
                                                 { 'status' => 'error', 'elapsed_seconds' => 800 }])
    write_campaign([record(phases: { 'v1' => phase })])
    report = generate
    assert_equal ['10.0', '40.0', '0/1'], summary(report, 'alpha')[15..17]
    assert_equal ['0/1', 'unknown', 'unknown', 'unknown', 'unknown', 'unknown'],
                 table_rows(report, 'Token Summary').first[6..]
    raw = table_rows(report, 'Raw Phases').first
    assert_equal ['completed', '2', 'true', '0', '10', '40', '11/11', '0', 'true', 'true', 'false'], raw[7..17]
  end

  def test_report_rejects_conflicting_identity_under_same_configuration
    write_campaign([record, record(model: 'different-model')])
    _stdout, stderr, status = Open3.capture3(RbConfig.ruby, File.join(ROOT, 'report.rb'), '--results-dir', @directory)
    refute status.success?
    assert_includes stderr, 'conflicting harness/model/effort'
    refute File.exist?(File.join(@directory, 'report.md'))
  end

  def test_report_handles_empty_campaign
    write_campaign([])
    report = generate
    assert_includes report, 'fixture-campaign'
    assert_empty table_rows(report, 'Results Summary')
  end

  def test_report_legacy_no_argument_invocation
    FileUtils.cp(File.join(ROOT, 'report.rb'), @directory)
    results_dir = File.join(@directory, 'results')
    FileUtils.mkdir_p(results_dir)
    legacy = [{ 'language' => 'ruby', 'trial' => 1, 'v1_time' => 10, 'v2_time' => 20,
                'v1_loc' => 40, 'v2_loc' => 70, 'v1_pass' => true, 'v2_pass' => false,
                'v1_passed_count' => 11, 'v1_total_count' => 11, 'v2_passed_count' => 29, 'v2_total_count' => 30,
                'v1_claude' => { 'num_turns' => 2, 'cost_usd' => 0.25, 'input_tokens' => 100, 'output_tokens' => 20 },
                'v2_claude' => { 'num_turns' => 4, 'cost_usd' => 0.5, 'input_tokens' => 200, 'output_tokens' => 40 } }]
    File.write(File.join(results_dir, 'results.json'), JSON.generate(legacy))
    File.write(File.join(results_dir, 'meta.json'), JSON.generate({ 'date' => 'fixture-date', 'claude_version' => 'fixture-cli', 'trials' => 1 }))
    _stdout, stderr, status = Open3.capture3(RbConfig.ruby, File.join(@directory, 'report.rb'), chdir: '/')
    assert status.success?, stderr
    report = File.read(File.join(results_dir, 'report.md'))
    assert_includes report, '# Claude Code Language Benchmark Report'
    assert_includes report, '- Date: fixture-date'
    assert_includes report, '| Ruby | 10.0s±0.0s | 2.0 | 40 | 1/1 | 20.0s±0.0s | 4.0 | 70 | 0/1 | 30.0s±0.0s | $0.75 |'
    assert_includes report, '| Ruby | 1 | 10s | 2 | 40 | 11/11 PASS | 20s | 4 | 70 | 29/30 FAIL | 30s | $0.75 |'
    assert_includes report, '| Ruby | 300 | 60 | 0 | 0 | 360 | $0.7500 |'
  end

  def test_plot_fails_closed_for_campaign_before_dependencies_or_output_creation
    [record(phases: { 'v1' => completed_phase }), nil].each do |sample|
      write_campaign(sample ? [sample] : [])
      output_dir = File.join(@directory, 'figures')
      _stdout, stderr, status = Open3.capture3('python3', File.join(ROOT, 'plot.py'), File.join(@directory, 'results.json'), '-o', output_dir)
      refute status.success?
      assert_includes stderr, 'pooling configurations, harnesses, or models would be misleading'
      assert_includes stderr, 'ruby report.rb --results-dir'
      refute_includes stderr, 'Traceback'
      refute File.exist?(output_dir)
    end
  end

  def test_plot_legacy_loader_preserves_flat_metrics_without_plot_dependencies
    legacy = [{ 'language' => 'ruby', 'trial' => 3, 'v1_time' => 10, 'v2_time' => 25,
                'v1_loc' => 40, 'v2_loc' => 70,
                'v1_claude' => { 'cost_usd' => 0.25, 'num_turns' => 2, 'output_tokens' => 20, 'cache_read_tokens' => 30 },
                'v2_claude' => { 'cost_usd' => 0.5, 'num_turns' => 4, 'output_tokens' => 60, 'cache_read_tokens' => 90 } }]
    File.write(File.join(@directory, 'results.json'), JSON.generate(legacy))
    # Replace only the DataFrame container, not the loader or any calculations.
    python = <<~PYTHON
      import json, runpy, sys, types
      pandas = types.ModuleType('pandas')
      pandas.DataFrame = lambda rows: rows
      sys.modules['pandas'] = pandas
      module = runpy.run_path(sys.argv[1])
      print(json.dumps(module['load_results'](sys.argv[2])))
    PYTHON
    stdout, stderr, status = Open3.capture3('python3', '-c', python, File.join(ROOT, 'plot.py'), File.join(@directory, 'results.json'))
    assert status.success?, stderr
    assert_equal [{ 'language' => 'ruby', 'trial' => 3, 'v1_time' => 10, 'v2_time' => 25, 'total_time' => 35,
                    'v1_loc' => 40, 'v2_loc' => 70, 'v1_cost' => 0.25, 'v2_cost' => 0.5, 'total_cost' => 0.75,
                    'v1_turns' => 2, 'v2_turns' => 4, 'total_turns' => 6,
                    'v1_output_tokens' => 20, 'v2_output_tokens' => 60, 'v1_cache_read' => 30, 'v2_cache_read' => 90 }], JSON.parse(stdout)
  end

  def test_plot_detects_campaign_rows_even_without_schema_metadata
    write_campaign([record], meta: { 'schema_version' => nil })
    _stdout, stderr, status = Open3.capture3('python3', File.join(ROOT, 'plot.py'), File.join(@directory, 'results.json'))
    refute status.success?
    assert_includes stderr, 'No plots were generated'
  end
end
