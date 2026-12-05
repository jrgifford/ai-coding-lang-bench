# frozen_string_literal: true
require_relative 'runtime'
require 'fileutils'

phase, timeout = ARGV
abort 'phase must be v1 or v2' unless %w[v1 v2].include?(phase)
FileUtils.mkdir_p('/tmp/unpack')
FileUtils.mkdir_p('/tmp/home')
ENV['HOME'] = '/tmp/home'
results = []
results << EvaluationRuntime.capture(['tar', '-xf', '/tmp/artifacts.tar', '-C', '/tmp/unpack',
  '--no-same-owner', '--no-same-permissions'], directory: '/tmp', timeout: timeout.to_i)
source = "/tmp/unpack/work/#{phase}"
if !EvaluationRuntime.success?(results.last) || !File.directory?(source) || File.symlink?(source)
  puts JSON.generate({status: 'failed', error: 'archive_extraction_failed', commands: results})
  exit 0
end
target = "/run/bench/work/#{phase}"
FileUtils.mkdir_p(target)
FileUtils.cp_r(File.join(source, '.'), target, preserve: true)
if File.file?(File.join(target, 'Makefile')) || File.file?(File.join(target, 'makefile'))
  results << EvaluationRuntime.capture(['make', '-s'], directory: target, timeout: timeout.to_i)
end
if File.file?(File.join(target, 'build.sh'))
  results << EvaluationRuntime.capture(['bash', 'build.sh'], directory: target, timeout: timeout.to_i)
end
executable = File.join(target, 'minigit')
File.chmod(0o755, executable) if File.file?(executable) && !File.symlink?(executable)
unless File.file?(executable) && File.executable?(executable)
  puts JSON.generate({status: 'failed', error: 'missing_executable', commands: results})
  exit 0
end
# The host stops this container before archiving and hashing the final tree.
puts JSON.generate({status: 'ready', build_commands_success: results.all? { |result| EvaluationRuntime.success?(result) }, commands: results})
