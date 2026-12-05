# frozen_string_literal: true
require 'minitest/autorun'
require 'tmpdir'
require 'stringio'
require 'open3'
require_relative '../lib/bench/runner'

class RunnerTest < Minitest::Test
  BASE = File.expand_path('..', __dir__)

  def test_default_plan_is_nine_configurations_and_810_phases_without_writes
    runner = Bench::Runner.new(BASE)
    out, = capture_io { assert_equal 0, runner.cli(['--dry-run']) }
    plan = JSON.parse(out)
    assert_equal 9, plan['configurations'].size
    assert_equal 405, plan['paired_trials']
    assert_equal 810, plan['generation_phases']
    assert_equal %w[pi-astra pi-sol pi-luna codex-astra codex-sol codex-luna claude-fable claude-sonnet claude-opus], plan['configurations'].map { |c| c['id'] }
    assert_equal %w[gpt-6.2-astra gpt-6.2-sol gpt-6-luna], plan['configurations'].select { |c| c['harness'] == 'pi' }.map { |c| c['model'] }
  end

  def test_invalid_selections_are_rejected
    [%w[--dry-run --lang elixir], %w[--dry-run --configs unknown], %w[--dry-run --trials 0],
     %w[--dry-run --lang python,python], %w[--dry-run --build], %w[--dry-run --check], %w[--wat]].each do |args|
      capture_io { assert_equal 2, Bench::Runner.new(BASE).cli(args) }
    end
  end

  def test_v2_prompt_covers_whole_spec
    text = Bench.prompt('v2', 'python')
    assert_includes text, 'ALL commands and requirements'
    refute_includes text, 'with checkout and reset commands'
  end

  def test_cli_adapters_keep_model_and_effort_explicit_and_credentials_absent
    pi = {'harness' => 'pi', 'model' => 'gpt-6.2-sol', 'effort' => 'high'}
    command = Bench::Adapters.command(pi, '/run/bench/state/v1', 'http://proxy:123', 'task')
    assert_includes command, '--no-context-files'
    assert_includes command, '/opt/pi/node_modules/pi-subagents/bundle/index.js'
    assert_equal 'gpt-6.2-sol', command[command.index('--model') + 1]
    settings = JSON.parse(Bench::Adapters.files(pi, 'http://proxy:123')['pi/settings.json'])
    assert_equal ['openai/gpt-6.2-sol'], settings.dig('subagents', 'modelScope', 'allow')
    assert_equal 'high', settings.dig('subagents', 'agentOverrides', 'reviewer', 'thinking')
    models = JSON.parse(Bench::Adapters.files(pi, 'http://proxy:123')['pi/models.json'])
    assert_equal 'http://proxy:123/openai', models.dig('providers', 'openai', 'baseUrl')
    assert_equal 'openai-responses', models.dig('providers', 'openai', 'api')
    refute_match(/auth\.json|\.credentials\.json|\.codex\/auth/, Bench::Adapters.files(pi, 'http://proxy:123').to_json)
  end

  def test_codex_cached_tokens_are_not_double_counted
    Dir.mktmpdir do |dir|
      path = File.join(dir, 'out')
      File.write(path, "{\"type\":\"turn.completed\",\"usage\":{\"input_tokens\":100,\"cached_input_tokens\":40,\"output_tokens\":20}}\n")
      usage, complete, success = Bench::Adapters.usage({'harness' => 'codex'}, path)
      assert complete
      assert success
      assert_equal 60, usage['input_tokens']
      assert_equal 40, usage['cache_read_tokens']
      assert_equal 120, usage['total_tokens']
      assert_nil usage['cost_usd']
    end
  end

  def test_claude_result_usage_and_error
    Dir.mktmpdir do |dir|
      path = File.join(dir, 'out')
      File.write(path, '{"type":"result","is_error":true,"usage":{"input_tokens":11,"output_tokens":17,"cache_read_input_tokens":19,"cache_creation_input_tokens":23},"total_cost_usd":0}')
      usage, complete, success = Bench::Adapters.usage({'harness' => 'claude'}, path)
      assert_equal 70, usage['total_tokens']
      assert_equal 0, usage['cost_usd']
      assert complete
      refute success
    end
  end

  def test_quota_in_child_is_detected_from_host_proxy_log
    Dir.mktmpdir do |dir|
      out, err = %w[out err].map { |name| File.join(dir, name) }
      File.write(out, '{"type":"turn.completed","usage":{"input_tokens":1,"output_tokens":2}}')
      File.write(err, '')
      runner = Bench::Runner.new(BASE)
      refute runner.quota?({}, out, err, true)
      File.write(File.join(dir, 'proxy.log'), "{\"event\":\"upstream_error\",\"status\":429}\n")
      assert runner.quota?({}, out, err, true)
    end
  end

  def test_five_workers_checkpoint_without_losing_other_workers_results
    Dir.mktmpdir do |directory|
      runner = Bench::Runner.new(BASE)
      runner.instance_variable_set(:@directory, directory)
      runner.instance_variable_set(:@meta, {'id' => 'parallel-fixture', 'jobs' => 5})
      rows = 7.times.map { |i| {'configuration' => "m#{i}", 'language' => 'python', 'trial' => 1, 'phases' => {}} }
      entered, release = Queue.new, Queue.new
      guard = Mutex.new
      active = peak = 0
      runner.define_singleton_method(:trial) do |record, all|
        guard.synchronize { active += 1; peak = [peak, active].max }
        entered << record['configuration']
        release.pop
        %w[v1 v2].each do |phase|
          persist_phase(record, phase, {'status' => 'completed', 'generation_jobs' => 5, 'marker' => record['configuration']}, all)
        end
        guard.synchronize { active -= 1 }
      end
      capture_io do
        thread = Thread.new { runner.run_pool(rows) }
        first = Timeout.timeout(3) { 5.times.map { entered.pop } }
        assert_equal 5, first.uniq.size
        assert_equal 5, guard.synchronize { active }
        7.times { release << true }
        Timeout.timeout(3) { thread.value }
      end
      assert_equal 5, peak
      saved = JSON.parse(File.read(File.join(directory, 'results.json')))
      assert_equal %w[m0 m1 m2 m3 m4 m5 m6], saved.map { |r| r['configuration'] }
      saved.each do |record|
        assert_equal 'jobs=5', record['execution_profile']
        assert_equal [record['configuration'], record['configuration']], %w[v1 v2].map { |p| record.dig('phases', p, 'marker') }
      end
    end
  end

  def test_halted_pool_finishes_inflight_work_without_admitting_more_trials
    Dir.mktmpdir do |directory|
      runner = Bench::Runner.new(BASE)
      runner.instance_variable_set(:@directory, directory)
      runner.instance_variable_set(:@meta, {'jobs' => 5})
      rows = 8.times.map { |i| {'configuration' => "m#{i}", 'language' => 'python', 'trial' => 1, 'phases' => {}} }
      entered, release = Queue.new, Queue.new
      runner.define_singleton_method(:trial) { |record, _all| entered << record['configuration']; release.pop }
      capture_io do
        thread = Thread.new { runner.run_pool(rows) }
        assert_equal 5, Timeout.timeout(3) { 5.times.map { entered.pop }.uniq.size }
        runner.instance_variable_get(:@state_lock).synchronize { runner.instance_variable_set(:@halt, true) }
        5.times { release << true }
        Timeout.timeout(3) { thread.value }
      end
      assert entered.empty?, 'No remaining trial may be admitted after the halt latch'
    end
  end

  def test_execution_profile_preserves_serial_and_parallel_phases
    runner = Bench::Runner.new(BASE)
    runner.instance_variable_set(:@meta, {'created_at' => '2026-12-04T00:00:00Z'})
    row = {'phases' => {'v1' => {'status' => 'completed'}}}
    runner.configure_jobs([row], 5)
    assert_equal 1, row.dig('phases', 'v1', 'generation_jobs')
    assert_equal 'jobs=1', row['execution_profile']
    row['phases']['v2'] = {'generation_jobs' => 5, 'status' => 'completed'}
    runner.update_execution_profile(row)
    assert_equal 'jobs=1+5', row['execution_profile']
  end

  def test_execution_migration_rejects_task_or_target_runner_changes
    Dir.mktmpdir do |directory|
      FileUtils.mkdir_p(File.join(directory, 'lib/bench'))
      File.write(File.join(directory, 'lib/bench/runner.rb'), 'scheduler fixture')
      File.write(File.join(directory, 'SPEC-v1.txt'), 'unchanged task fixture')
      File.write(File.join(directory, 'execution-migrations.json'), JSON.generate({'old-digest' => {
        'target_runner_sha256' => Digest::SHA256.hexdigest('scheduler fixture'),
        'unchanged_files' => {'SPEC-v1.txt' => Digest::SHA256.hexdigest('unchanged task fixture')}}}))
      runner = Bench::Runner.new(directory)
      assert runner.verified_execution_migration?('old-digest')
      refute runner.verified_execution_migration?('unknown-digest')
      File.write(File.join(directory, 'SPEC-v1.txt'), 'different task')
      refute runner.verified_execution_migration?('old-digest')
      File.write(File.join(directory, 'SPEC-v1.txt'), 'unchanged task fixture')
      File.write(File.join(directory, 'lib/bench/runner.rb'), 'unapproved runner')
      refute runner.verified_execution_migration?('old-digest')
    end
  end

  def test_command_drains_both_streams_and_retains_exit_status
    result = Bench::Commands.new.run(['ruby', '-e', '$stdout.write("x" * 100_000); $stderr.write("y" * 100_000); exit 7'])
    assert_equal 7, result[:exit_code]
    refute result[:success]
    assert_equal 100_000, result[:stdout].bytesize
    assert_equal 100_000, result[:stderr].bytesize
  end

  def test_command_timeout_terminates_process_group
    result = Bench::Commands.new.run(['ruby', '-e', 'sleep 30'], timeout: 0.1)
    assert result[:timed_out]
    refute result[:success]
    assert_operator result[:elapsed_seconds], :<, 4
  end

  class FakeContainer
    attr_reader :prepared
    def initialize
      @prepared = []
      @fail_v2 = true
    end
    def name; 'fixture-container'; end
    def network; 'fixture-network'; end
    def start; end
    def prepare(phase); @prepared << phase; "/run/bench/state/#{phase}"; end
    def write(*); end
    def generate(_config, root, _endpoint, _prompt, out, err)
      if root.end_with?('/v2') && @fail_v2
        @fail_v2 = false
        raise 'simulated interruption'
      end
      File.write(out, '{"type":"result","is_error":false,"usage":{"input_tokens":4,"output_tokens":6}}')
      File.write(err, '')
      {success: true, exit_code: 0, timed_out: false, elapsed_seconds: 1.25}
    end
    def metrics(*); {'loc' => 3}; end
    def tests(phase, *)
      count = phase == 'v1' ? 11 : 30
      {'success' => true, 'passed' => count, 'failed' => 0, 'total' => count}
    end
    def archive(*); end
    def cleanup(**); end
  end

  class FakeProxy
    def initialize(*); end
    def start(*, **); end
    def endpoint; 'http://fixture:8080'; end
    def stop; end
  end

  class FakeCommands
    def run(*); {success: true}; end
    def check(*); ''; end
  end

  def test_checkpoint_preserves_v1_and_resumes_only_interrupted_v2
    Dir.mktmpdir do |directory|
      container = FakeContainer.new
      factory = Object.new
      factory.define_singleton_method(:new) { |*| container }
      runner = Bench::Runner.new(BASE, commands: FakeCommands.new, container_class: factory, proxy_class: FakeProxy)
      runner.instance_variable_set(:@directory, directory)
      runner.instance_variable_set(:@meta, {'id' => 'resume-fixture'})
      runner.instance_variable_set(:@config, {'image' => 'fixture-image'})
      record = {'configuration' => 'claude-fixture', 'harness' => 'claude', 'model' => 'claude-sonnet-5-5',
        'effort' => 'high', 'language' => 'python', 'trial' => 1, 'phases' => {}}
      capture_io do
        assert_raises(RuntimeError) { runner.trial(record, [record]) }
        saved = JSON.parse(File.read(File.join(directory, 'results.json'))).first
        assert_equal 'completed', saved.dig('phases', 'v1', 'status')
        assert_equal 'error', saved.dig('phases', 'v2', 'status')
        runner.trial(saved, [saved])
        resumed = JSON.parse(File.read(File.join(directory, 'results.json'))).first
        assert_equal 'completed', resumed.dig('phases', 'v2', 'status')
        assert_equal 1, resumed.dig('phases', 'v2', 'attempts').size
        assert_equal %w[v1 v2 v2], container.prepared
        assert_equal 11, resumed.dig('phases', 'v1', 'tests', 'passed')
        assert_equal 30, resumed.dig('phases', 'v2', 'tests', 'passed')
      end
    end
  end

  def test_pi_metrics_counts_child_once_and_skips_stream_events
    Dir.mktmpdir do |dir|
      state = File.join(dir, 'state')
      work = File.join(dir, 'work')
      FileUtils.mkdir_p([state, work])
      File.write(File.join(work, 'main.py'), "print(1)\n\n# comment\n")
      File.symlink('/etc/passwd', File.join(work, 'secret.py'))
      parent = {'role' => 'assistant', 'model' => 'gpt-6.2-sol', 'thinkingLevel' => 'high', 'timestamp' => 1,
        'usage' => {'input' => 2, 'output' => 3, 'cacheRead' => 5, 'cacheWrite' => 7, 'cost' => {'total' => 0.1}}}
      child = {'role' => 'assistant', 'model' => 'gpt-6.2-sol', 'thinkingLevel' => 'high', 'timestamp' => 2,
        'usage' => {'input' => 11, 'output' => 13, 'cacheRead' => 17, 'cacheWrite' => 19, 'cost' => {'total' => 0.2}}}
      File.write(File.join(state, 'parent.jsonl'), [{type: 'session', id: 'parent'}, {type: 'message', message: parent}].map(&:to_json).join("\n"))
      File.write(File.join(state, 'child.jsonl'), [{type: 'session', id: 'child'}, {type: 'message', message: parent}, {type: 'message', message: child}].map(&:to_json).join("\n"))
      File.open(File.join(state, 'parent.jsonl'), 'a') do |file|
        file.write("\n" + {type: 'compaction', id: 'summary-1', usage: {input: 3, output: 5}}.to_json)
        file.write("\n" + {type: 'usage', id: 'aux-1', usage: {input: 0, output: 0, cacheRead: 2}}.to_json)
      end
      File.write(File.join(state, 'events.jsonl'), {type: 'message_end', message: parent}.to_json + "\n")
      out, status = Open3.capture2('ruby', File.join(BASE, 'docker/metrics.rb'), state, work, 'py', 'gpt-6.2-sol', 'high')
      assert status.success?
      metrics = JSON.parse(out)
      assert_equal 2, metrics['loc']
      assert_equal 87, metrics.dig('pi_usage', 'total_tokens')
      assert_equal 16, metrics.dig('pi_usage', 'input_tokens')
      assert_equal 2, metrics['sessions']
      assert metrics['usage_complete']
      assert_equal ['high'], metrics['actual_efforts']
      File.write(File.join(state, 'worker_0_meta.json'), '{"exitCode":1,"model":"openai/gpt-6.2-sol:low"}')
      out, = Open3.capture2('ruby', File.join(BASE, 'docker/metrics.rb'), state, work, 'py', 'gpt-6.2-sol', 'high')
      failed = JSON.parse(out)
      refute failed['usage_complete']
      assert_includes failed['errors'], 'child_exit_failure'
      assert_includes failed['errors'], 'unexpected_effort'
    end
  end
end
