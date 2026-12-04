require 'minitest/autorun'
require 'tmpdir'
require 'rbconfig'
require 'open3'
require_relative '../lib/evaluation/scenario_runner'

class ScenarioRunnerTest < Minitest::Test
  # Hand-authored byte vectors; these constants never come from the Ruby oracle.
  HASH_VECTORS = {
    ''.b => '14650fb0739d0383', 'a'.b => '44bd8ad473cd9906',
    'hello'.b => '005a0d15131ec7a1', "\x00\xff\x80\n\r".b => 'ea46d91e0cf5b9bb',
    "caf\u00e9 \u2603\n".b => '84717ab307335ba2'
  }.freeze
  COMMIT = "parent: NONE\ntimestamp: 1700000000\nmessage: fixture\nfiles:\na.txt 005a0d15131ec7a1\n".freeze
  COMMIT_ID = 'ad511c989ebc0e29'.freeze
  LATER_COMMIT_ID = '4dd91e6e242aa5ca'.freeze

  class FakeExecutor
    def initialize(&behavior)
      @behavior = behavior
    end

    def call(args)
      result = { 'argv' => ['/frozen/minigit', *args], 'exit_code' => 0,
                 'stdout' => '', 'stderr' => '', 'timed_out' => false,
                 'signal' => nil, 'output_limited' => false,
                 '_before' => 1700000000, '_after' => 1700000001 }
      @behavior&.call(args, result)
      result
    end
  end

  def setup
    @root = Dir.mktmpdir('scenario-test-')
    @workspace = File.join(@root, 'workspace')
    Dir.mkdir(@workspace)
  end

  def teardown
    FileUtils.remove_entry(@root)
  end

  def runner(executor = FakeExecutor.new, phase: 'v1')
    MiniGitScenarios::Runner.new(executable: '/frozen/minigit', phase: phase, seed: 123,
                                workspace: @workspace, command_timeout: 0.2, executor: executor)
  end

  def fixture_commit(content = COMMIT, id = COMMIT_ID)
    FileUtils.mkdir_p(File.join(@workspace, '.minigit/commits'))
    File.binwrite(File.join(@workspace, '.minigit/commits', id), content)
    File.write(File.join(@workspace, '.minigit/HEAD'), "#{id}\n")
    File.write(File.join(@workspace, '.minigit/index'), '')
  end

  def test_mini_hash_literal_known_vectors
    HASH_VECTORS.each { |bytes, expected| assert_equal expected, MiniGitScenarios.mini_hash(bytes) }
    assert_equal COMMIT_ID, MiniGitScenarios.mini_hash(COMMIT)
  end

  def test_seeded_workload_has_independent_literal_fixture
    workload = MiniGitScenarios.workload(123)
    assert_equal ['binary-773630.bin', 'utf8-773630.txt', 'empty-773630.txt', 'space name-773630.txt'], workload[:order]
    assert_equal "first 277869\n".b, workload[:files]['space name-773630.txt']
    assert_equal '00ff800a0d7e42dc62e611536a7b39d6e160717e2f4920aee06f99534e', workload[:files]['binary-773630.bin'].unpack1('H*')
    assert_equal "second 654544\n", workload[:changed]
    assert_equal ''.b, workload[:files]['empty-773630.txt']
    assert_equal "caf\u00e9 \u2603\n".b, workload[:files]['utf8-773630.txt']
    assert_equal workload, MiniGitScenarios.workload(123)
    refute_equal workload, MiniGitScenarios.workload(124)
    assert workload[:files].keys.all? { |name| name.ascii_only? && !name.match?(/[\/\n]/) }
  end

  def test_commit_validates_literal_serialization_and_hash
    fixture_commit
    r = runner(FakeExecutor.new { |_args, result| result['stdout'] = "Committed #{COMMIT_ID}\n" })
    r.commit('fixture', { 'a.txt' => 'hello' }, nil, 1)
    assert r.checks.all? { |check| check['passed'] }, r.checks.inspect
    assert_equal [{ id: COMMIT_ID, timestamp: '1700000000', ordinal: 1, content: COMMIT }], r.validated_commits
  end

  def test_commit_accepts_no_terminal_newline_with_independent_hash_fixture
    fixture_commit(COMMIT.chomp("\n"), '4b24480a5afeaab9')
    r = runner(FakeExecutor.new { |_args, result| result['stdout'] = "Committed 4b24480a5afeaab9\n" })
    r.commit('fixture', { 'a.txt' => 'hello' }, nil, 1)
    assert r.checks.all? { |check| check['passed'] }, r.checks.inspect
    assert_equal '4b24480a5afeaab9', r.validated_commits.first[:id]
  end

  def test_commit_with_wrong_hash_is_not_normalized
    fixture_commit(COMMIT, '1111111111111111')
    r = runner
    r.commit('fixture', { 'a.txt' => 'hello' }, nil, 1)
    assert_empty r.validated_commits
    refute r.checks.find { |c| c['name'] == 'commit 1: content hash' }['passed']
  end

  def test_malformed_timestamp_is_not_normalized
    fixture_commit(COMMIT.sub('1700000000', 'not-an-epoch'))
    r = runner
    r.commit('fixture', { 'a.txt' => 'hello' }, nil, 1)
    assert_empty r.validated_commits
    refute r.checks.find { |c| c['name'] == 'commit 1: integer epoch' }['passed']
  end

  def test_out_of_bounds_epoch_is_diagnostic_not_correctness_failure
    fixture_commit
    r = runner(FakeExecutor.new do |_args, result|
      result['stdout'] = "Committed #{COMMIT_ID}\n"
      result['_before'] = 1700000200
      result['_after'] = 1700000201
    end)
    r.commit('fixture', { 'a.txt' => 'hello' }, nil, 1)
    assert r.checks.all? { |c| c['passed'] }
    assert_equal ['commit 1: epoch outside command wall-clock bounds'], r.diagnostics
  end

  def test_parent_union_is_rejected_even_when_file_hash_matches_head
    fixture_commit
    r = runner
    r.commit('fixture', {}, nil, 1)
    refute r.checks.find { |c| c['name'] == 'commit 1: exact staged-only serialization' }['passed']
    assert_empty r.validated_commits
  end

  def fingerprint_fixture(id, timestamp, content)
    payload = { 'commands' => [{ 'stdout' => "Committed #{id}\ncommit #{id}\nDate: #{timestamp}\n" }],
                'observations' => [{ 'path' => ".minigit/commits/#{id}",
                                     'value' => { 'base64' => Base64.strict_encode64(content) } }] }
    [payload, [{ id: id, timestamp: timestamp, ordinal: 1, content: content }]]
  end

  def test_fingerprint_normalizes_observed_commit_bytes_ids_and_times
    first = fingerprint_fixture(COMMIT_ID, '1700000000', COMMIT)
    second = fingerprint_fixture(LATER_COMMIT_ID, '1700000001', COMMIT.sub('1700000000', '1700000001'))
    assert_equal MiniGitScenarios::Fingerprint.compute(*first), MiniGitScenarios::Fingerprint.compute(*second)
    # Without independently validated commits, timestamp/hash changes remain visible.
    refute_equal MiniGitScenarios::Fingerprint.compute(first[0], []), MiniGitScenarios::Fingerprint.compute(second[0], [])
  end

  def test_fingerprint_distinguishes_wrong_outputs_not_just_pass_bits
    payload, commits = fingerprint_fixture(COMMIT_ID, '1700000000', COMMIT)
    changed = Marshal.load(Marshal.dump(payload))
    changed['commands'][0]['stdout'] += "wrong output\n"
    refute_equal MiniGitScenarios::Fingerprint.compute(payload, commits), MiniGitScenarios::Fingerprint.compute(changed, commits)
    changed['commands'][0]['stdout'] = 'invalid hash 1111111111111111 timestamp: nope'
    other = Marshal.load(Marshal.dump(changed))
    other['commands'][0]['stdout'] = 'invalid hash 2222222222222222 timestamp: bad'
    refute_equal MiniGitScenarios::Fingerprint.compute(changed, commits), MiniGitScenarios::Fingerprint.compute(other, commits)
  end

  def test_fingerprint_does_not_hide_valid_timestamp_in_wrong_record
    payload, first_commits = fingerprint_fixture(COMMIT_ID, '1700000000', COMMIT)
    _later_payload, later_commits = fingerprint_fixture(LATER_COMMIT_ID, '1700000001', COMMIT.sub('1700000000', '1700000001'))
    later_commits[0][:ordinal] = 2
    commits = first_commits + later_commits
    wrong = Marshal.load(Marshal.dump(payload))
    wrong['commands'][0]['stdout'].sub!('Date: 1700000000', 'Date: 1700000001')
    refute_equal MiniGitScenarios::Fingerprint.compute(payload, commits), MiniGitScenarios::Fingerprint.compute(wrong, commits)
  end

  def test_wrong_blob_storage_is_detected
    FileUtils.mkdir_p(File.join(@workspace, '.minigit/objects'))
    File.binwrite(File.join(@workspace, '.minigit/objects/005a0d15131ec7a1'), 'wrong')
    r = runner
    r.stage('a.txt', 'hello')
    check = r.checks.find { |c| c['name'] == 'blob a.txt' }
    refute check['passed']
    assert_equal({ 'base64' => 'aGVsbG8=' }, check['expected'])
  end

  def test_log_checks_order_fields_and_permitted_record_spacing
    c1 = { id: COMMIT_ID, timestamp: '1700000000', message: 'fixture' }
    c2 = { id: LATER_COMMIT_ID, timestamp: '1700000001', message: 'next' }
    records = ["commit #{LATER_COMMIT_ID}\nDate: 1700000001\nMessage: next", "commit #{COMMIT_ID}\nDate: 1700000000\nMessage: fixture"]
    ["\n", "\n\n"].each do |spacing|
      r = runner(FakeExecutor.new { |_args, result| result['stdout'] = records.join(spacing) + "\n" })
      r.log_check([c2, c1], 'log fixture')
      assert r.checks.last['passed']
    end
    r = runner(FakeExecutor.new { |_args, result| result['stdout'] = records.reverse.join("\n\n") + "\n" })
    r.log_check([c2, c1], 'wrong log')
    refute r.checks.last['passed']
  end

  def test_show_requires_two_space_indentation
    r = runner(FakeExecutor.new do |_args, result|
      result['stdout'] = "commit #{COMMIT_ID}\nDate: 1700000000\nMessage: fixture\nFiles:\na.txt 005a0d15131ec7a1\n"
    end)
    r.show_check(id: COMMIT_ID, timestamp: '1700000000', message: 'fixture', files: { 'a.txt' => 'hello' })
    refute r.checks.last['passed']
  end

  def test_wrong_checkout_and_reset_behavior_are_detected_without_fake_clone
    data = MiniGitScenarios.workload(123)
    data[:files].each { |name, bytes| File.binwrite(File.join(@workspace, name), bytes) }
    File.binwrite(File.join(@workspace, data[:added]), "new file\n")
    c1 = { id: COMMIT_ID, timestamp: '1700000000', message: 'fixture', files: data[:files] }
    c2 = { id: LATER_COMMIT_ID, timestamp: '1700000001', message: 'next',
           files: { data[:added] => "new file\n", data[:names][0] => ''.b, data[:names][1] => data[:changed] } }
    # This fake does not implement MiniGit. It deliberately does nothing on checkout,
    # deletes an unmentioned file, and modifies a working file on reset.
    fake = FakeExecutor.new do |args, result|
      if args[0] == 'checkout' && args[1] == COMMIT_ID
        File.unlink(File.join(@workspace, data[:extra]))
        result['stdout'] = "Checked out #{COMMIT_ID}\n"
      elsif args[0] == 'reset' && args[1] == LATER_COMMIT_ID
        File.binwrite(File.join(@workspace, data[:names][1]), 'bad reset')
        result['stdout'] = "Reset to #{LATER_COMMIT_ID}\n"
      end
    end
    r = runner(fake, phase: 'v2')
    r.run_v2(c1, c2)
    refute r.checks.find { |c| c['name'] == "checkout restores #{data[:names][0]}" }['passed']
    refute r.checks.find { |c| c['name'] == 'checkout preserves untracked file' }['passed']
    refute r.checks.find { |c| c['name'] == "reset preserves #{data[:names][1]}" }['passed']
  end

  def executable_script(body)
    path = File.join(@root, 'candidate')
    File.write(path, "#!#{RbConfig.ruby}\n#{body}\n")
    File.chmod(0o755, path)
    path
  end

  def test_executor_bounds_runtime_and_reports_signal
    script = executable_script('sleep 10')
    result = MiniGitScenarios::Executor.new(script, @workspace, 0.1).call(['init'])
    assert result['timed_out']
    assert_equal 9, result['signal']
    assert_nil result['exit_code']
  end

  def test_executor_reports_candidate_signal_without_timeout
    script = executable_script('Process.kill("TERM", Process.pid)')
    result = MiniGitScenarios::Executor.new(script, @workspace, 1).call([])
    refute result['timed_out']
    assert_equal 15, result['signal']
  end

  def test_executor_bounds_output_and_preserves_non_utf8
    script = executable_script('STDOUT.binmode; STDOUT.write("\\xff" * 200000); STDOUT.flush; sleep 10')
    result = MiniGitScenarios::Executor.new(script, @workspace, 1).call([])
    assert result['output_limited']
    assert_equal 131072, Base64.strict_decode64(result['stdout']['base64']).bytesize
    assert_equal 9, result['signal']
  end

  def test_executor_kills_descendants_after_leader_exit
    marker = File.join(@root, 'descendant-marker')
    script = executable_script("fork { STDOUT.close; STDERR.close; sleep 0.4; File.write(#{marker.inspect}, 'leaked') }; exit 0")
    result = MiniGitScenarios::Executor.new(script, @workspace, 1).call([])
    assert_equal 0, result['exit_code']
    sleep 0.5
    refute File.exist?(marker)
  end

  def test_cli_returns_zero_for_candidate_failure_and_one_for_infrastructure_failure
    script = executable_script('exit 1')
    base = [RbConfig.ruby, File.expand_path('../lib/evaluation/scenario_runner.rb', __dir__), '--executable', script,
            '--phase', 'v2', '--seed', '123', '--workspace', @workspace, '--command-timeout', '0.1']
    stdout, stderr, status = Open3.capture3(*base)
    assert status.success?, stderr
    result = JSON.parse(stdout)
    assert_equal false, result['passed']
    assert_equal [], result['errors']
    assert_equal 64, result['fingerprint'].size
    assert result['checks'].any? { |c| !c['passed'] }
    stdout, _stderr, status = Open3.capture3(*base)
    assert_equal 1, status.exitstatus
    assert_match(/workspace must be absent or an empty/, JSON.parse(stdout)['errors'].first)
  end
end
