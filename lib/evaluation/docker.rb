# frozen_string_literal: true
require 'json'
require 'fileutils'
require 'digest'

module Evaluation
  class Docker
    def initialize(commands, helpers, resources)
      @commands, @helpers, @resources = commands, helpers, resources
    end

    def flags(name, image, volume, readonly:)
      args = ['docker', 'run', '--pull=never', '--name', name, '--network', 'none', '--read-only', '--user', '1000:1000',
        '--cap-drop', 'ALL', '--security-opt', 'no-new-privileges', '--init', '--log-driver', 'none',
        '--pids-limit', @resources.fetch('pids').to_s, '--memory', @resources.fetch('memory'),
        '--cpus', @resources.fetch('cpus').to_s,
        '--tmpfs', '/tmp:rw,nosuid,nodev,size=2g,mode=1777', '--tmpfs', '/scratch:rw,exec,nosuid,nodev,size=512m,mode=1777',
        '--workdir', '/scratch', '--env', 'HOME=/scratch/home', '--env', 'LC_ALL=C.UTF-8', '--env', 'TZ=UTC',
        '--mount', "type=volume,src=#{volume},dst=#{readonly ? '/frozen,readonly' : '/run/bench'}",
        '--mount', "type=bind,src=#{@helpers},dst=/evaluation,readonly"]
      args += ['--tmpfs', '/run/bench:rw,exec,nosuid,nodev,size=2g,mode=755,uid=1000,gid=1000'] if readonly
      args + [image]
    end

    def upload(container, source, target)
      # Docker's archive upload API rejects read-only-root containers even for
      # tmpfs destinations. Stream bytes through exec; never extract on the host.
      @commands.check(['sh', '-c', 'exec docker exec -i "$1" sh -c \'cat > "$1"\' _ "$3" < "$2"',
        '_', container, source, target], timeout: 120)
    end

    def prepare(artifact, directory, timeout)
      name = "#{artifact.fetch('volume')}-build"
      @commands.check(['docker', 'image', 'inspect', artifact.fetch('image_id')])
      @commands.check(['docker', 'volume', 'create', artifact.fetch('volume')])
      @commands.check(flags(name, artifact.fetch('image_id'), artifact.fetch('volume'), readonly: false).insert(2, '--detach') + ['sleep', 'infinity'])
      upload(name, artifact.fetch('archive'), '/tmp/artifacts.tar')
      result = @commands.run(['docker', 'exec', name, 'ruby', '/evaluation/prepare.rb', artifact.fetch('phase'), timeout.to_s],
        stdout: File.join(directory, 'build.stdout.json'), stderr: File.join(directory, 'build.stderr'), timeout: timeout + 30)
      return {'status' => 'failed', 'error' => 'build_timeout'} if result[:timed_out]
      raise 'Build helper failed; inspect build.stderr' unless result[:success]
      build = JSON.parse(File.read(File.join(directory, 'build.stdout.json')))
      raise 'Invalid build helper result' unless %w[ready failed].include?(build['status'])
      @commands.check(['docker', 'stop', '--time', '1', name])
      if build['status'] == 'ready'
        # Stop every build process BEFORE freezing bytes, including escaped process groups.
        frozen = File.join(directory, 'frozen.tar')
        archive = @commands.run(['docker', 'cp', "#{name}:/run/bench/.", '-'], stdout: frozen,
          stderr: File.join(directory, 'freeze.stderr'), timeout: 120)
        raise 'Failed to archive frozen build' unless archive[:success]
        build.merge!(tree_digest(artifact, directory))
        build['frozen_archive_sha256'] = Digest::SHA256.file(frozen).hexdigest
      end
      build
    ensure
      @commands.run(['docker', 'rm', '--force', name]) if name
    end

    def tree_digest(artifact, directory)
      name = "#{artifact.fetch('volume')}-digest"
      path = File.join(directory, 'tree.json')
      result = @commands.run(flags(name, artifact.fetch('image_id'), artifact.fetch('volume'), readonly: true) +
        ['ruby', '/evaluation/tree_digest.rb', '/frozen'], stdout: path, stderr: File.join(directory, 'tree.stderr'), timeout: 120)
      raise 'Frozen-tree inspection failed' unless result[:success]
      JSON.parse(File.read(path))
    ensure
      @commands.run(['docker', 'rm', '--force', name]) if name
    end

    def restore(artifact, directory)
      frozen = File.join(directory, 'frozen.tar')
      raise 'Frozen archive missing or changed; cannot resume without rebuilding' unless File.file?(frozen) &&
        Digest::SHA256.file(frozen).hexdigest == artifact.dig('build', 'frozen_archive_sha256')
      name = "#{artifact.fetch('volume')}-restore"
      @commands.check(['docker', 'volume', 'create', artifact.fetch('volume')])
      @commands.check(flags(name, artifact.fetch('image_id'), artifact.fetch('volume'), readonly: false).insert(2, '--detach') + ['sleep', 'infinity'])
      upload(name, frozen, '/tmp/frozen.tar')
      @commands.check(['docker', 'exec', name, 'ruby', '/evaluation/restore.rb'], timeout: 150)
      @commands.check(['docker', 'stop', '--time', '1', name])
      actual = tree_digest(artifact, directory)
      raise 'Restored build does not match frozen tree' unless actual['tree_sha256'] == artifact.dig('build', 'tree_sha256')
    ensure
      @commands.run(['docker', 'rm', '--force', name]) if name
    end

    def replay(artifact, run, directory, timeout, command_timeout)
      name = "#{artifact.fetch('volume')}-replay"
      command = if run.fetch('kind') == 'baseline'
        ['/evaluation/baseline.rb', artifact.fetch('phase'), timeout.to_s]
      else
        ['/evaluation/scenario_runner.rb', '--executable', "/run/bench/work/#{artifact.fetch('phase')}/minigit",
          '--phase', artifact.fetch('phase'), '--seed', run.fetch('seed').to_s, '--workspace', '/scratch/scenario',
          '--command-timeout', command_timeout.to_s]
      end
      result = @commands.run(flags(name, artifact.fetch('image_id'), artifact.fetch('volume'), readonly: true) +
        ['ruby', '/evaluation/replay.rb', *command], stdout: File.join(directory, 'stdout.json'),
        stderr: File.join(directory, 'stderr.log'), timeout: timeout + 10)
      if result[:timed_out] || (128..192).cover?(result[:exit_code] || 0)
        observation = [result[:timed_out], result[:exit_code], *%w[stdout.json stderr.log].map { |file| Digest::SHA256.file(File.join(directory, file)).hexdigest }]
        return {'status' => result[:timed_out] ? 'timeout' : 'completed', 'passed' => false,
          'container_exit_code' => result[:exit_code], 'error' => result[:timed_out] ? 'outer_timeout' : 'container_crash',
          'fingerprint' => Digest::SHA256.hexdigest(JSON.generate(observation))}
      end
      raise 'Evaluator container failed; inspect stderr.log' unless result[:success]
      raise 'Evaluator output exceeded 128 MiB' if File.size(File.join(directory, 'stdout.json')) > 128 * 1024 * 1024
      result = JSON.parse(File.read(File.join(directory, 'stdout.json')))
      unless [true, false].include?(result['passed']) && /\A[0-9a-f]{64}\z/.match?(result.fetch('fingerprint', ''))
        raise 'Invalid evaluator result protocol'
      end
      {'status' => 'completed', 'passed' => result.fetch('passed'), 'fingerprint' => result.fetch('fingerprint'),
       'checks' => (result['checks'] || []).size, 'failed_checks' => (result['checks'] || []).reject { |c| c['passed'] }.map { |c| c['name'] }}
    ensure
      @commands.run(['docker', 'rm', '--force', name]) if name
    end

    def volume_exists?(name)
      @commands.run(['docker', 'volume', 'inspect', name])[:success]
    end

    def remove_volume(name)
      @commands.check(['docker', 'volume', 'rm', name])
    end
  end
end
