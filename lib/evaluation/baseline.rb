# frozen_string_literal: true
require_relative 'runtime'
require 'fileutils'
require 'shellwords'

phase, timeout = ARGV
expected = {'v1' => 11, 'v2' => 30}.fetch(phase)
suite = '/scratch/suite'
FileUtils.mkdir_p(suite)
FileUtils.mkdir_p('/scratch/home')
ENV['HOME'] = '/scratch/home'
FileUtils.cp("/opt/benchmark/test-#{phase}.sh", suite)
# Keep the frozen implementation read-only. The public suite's repository and
# launcher live in fresh scratch; its build auto-detection sees no Makefile.
File.write(File.join(suite, 'minigit'), "#!/bin/sh\nexec #{Shellwords.escape("/run/bench/work/#{phase}/minigit")} \"$@\"\n")
File.chmod(0o755, File.join(suite, 'minigit'))
result = EvaluationRuntime.capture(['bash', "test-#{phase}.sh"], directory: suite, timeout: timeout.to_i)
checks = result[:stdout].scan(/^(PASS|FAIL): (.*)$/).map { |state, name| {name: name, passed: state == 'PASS'} }
passed = result[:stdout].scan(/^PASSED:\s*(\d+)\s*$/).last&.first&.to_i
failed = result[:stdout].scan(/^FAILED:\s*(\d+)\s*$/).last&.first&.to_i
fingerprint = Digest::SHA256.hexdigest(JSON.generate({checks: checks,
  passed: passed, failed: failed, exit_code: result[:exit_code], signal: result[:signal],
  timed_out: result[:timed_out], output_limited: result[:output_limited]}))
puts JSON.generate({schema_version: 1, kind: 'baseline', phase: phase,
  passed: EvaluationRuntime.success?(result) && passed == expected && failed == 0 && checks.size == expected,
  passed_count: passed, failed_count: failed, expected_count: expected,
  fingerprint: fingerprint, checks: checks, command: result})
