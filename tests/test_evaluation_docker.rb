require 'minitest/autorun'
require 'tmpdir'
require 'json'
require_relative '../lib/evaluation/runner'

class EvaluationDockerIntegrationTest < Minitest::Test
  BASE = File.expand_path('..', __dir__)

  def test_saved_trial_executes_without_models_and_reuses_a_frozen_build
    skip 'Set MINIGIT_EVALUATION_INTEGRATION=1 after generation stops' unless ENV['MINIGIT_EVALUATION_INTEGRATION'] == '1'
    campaign = ENV.fetch('MINIGIT_EVALUATION_CAMPAIGN')
    output = ENV['MINIGIT_EVALUATION_OUTPUT'] || File.join(Dir.mktmpdir('minigit-evaluation-integration-'), 'evaluation')
    puts "Offline integration evidence: #{output}"
    runner = Evaluation::Runner.new(BASE)
    args = ['--campaign', campaign, '--output', output, '--jobs', '1', '--seeds', '17', '--repeats', '2']
    {'CONFIG' => '--configs', 'LANG' => '--lang', 'TRIAL' => '--trial'}.each do |suffix, flag|
      value = ENV["MINIGIT_EVALUATION_#{suffix}"]
      args += [flag, value] if value
    end
    assert_equal 0, runner.cli(args)
    state = JSON.parse(File.read(File.join(output, 'evaluation.json')))
    assert_equal 'completed', state['status']
    assert_equal 2, state['artifacts'].size
    state['artifacts'].each do |artifact|
      assert_equal 'ready', artifact.dig('build', 'status')
      assert_equal 1, artifact['build_attempts'].size
      assert_equal 4, artifact['runs'].size
      baseline = artifact['runs'].select { |run| run['kind'] == 'baseline' }
      assert_equal [true, true], baseline.map { |run| run['passed'] }
      baseline.each do |run|
        logs = run['attempts'].last.fetch('log_path')
        result = JSON.parse(File.read(File.join(output, logs, 'stdout.json')))
        assert_equal artifact['phase'] == 'v1' ? 11 : 30, result['passed_count']
      end
      # The seeded oracle may discover real bugs in the generated trial. Its
      # correctness outcome is data, not a prerequisite for this plumbing test.
      seeded = artifact['runs'].select { |run| run['kind'] == 'seeded' }
      assert_equal %w[completed completed], seeded.map { |run| run['status'] }
      seeded.each { |run| assert_match(/\A[0-9a-f]{64}\z/, run['fingerprint']) }
      assert File.file?(File.join(output, artifact['build']['directory'], 'frozen.tar'))
    end
  end
end
