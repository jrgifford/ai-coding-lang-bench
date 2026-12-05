# frozen_string_literal: true
require 'tempfile'
require 'timeout'
require 'fileutils'

module Bench
  # Redirect both streams before waiting: no pipe-buffer deadlocks, even for JSONL.
  class Commands
    def run(argv, timeout: 120, stdout: nil, stderr: nil, input: nil, env: {})
      temporary = []
      out = stdout || (temporary << Tempfile.new('bench-out')).last.path
      err = stderr || (temporary << Tempfile.new('bench-err')).last.path
      [out, err].each { |p| FileUtils.mkdir_p(File.dirname(p)) }
      stdin = File::NULL
      if input
        stdin = Tempfile.new('bench-in')
        temporary << stdin
        stdin.write(input)
        stdin.flush
        stdin.rewind
      end
      started = Process.clock_gettime(Process::CLOCK_MONOTONIC)
      pid = Process.spawn(env, *argv, in: stdin, out: out, err: err, pgroup: true)
      status = nil
      timed_out = false
      begin
        Timeout.timeout(timeout) { _, status = Process.wait2(pid) }
      rescue Timeout::Error, Interrupt => exception
        timed_out = true
        Process.kill('TERM', -pid) rescue nil
        begin
          Timeout.timeout(2) { _, status = Process.wait2(pid) }
        rescue Timeout::Error
          Process.kill('KILL', -pid) rescue nil
          _, status = Process.wait2(pid)
        end
        raise exception if exception.is_a?(Interrupt)
      end
      {success: !timed_out && status.success?, exit_code: status.exitstatus,
       timed_out: timed_out, elapsed_seconds: (Process.clock_gettime(Process::CLOCK_MONOTONIC) - started).round(3),
       stdout: stdout ? nil : File.read(out), stderr: stderr ? nil : File.read(err)}
    ensure
      temporary&.each(&:close!)
    end

    def check(argv, **options)
      result = run(argv, **options)
      raise "Command failed: #{argv.first(3).join(' ')}\n#{result[:stderr]}" unless result[:success]
      result[:stdout]
    end
  end
end
