require 'minitest/autorun'
require 'tmpdir'
require 'fileutils'
require 'timeout'
require_relative '../lib/evaluation/runner'
require_relative '../lib/evaluation/runtime'
require_relative '../lib/evaluation/tree_digest'

class EvaluationTest < Minitest::Test
  BASE = File.expand_path('..', __dir__)

  class NoCommands
    def run(*) = raise('Planning must not execute commands')
    def check(*) = raise('Planning must not execute commands')
  end

  def fixture(directory)
    campaign = File.join(directory, 'campaign')
    FileUtils.mkdir_p(File.join(campaign, 'logs', 'v1'))
    File.binwrite(File.join(campaign, 'logs', 'v1', 'artifacts.tar'), 'literal archive fixture')
    File.write(File.join(campaign, 'meta.json'), JSON.generate({'schema_version' => 2,
      'image_id' => 'sha256:' + 'a' * 64, 'config' => {'resources' => {'cpus' => 4, 'memory' => '8g', 'pids' => 512}}}))
    File.write(File.join(campaign, 'results.json'), JSON.generate([{'configuration' => 'fixture-model',
      'harness' => 'claude', 'model' => 'exact-model', 'effort' => 'high', 'language' => 'python', 'trial' => 1,
      'phases' => {'v1' => {'status' => 'completed', 'agent_success' => false, 'log_path' => 'logs/v1',
        'tests' => {'passed' => 0, 'failed' => 11}}, 'v2' => {'status' => 'running'}}}]))
    campaign
  end

  def test_dry_plan_includes_failed_generated_programs_and_never_runs_commands
    Dir.mktmpdir do |directory|
      campaign = fixture(directory)
      output = File.join(directory, 'evaluation')
      runner = Evaluation::Runner.new(BASE, commands: NoCommands.new)
      stdout, stderr = capture_io do
        assert_equal 0, runner.cli(['--campaign', campaign, '--output', output, '--dry-run'])
      end
      assert_equal '', stderr
      plan = JSON.parse(stdout)
      assert_equal 1, plan['implementations']
      assert_equal 12, plan['replays'] # (one baseline + three shared seeds) × three repeats
      assert_equal [17, 101, 2027], plan['seeds']
      assert_equal 5, plan['jobs']
      assert_equal 1, plan['pending_generation_phases']
      assert_equal 0, plan['model_calls']
      refute File.exist?(output)
    end
  end

  def test_discovery_preserves_identity_and_rejects_archives_outside_campaign
    Dir.mktmpdir do |directory|
      campaign = fixture(directory)
      runner = Evaluation::Runner.new(BASE, commands: NoCommands.new)
      artifacts, pending, = runner.discover(campaigns: [campaign], phases: %w[v1 v2])
      assert_equal ['fixture-model', 'exact-model', 'python', 1, 'v1'], artifacts.first.values_at('configuration', 'model', 'language', 'trial', 'phase')
      assert_equal 1, pending
      assert_equal 0, artifacts.first.dig('generation_tests', 'passed')
      assert_empty runner.discover(campaigns: [campaign], phases: %w[v1 v2], trial: 2).first
      archive = File.join(campaign, 'logs/v1/artifacts.tar')
      FileUtils.mv(archive, File.join(directory, 'outside.tar'))
      File.symlink(File.join(directory, 'outside.tar'), archive)
      assert_raises(ArgumentError) { runner.discover(campaigns: [campaign], phases: %w[v1 v2]) }
    end
  end

  def test_generation_lock_prevents_evaluation_stage_overlap
    Dir.mktmpdir do |directory|
      campaign = fixture(directory)
      runner = Evaluation::Runner.new(directory)
      runner.instance_variable_set(:@state, {'campaigns' => [campaign]})
      File.open(File.join(campaign, '.lock'), 'w') do |lock|
        assert lock.flock(File::LOCK_EX | File::LOCK_NB)
        assert runner.generation_active?
      end
      refute runner.generation_active?
    end
  end

  def test_evaluation_isolation_flags_have_no_credentials_or_network
    driver = Evaluation::Docker.new(NoCommands.new, '/trusted/helpers', {'cpus' => 4, 'memory' => '8g', 'pids' => 512})
    args = driver.flags('replay', 'sha256:' + 'a' * 64, 'frozen-volume', readonly: true)
    assert_equal 'none', args[args.index('--network') + 1]
    assert_includes args, '--pull=never'
    assert_includes args, '--read-only'
    assert_includes args, 'type=volume,src=frozen-volume,dst=/frozen,readonly'
    assert_includes args, 'type=bind,src=/trusted/helpers,dst=/evaluation,readonly'
    refute args.any? { |s| s.match?(/docker\.sock|auth\.json|credentials|host\.docker/) }
    %w[/scratch: /run/bench:].each do |mount|
      assert_includes args.find { |arg| arg.start_with?(mount) }.split(':', 2).last.split(','), 'exec'
    end
  end

  class UploadCommands < Bench::Commands
    def initialize(environment) = @environment = environment
    def check(argv, **options) = super(argv, **options, env: @environment)
  end

  def test_archive_upload_streams_binary_bytes_without_interpreting_host_paths
    Dir.mktmpdir do |directory|
      source = File.join(directory, "archive with 'quotes';not-a-command.tar")
      File.binwrite(source, "\x00\xffpayload\n".b)
      capture = File.join(directory, 'captured.json')
      executable = File.join(directory, 'docker')
      File.write(executable, "#!/usr/bin/env ruby\nrequire 'json'; require 'base64'\nSTDIN.binmode\nFile.write(ENV.fetch('UPLOAD_CAPTURE'), JSON.generate({argv:ARGV, data:Base64.strict_encode64(STDIN.read)}))\n")
      File.chmod(0o755, executable)
      commands = UploadCommands.new({'PATH' => "#{directory}:#{ENV.fetch('PATH')}", 'UPLOAD_CAPTURE' => capture})
      Evaluation::Docker.new(commands, '/trusted/helpers', {}).upload('test-container', source, '/tmp/artifacts.tar')
      actual = JSON.parse(File.read(capture))
      assert_equal ['exec', '-i', 'test-container', 'sh', '-c', 'cat > "$1"', '_', '/tmp/artifacts.tar'], actual['argv']
      assert_equal "\x00\xffpayload\n".b, Base64.strict_decode64(actual['data'])
    end
  end

  class CrashCommands
    def run(argv, **options)
      if argv[1] == 'run'
        File.write(options.fetch(:stdout), '{"partial":"observations"}')
        File.write(options.fetch(:stderr), 'out of memory')
        {success: false, timed_out: false, exit_code: 137}
      else
        {success: true}
      end
    end
  end

  def test_container_crash_is_a_recorded_failure_not_a_passing_or_infrastructure_result
    Dir.mktmpdir do |directory|
      driver = Evaluation::Docker.new(CrashCommands.new, '/trusted/helpers', {'cpus' => 4, 'memory' => '8g', 'pids' => 512})
      result = driver.replay({'volume' => 'fixture-volume', 'image_id' => 'sha256:' + 'a' * 64, 'phase' => 'v1'},
        {'kind' => 'baseline'}, directory, 180, 5)
      assert_equal 'completed', result['status']
      assert_equal false, result['passed']
      assert_equal 137, result['container_exit_code']
      assert_equal 'container_crash', result['error']
      assert_match(/\A[0-9a-f]{64}\z/, result['fingerprint'])
    end
  end

  def test_repeatability_groups_only_identical_scenarios_and_preserves_consistent_failure
    artifact = {'runs' => [
      {'kind' => 'baseline', 'status' => 'completed', 'passed' => false, 'fingerprint' => 'a'},
      {'kind' => 'baseline', 'status' => 'completed', 'passed' => false, 'fingerprint' => 'a'},
      {'kind' => 'seeded', 'seed' => 17, 'status' => 'completed', 'passed' => true, 'fingerprint' => 'b'},
      {'kind' => 'seeded', 'seed' => 101, 'status' => 'completed', 'passed' => true, 'fingerprint' => 'c'}]}
    assert_equal 0, Evaluation::Report.inconsistent_groups(artifact)
    artifact['runs'] << {'kind' => 'seeded', 'seed' => 17, 'status' => 'completed', 'passed' => true, 'fingerprint' => 'different'}
    assert_equal 1, Evaluation::Report.inconsistent_groups(artifact)
  end

  def test_build_tree_digest_observes_bytes_permissions_and_symlinks
    Dir.mktmpdir do |directory|
      path = File.join(directory, 'program')
      File.write(path, 'one')
      File.symlink('program', File.join(directory, 'launcher'))
      initial = EvaluationTree.digest(directory)
      assert_equal 3, initial['entry_count'] # root, program, launcher
      File.write(path, 'two')
      changed = EvaluationTree.digest(directory)
      refute_equal initial['tree_sha256'], changed['tree_sha256']
      File.chmod(0o755, path)
      refute_equal changed['tree_sha256'], EvaluationTree.digest(directory)['tree_sha256']
    end
  end

  def test_runtime_retains_raw_bytes_and_limits_output_and_time
    Dir.mktmpdir do |directory|
      bytes = EvaluationRuntime.capture(['ruby', '-e', 'STDOUT.binmode; STDOUT.write([255].pack("C"))'], directory: directory, timeout: 2)
      assert_equal '/w==', bytes[:stdout_base64]
      assert_equal "\uFFFD", bytes[:stdout]
      timeout = EvaluationRuntime.capture(['ruby', '-e', 'sleep 30'], directory: directory, timeout: 0.05)
      assert timeout[:timed_out]
      refute EvaluationRuntime.success?(timeout)
      output = EvaluationRuntime.capture(['ruby', '-e', 'STDOUT.write("x" * 300000)'], directory: directory, timeout: 2)
      assert output[:output_limited]
      refute EvaluationRuntime.success?(output)
    end
  end

  class FakeDocker
    class << self
      attr_accessor :calls
    end
    def initialize(*) = nil
    def volume_exists?(*) = false
    def prepare(*)
      self.class.calls << :prepare
      {'status' => 'ready', 'tree_sha256' => 'a' * 64}
    end
    def restore(*) = self.class.calls << :restore
    def tree_digest(*) = {'tree_sha256' => 'a' * 64}
    def replay(_artifact, run, *)
      self.class.calls << :replay
      {'status' => 'completed', 'passed' => run['kind'] != 'baseline', 'fingerprint' => run['kind'] == 'baseline' ? 'b' * 64 : 'c' * 64}
    end
    def remove_volume(*) = self.class.calls << :remove
  end

  def test_resume_keeps_completed_failures_and_restores_instead_of_rebuilding
    Dir.mktmpdir do |directory|
      campaign = fixture(directory)
      output = File.join(directory, 'evaluation')
      FileUtils.mkdir_p(output)
      runner = Evaluation::Runner.new(BASE, docker_class: FakeDocker)
      artifacts, = runner.discover(campaigns: [campaign], phases: ['v1'])
      state = {'id' => 'resume-fixture', 'campaigns' => [campaign], 'seeds' => [17], 'repeats' => 2,
        'pending_phases' => 0, 'jobs' => 1, 'timeout' => 180, 'command_timeout' => 5, 'artifacts' => artifacts}
      runner.instance_variable_set(:@directory, output)
      runner.instance_variable_set(:@state, state)
      runner.instance_variable_set(:@helpers, '/trusted/helpers')
      runner.plan_replays(artifacts.first)
      FakeDocker.calls = []
      runner.run_pool
      assert_equal [false, true, false, true], artifacts.first['runs'].map { |run| run['passed'] }
      assert_equal [:prepare, :replay, :replay, :replay, :replay, :remove], FakeDocker.calls
      runner.run_pool
      assert_equal 6, FakeDocker.calls.size # No successful OR failed completed replay is rerun.
      artifacts.first['status'] = 'error'
      artifacts.first['runs'][-1]['status'] = 'error'
      runner.run_pool
      assert_equal [:restore, :replay, :remove], FakeDocker.calls.last(3)
      assert_equal 1, artifacts.first['runs'][0]['attempts'].size
      assert_equal 2, artifacts.first['runs'][-1]['attempts'].size
    end
  end

  def test_evaluation_pool_is_bounded_to_five_and_checkpoints_all_seven_results
    Dir.mktmpdir do |directory|
      runner = Evaluation::Runner.new(BASE)
      artifacts = 7.times.map { |i| {'key' => i.to_s, 'status' => 'pending', 'runs' => [{'status' => 'pending'}]} }
      state = {'id' => 'pool-fixture', 'campaigns' => [], 'seeds' => [17], 'repeats' => 1,
        'pending_phases' => 0, 'jobs' => 5, 'artifacts' => artifacts}
      runner.instance_variable_set(:@directory, directory)
      runner.instance_variable_set(:@state, state)
      entered, release = Queue.new, Queue.new
      mutex = Mutex.new
      active = peak = 0
      runner.define_singleton_method(:evaluate_artifact) do |artifact|
        mutex.synchronize { active += 1; peak = [peak, active].max }
        entered << artifact['key']
        release.pop
        update { artifact['status'] = 'completed'; artifact['runs'][0].merge!('status' => 'completed', 'passed' => true) }
        mutex.synchronize { active -= 1 }
      end
      thread = Thread.new { runner.run_pool }
      assert_equal 5, Timeout.timeout(3) { 5.times.map { entered.pop }.uniq.size }
      assert_equal 5, mutex.synchronize { active }
      7.times { release << true }
      Timeout.timeout(3) { thread.value }
      assert_equal 5, peak
      saved = JSON.parse(File.read(File.join(directory, 'evaluation.json')))
      assert_equal %w[completed completed completed completed completed completed completed], saved['artifacts'].map { |a| a['status'] }
    end
  end
end
