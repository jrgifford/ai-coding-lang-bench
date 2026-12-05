# frozen_string_literal: true
require 'json'
require 'fileutils'
require 'shellwords'
require 'tmpdir'

module Bench
  class TrialContainer
    attr_reader :volume, :name, :network, :gateway
    def initialize(commands, config, name, volume)
      @commands, @config, @name, @volume = commands, config, name, volume
      @network = "#{name}-net"
    end

    def start
      @commands.check(['docker', 'network', 'create', '--internal', @network])
      @gateway = JSON.parse(@commands.check(['docker', 'network', 'inspect', @network])).first.fetch('IPAM').fetch('Config').first.fetch('Gateway')
      @commands.check(['docker', 'volume', 'create', @volume])
      r = @config.fetch('resources')
      @commands.check(['docker', 'run', '--detach', '--name', @name, '--network', @network,
        '--init', '--read-only', '--cap-drop', 'ALL', '--security-opt', 'no-new-privileges',
        '--pids-limit', r.fetch('pids').to_s, '--memory', r.fetch('memory'), '--cpus', r.fetch('cpus').to_s,
        '--tmpfs', '/tmp:rw,nosuid,nodev,size=1g', '--mount', "type=volume,src=#{@volume},dst=/run/bench",
        @config.fetch('image')])
      exec(['mkdir', '-p', '/run/bench/work', '/run/bench/state'])
    end

    def exec(argv, work: '/run/bench', **options)
      @commands.check(['docker', 'exec', '-i', '--workdir', work, @name, *argv], **options)
    end

    def prepare(phase)
      # All generated file operations happen inside the credential-free container.
      # --remove-destination prevents a generated test-script symlink from redirecting the write.
      script = if phase == 'v1'
        'rm -rf /run/bench/work/v1; mkdir -p /run/bench/work/v1'
      else
        'rm -rf /run/bench/work/v2; cp -a /run/bench/work/v1 /run/bench/work/v2; ' \
        'rm -rf /run/bench/work/v2/.pi /run/bench/work/v2/.claude /run/bench/work/v2/.codex ' \
        '/run/bench/work/v2/.agents /run/bench/work/v2/.git /run/bench/work/v2/testrepo'
      end
      script += "; cp --remove-destination /opt/benchmark/SPEC-#{phase}.txt /opt/benchmark/test-#{phase}.sh /run/bench/work/#{phase}/"
      exec(['sh', '-c', script])
      root = "/run/bench/state/#{phase}"
      exec(['sh', '-c', "rm -rf #{root}; mkdir -p #{root}/home #{root}/tmp"])
      root
    end

    def write(path, content)
      exec(['mkdir', '-p', File.dirname(path)])
      exec(['sh', '-c', 'cat > "$1"', '_', path], input: content)
    end

    def generate(config, root, endpoint, prompt, out, err)
      result = @commands.run(['docker', 'exec', '-i', '--workdir', "/run/bench/work/#{File.basename(root)}", @name,
        *Adapters.command(config, root, endpoint, prompt)], stdout: out, stderr: err, timeout: @config.fetch('phase_timeout'))
      # Killing a docker exec client does not kill its in-container process tree.
      @commands.run(['docker', 'kill', @name]) if result[:timed_out]
      result
    end

    def tests(phase, out, err)
      work = "/run/bench/work/#{phase}"
      exec(['cp', '--remove-destination', "/opt/benchmark/test-#{phase}.sh", "#{work}/test-#{phase}.sh"])
      result = @commands.run(['docker', 'exec', '--workdir', work, @name, 'bash', "test-#{phase}.sh"],
        stdout: out, stderr: err, timeout: @config.fetch('test_timeout'))
      @commands.run(['docker', 'kill', @name]) if result[:timed_out]
      output = File.read(out)
      passed = output.scan(/^PASSED:\s*(\d+)\s*$/).last&.first&.to_i || 0
      failed = output.scan(/^FAILED:\s*(\d+)\s*$/).last&.first&.to_i || 0
      {'success' => result[:success] && failed.zero? && passed == EXPECTED_TESTS.fetch(phase),
       'passed' => passed, 'failed' => failed, 'total' => passed + failed}
    end

    def metrics(root, language, model, effort = 'high')
      JSON.parse(exec(['ruby', '/opt/benchmark/docker/metrics.rb', root,
        "/run/bench/work/#{File.basename(root)}", LANGUAGES.fetch(language)[:exts].join(','), model, effort]))
    end

    def archive(path)
      @commands.check(['docker', 'cp', "#{@name}:/run/bench/.", '-'], stdout: path, timeout: 120)
    end

    def cleanup(remove_volume: false)
      @commands.run(['docker', 'rm', '--force', @name])
      @commands.run(['docker', 'network', 'rm', @network])
      @commands.run(['docker', 'volume', 'rm', @volume]) if remove_volume
    end
  end

  class AuthProxy
    attr_reader :endpoint
    def initialize(base, commands)
      @base, @commands = base, commands
    end

    def start(harness, model, network, directory, image:)
      ready = File.join(directory, 'proxy-ready.json')
      FileUtils.rm_f(ready)
      @socket_directory = Dir.mktmpdir('minigit-auth-')
      @log = File.open(File.join(directory, 'proxy.log'), 'w')
      @pid = Process.spawn('python3', File.join(@base, 'auth_proxy.py'), '--provider', harness,
        '--model', model, '--socket', File.join(@socket_directory, 'auth.sock'), '--ready-file', ready,
        out: @log, err: @log, pgroup: true)
      Timeout.timeout(75) do
        until File.exist?(ready)
          raise 'Auth proxy failed to start; see proxy.log' if Process.waitpid(@pid, Process::WNOHANG)
          sleep 0.05
        end
      end
      @relay = "#{network}-relay"
      @commands.check(['docker', 'run', '--detach', '--name', @relay, '--network', network,
        '--user', "#{Process.uid}:#{Process.gid}", '--read-only', '--cap-drop', 'ALL',
        '--security-opt', 'no-new-privileges', '--pids-limit', '64', '--memory', '256m', '--cpus', '1',
        '--mount', "type=bind,src=#{@socket_directory},dst=/broker,readonly",
        image, 'python3', '/opt/benchmark/docker/socket_bridge.py'])
      info = JSON.parse(@commands.check(['docker', 'inspect', @relay])).first
      address = info.fetch('NetworkSettings').fetch('Networks').fetch(network).fetch('IPAddress')
      @endpoint = "http://#{address}:8080"
    end

    def stop
      @commands.run(['docker', 'rm', '--force', @relay]) if @relay
      if @pid
        Process.kill('TERM', -@pid) rescue nil
        Process.waitpid(@pid) rescue nil
      end
      @log&.close
      FileUtils.remove_entry(@socket_directory) if @socket_directory && File.exist?(@socket_directory)
      @pid = @relay = @socket_directory = nil
    end
  end
end
