# frozen_string_literal: true
# Trusted helpers used inside offline, credential-free evaluation containers.
require 'json'
require 'open3'
require 'timeout'
require 'base64'
require 'digest'

module EvaluationRuntime
  LIMIT = 256 * 1024

  def self.capture(argv, directory:, timeout:)
    buffers = [String.new(encoding: Encoding::BINARY), String.new(encoding: Encoding::BINARY)]
    limited = false
    timed_out = false
    status = nil
    Open3.popen3(*argv, chdir: directory, pgroup: true) do |input, output, error, waiter|
      input.close
      readers = [output, error].each_with_index.map do |stream, index|
        Thread.new do
          loop do
            chunk = stream.readpartial(16_384)
            remaining = LIMIT - buffers[index].bytesize
            buffers[index] << chunk.byteslice(0, [remaining, 0].max)
            if chunk.bytesize > remaining
              limited = true
              Process.kill('KILL', -waiter.pid) rescue nil
            end
          end
        rescue EOFError, IOError
          nil
        end
      end
      begin
        Timeout.timeout(timeout) { status = waiter.value }
      rescue Timeout::Error
        timed_out = true
        Process.kill('KILL', -waiter.pid) rescue nil
        status = waiter.value
      ensure
        # A successful leader must not leave descendants holding pipes or
        # continuing to modify the build tree after its command completes.
        Process.kill('KILL', -waiter.pid) rescue nil
        readers.each do |reader|
          reader.join(1)
          reader.kill if reader.alive?
        end
      end
    end
    {exit_code: status&.exitstatus, signal: status&.termsig, timed_out: timed_out, output_limited: limited,
      stdout: buffers[0].force_encoding('UTF-8').scrub, stderr: buffers[1].force_encoding('UTF-8').scrub,
      stdout_base64: Base64.strict_encode64(buffers[0]), stderr_base64: Base64.strict_encode64(buffers[1])}
  end

  def self.success?(result)
    result[:exit_code] == 0 && !result[:timed_out] && !result[:output_limited] && result[:signal].nil?
  end
end
