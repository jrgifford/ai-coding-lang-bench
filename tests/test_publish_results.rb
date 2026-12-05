require 'minitest/autorun'
require 'tmpdir'
require_relative '../publish-results'

class PublishedResultsTest < Minitest::Test
  def write(directory, file, value)
    File.write(File.join(directory, file), JSON.generate(value))
  end

  def test_generation_snapshot_preserves_completed_failures_and_removes_local_details
    Dir.mktmpdir do |directory|
      write(directory, 'meta.json', {'schema_version' => 2, 'id' => '20261204T123456Z-abcdef', 'private' => '/host/private'})
      write(directory, 'results.json', [{'configuration' => 'example', 'volume' => 'local-volume', 'phases' => {
        'v1' => {'status' => 'completed', 'log_path' => 'logs/local', 'agent_success' => true,
                 'tests' => {'passed' => 9, 'failed' => 2, 'total' => 11}, 'attempts' => [{'status' => 'error', 'error' => 'raw message'}]}
      }}])
      meta, rows = PublishedResults.generation(directory)
      assert_equal ['partial', 1, 2], meta.values_at('snapshot_status', 'completed_phases', 'planned_phases')
      assert_equal [{'configuration' => 'example', 'phases' => {'v1' => {'status' => 'completed', 'agent_success' => true,
        'tests' => {'passed' => 9, 'failed' => 2, 'total' => 11}, 'attempts' => [{'status' => 'error'}]}}}], rows
      refute meta.key?('private')
    end
  end

  def test_evaluation_snapshot_keeps_replay_outcomes_and_only_public_provenance
    Dir.mktmpdir do |directory|
      write(directory, 'evaluation.json', {'schema_version' => 1, 'campaigns' => ['/host/private'],
        'sources' => [{'directory' => '/host/private', 'meta_sha256' => 'digest', 'meta' => {'id' => 'campaign'}}],
        'artifacts' => [{'campaign' => '/host/private', 'archive' => '/host/private/archive', 'archive_sha256' => 'frozen-input',
          'build' => {'status' => 'ready', 'commands' => [{'stderr' => 'private output'}]},
          'runs' => [{'status' => 'completed', 'passed' => false, 'fingerprint' => 'observation', 'failed_checks' => ['failed'],
                    'attempts' => [{'log_path' => 'raw-evidence'}]}, {'status' => 'pending'}]}]})
      meta, rows = PublishedResults.evaluation(directory)
      assert_equal ['campaign'], meta['campaigns']
      assert_equal [{'meta_sha256' => 'digest', 'campaign' => 'campaign'}], meta['sources']
      assert_equal [{'campaign' => 'campaign', 'archive_sha256' => 'frozen-input', 'build' => {'status' => 'ready'},
        'runs' => [{'status' => 'completed', 'passed' => false, 'fingerprint' => 'observation', 'failed_check_count' => 1, 'attempt_count' => 1},
                   {'status' => 'pending', 'attempt_count' => 0}]}], rows
    end
  end
end
