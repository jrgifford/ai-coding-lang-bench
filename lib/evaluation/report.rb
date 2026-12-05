# frozen_string_literal: true
module Evaluation
  module Report
    def self.inconsistent_groups(artifact)
      artifact.fetch('runs', []).select { |r| %w[completed timeout].include?(r['status']) }
        .group_by { |r| [r['kind'], r['seed']] }.values.count do |runs|
          runs.map { |r| [r['status'], r['passed'], r['fingerprint']] }.uniq.size > 1
        end
    end

    def self.render(meta, artifacts)
      lines = ['# Frozen Implementation Correctness and Repeatability', '',
        "- Evaluation: #{meta['id']}", "- Generation campaigns: #{meta['campaigns'].join(', ')}",
        "- Shared seeds: #{meta['seeds'].join(', ')}", "- Repeats per baseline/seed: #{meta['repeats']}",
        '- No coding agents, model calls, code repairs, or runtime-performance ranking.',
        "- Pending generation phases excluded from this snapshot: #{meta['pending_phases']}", '',
        'Each replay uses a fresh offline container and repository, starting from a private copy of the same read-only frozen build. ' \
        'Builds are prepared once per implementation; launchers may write caches to their disposable copy, but no execution tree is reused or repaired. Results are not repeated builds. ' \
        'Inconsistency means multiple observed fingerprints for the SAME implementation and scenario; different seeds are not compared.', '',
        '| Configuration | Model | Language | Trial | Phase | Build | Completed/Planned | Passed | Failed | Timeouts | Inconsistent scenarios |',
        '| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |']
      artifacts.each do |a|
        finished = a['runs'].select { |r| %w[completed timeout].include?(r['status']) }
        values = [a['configuration'], a['model'], a['language'], a['trial'], a['phase'], a.dig('build', 'status') || 'pending',
          "#{finished.size}/#{a['runs'].size}", finished.count { |r| r['passed'] },
          finished.count { |r| !r['passed'] }, finished.count { |r| r['status'] == 'timeout' }, inconsistent_groups(a)]
        lines << '| ' + values.map { |v| v.to_s.gsub('|', '\\|').gsub(/[\r\n]/, ' ') }.join(' | ') + ' |'
      end
      lines += ['', '## Reading the results', '',
        '- A consistently failing program is still a failure, even if it is repeatable.',
        '- A build failure is reported separately and never counted as a passing or completed replay.',
        '- Full checks, expected/actual values, command outputs, crashes and timeout evidence are in each replay directory.',
        '- Baseline fingerprints compare public test outcomes; seeded scenarios compare normalized observations. Valid timestamp/derived-commit-ID variation is excluded, not arbitrary output differences.',
        '- Infrastructure errors interrupt evaluation and remain visible in evaluation.json; they are not treated as successful program executions.',
        '- These are public, spec-based scenarios, not an exhaustive correctness proof, mutation score, hidden-test security assessment, or performance benchmark.', '']
      lines.join("\n")
    end
  end
end
