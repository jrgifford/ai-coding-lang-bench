#!/usr/bin/env ruby
# Standalone, model-free MiniGit specification scenarios (Ruby stdlib only).
require 'json'
require 'digest'
require 'base64'
require 'fileutils'
require 'optparse'

module MiniGitScenarios
  OUTPUT_LIMIT = 131_072
  FILE_LIMIT = 1_048_576

  def self.mini_hash(bytes)
    h = 1_469_598_103_934_665_603
    bytes.each_byte { |b| h = ((h ^ b) * 1_099_511_628_211) & 0xffffffffffffffff }
    '%016x' % h
  end

  # Local Random, fixed byte generation and shuffle, independent of directory names.
  def self.workload(seed)
    rng = Random.new(seed)
    suffix = rng.rand(1_000_000).to_s.rjust(6, '0')
    names = ["empty-#{suffix}.txt", "space name-#{suffix}.txt", "utf8-#{suffix}.txt", "binary-#{suffix}.bin"]
    files = { names[0] => ''.b, names[1] => "first #{rng.rand(1_000_000)}\n".b,
              names[2] => "caf\u00e9 \u2603\n".b,
              names[3] => ([0, 255, 128, 10, 13] + Array.new(24) { rng.rand(256) }).pack('C*') }
    { files: files, order: names.shuffle(random: rng), names: names,
      changed: "second #{rng.rand(1_000_000)}\n".b, added: "added-#{suffix}.txt", extra: "unmentioned-#{suffix}.txt" }
  end

  def self.display(bytes)
    text = bytes.dup.force_encoding(Encoding::UTF_8)
    text.valid_encoding? ? text : { 'base64' => Base64.strict_encode64(bytes) }
  end

  class Executor
    def initialize(executable, workspace, timeout)
      @executable, @workspace, @timeout = executable, workspace, timeout
    end

    def call(args)
      out_r, out_w = IO.pipe
      err_r, err_w = IO.pipe
      start = Process.clock_gettime(Process::CLOCK_MONOTONIC)
      before = Time.now.to_i
      pid = Process.spawn(@executable, *args, chdir: @workspace, out: out_w, err: err_w, pgroup: true, in: File::NULL)
      out_w.close
      err_w.close
      streams = { out_r => ''.b, err_r => ''.b }
      timed_out = false
      output_limited = false
      status = nil
      loop do
        elapsed = Process.clock_gettime(Process::CLOCK_MONOTONIC) - start
        if elapsed >= @timeout || output_limited
          timed_out = elapsed >= @timeout
          break
        end
        ready = IO.select(streams.keys.reject(&:closed?), nil, nil, [0.02, @timeout - elapsed].min)
        (ready ? ready[0] : []).each do |io|
          begin
            chunk = io.read_nonblock(16_384)
            room = OUTPUT_LIMIT - streams[io].bytesize
            streams[io] << chunk.byteslice(0, room)
            output_limited ||= chunk.bytesize > room
          rescue IO::WaitReadable
          rescue EOFError
            io.close
          end
        end
        unless status
          waited = Process.waitpid2(pid, Process::WNOHANG)
          if waited
            status = waited[1]
            # Reap the leader promptly, not only after inherited pipes close.
            begin
              Process.kill('KILL', -pid)
            rescue Errno::ESRCH
            end
          end
        end
        break if status && streams.keys.all?(&:closed?)
      end
      # Also kill descendants of a leader that has already exited or closed its pipes.
      begin
        Process.kill('KILL', -pid)
      rescue Errno::ESRCH
      end
      status ||= Process.waitpid2(pid)[1]
      { 'argv' => [@executable, *args], 'exit_code' => status.exitstatus,
        'stdout' => MiniGitScenarios.display(streams[out_r]), 'stderr' => MiniGitScenarios.display(streams[err_r]),
        'timed_out' => timed_out, 'signal' => status.termsig, 'output_limited' => output_limited,
        '_before' => before, '_after' => Time.now.to_i }
    ensure
      [out_r, out_w, err_r, err_w].compact.each { |io| io.close unless io.closed? }
    end
  end

  # Normalize only timestamps and hashes whose complete commit bytes were validated.
  class Fingerprint
    def self.compute(payload, commits)
      ids = commits.to_h { |c| [c[:id], "<COMMIT_#{c[:ordinal]}>"] }
      normalize = nil
      normalize = lambda do |value|
        case value
        when Hash
          if value.keys == ['base64']
            { 'base64' => Base64.strict_encode64(normalize.call(Base64.strict_decode64(value['base64']))) }
          else
            value.keys.sort.to_h { |k| [k, normalize.call(value[k])] }
          end
        when Array then value.map { |v| normalize.call(v) }
        when String
          text = value.dup
          commits.each do |commit|
            if value == commit[:content]
              text = text.sub("timestamp: #{commit[:timestamp]}\n", "timestamp: <TIMESTAMP_#{commit[:ordinal]}>\n")
            end
            # A valid time in the wrong log/show record is NOT normalized.
            text = text.gsub("commit #{commit[:id]}\nDate: #{commit[:timestamp]}\n",
                             "commit #{commit[:id]}\nDate: <TIMESTAMP_#{commit[:ordinal]}>\n")
          end
          text.gsub(/(?<![0-9a-f])[0-9a-f]{16}(?![0-9a-f])/) { |id| ids.fetch(id, id) }
        else value
        end
      end
      Digest::SHA256.hexdigest(JSON.generate(normalize.call(payload)))
    end
  end

  class Runner
    attr_reader :checks, :commands, :observations, :validated_commits, :diagnostics

    def initialize(executable:, phase:, seed:, workspace:, command_timeout:, executor: nil)
      @executable, @phase, @seed, @workspace = executable, phase, seed, workspace
      @executor = executor || Executor.new(executable, workspace, command_timeout)
      @checks, @commands, @observations, @validated_commits, @diagnostics = [], [], [], [], []
      @data = MiniGitScenarios.workload(seed)
    end

    def check(name, expected, actual)
      @checks << { 'name' => name, 'passed' => expected == actual, 'expected' => expected, 'actual' => actual }
    end

    def command(name, args, exit_code: 0, stdout: nil)
      result = @executor.call(args)
      @commands << result.reject { |k, _| k.start_with?('_') }
      check("#{name}: exit", exit_code, result['exit_code'])
      check("#{name}: stderr", '', result['stderr'])
      check("#{name}: bounded completion", [false, false, nil],
            [result['timed_out'], result.fetch('output_limited', false), result['signal']])
      if stdout
        # Specs define printed lines, not presence/absence of the terminal newline.
        actual = result['stdout']
        actual = actual.sub(/\n\z/, '') if actual.is_a?(String)
        check("#{name}: stdout", stdout.sub(/\n\z/, ''), actual)
      end
      result
    end

    def read_file(relative)
      path = File.join(@workspace, relative)
      value = if !File.exist?(path)
                { 'missing' => true }
              elsif !File.file?(path) || File.symlink?(path)
                { 'not_regular_file' => true }
              elsif File.size(path) > FILE_LIMIT
                { 'too_large' => File.size(path) }
              else
                # Bound the read itself too: a background writer could grow a
                # file after stat(), even though concurrency is outside scope.
                content = File.binread(path, FILE_LIMIT + 1) || ''.b
                content.bytesize > FILE_LIMIT ? { 'too_large' => content.bytesize } :
                  { 'base64' => Base64.strict_encode64(content) }
              end
      @observations << { 'path' => relative, 'value' => value }
      value
    end

    def bytes(relative)
      value = read_file(relative)
      value.key?('base64') ? Base64.strict_decode64(value['base64']) : nil
    end

    def file_check(name, relative, expected)
      check(name, { 'base64' => Base64.strict_encode64(expected) }, read_file(relative))
    end

    def head_check(name, id)
      raw = bytes('.minigit/HEAD')
      check(name, id, raw&.sub(/\n\z/, ''))
    end

    def index_check(name, names, sorted: false)
      raw = bytes('.minigit/index')
      actual = raw && (raw.empty? ? [] : raw.sub(/\n\z/, '').split("\n", -1))
      check(name, sorted ? names.sort : names, sorted && actual ? actual.sort : actual)
    end

    def stage(name, content)
      File.binwrite(File.join(@workspace, name), content)
      command("add #{name}", ['add', name])
      file_check("blob #{name}", ".minigit/objects/#{MiniGitScenarios.mini_hash(content)}", content)
    end

    def commit(message, files, parent, ordinal)
      result = command("commit #{ordinal}", ['commit', '-m', message])
      raw_head = bytes('.minigit/HEAD')
      id = raw_head&.sub(/\n\z/, '')
      valid_id = id && /\A[0-9a-f]{16}\z/.match?(id)
      check("commit #{ordinal}: HEAD hash shape", true, !!valid_id)
      content = valid_id ? bytes(".minigit/commits/#{id}") : nil
      timestamp_text = content && content[/\ntimestamp: (-?[0-9]+)\n/, 1]
      timestamp = timestamp_text&.to_i
      check("commit #{ordinal}: integer epoch", true, !timestamp.nil?)
      if timestamp && result['_before'] && !(result['_before']..result['_after']).cover?(timestamp)
        @diagnostics << "commit #{ordinal}: epoch outside command wall-clock bounds"
      end
      expected = if timestamp
                   "parent: #{parent || 'NONE'}\ntimestamp: #{timestamp_text}\nmessage: #{message}\nfiles:\n" +
                     files.sort.map { |name, data| "#{name} #{MiniGitScenarios.mini_hash(data)}\n" }.join
                 end
      serialization_valid = !!(content && expected && [expected, expected.chomp("\n")].include?(content))
      check("commit #{ordinal}: exact staged-only serialization", true, serialization_valid)
      hash_valid = !!(content && valid_id && MiniGitScenarios.mini_hash(content) == id)
      check("commit #{ordinal}: content hash", true, hash_valid)
      check("commit #{ordinal}: stdout", "Committed #{id}", result['stdout'].is_a?(String) ? result['stdout'].sub(/\n\z/, '') : result['stdout'])
      index_check("commit #{ordinal}: cleared index", [])
      if serialization_valid && hash_valid
        @validated_commits << { id: id, timestamp: timestamp_text, ordinal: ordinal, content: content }
      end
      { id: valid_id ? id : '0000000000000000', timestamp: timestamp_text, message: message, files: files }
    end

    def log_check(commits, label)
      result = command(label, ['log'])
      records = commits.map { |c| "commit #{c[:id]}\nDate: #{c[:timestamp]}\nMessage: #{c[:message]}" }
      text = result['stdout']
      # Permit the two conventional inter-record spacings, independently per record.
      pattern = '\\A' + records.map { |r| Regexp.escape(r) }.join('\\n(?:\\n)?') + '\\n(?:\\n)?\\z'
      check("#{label}: ordered exact records", true, text.is_a?(String) && !!Regexp.new(pattern).match(text))
    end

    def show_check(c)
      expected = "commit #{c[:id]}\nDate: #{c[:timestamp]}\nMessage: #{c[:message]}\nFiles:\n" +
                 c[:files].sort.map { |name, data| "  #{name} #{MiniGitScenarios.mini_hash(data)}\n" }.join
      command('show', ['show', c[:id]], stdout: expected)
    end

    def run
      command('init', ['init'])
      %w[.minigit .minigit/objects .minigit/commits].each do |path|
        actual = File.directory?(File.join(@workspace, path))
        @observations << { 'path' => path, 'directory' => actual }
        check("init directory #{path}", true, actual)
      end
      head_check('initial HEAD', '')
      index_check('initial index', [])
      command('init again', ['init'], stdout: 'Repository already initialized')
      head_check('idempotent HEAD', '')
      index_check('idempotent index', [])
      command('empty log', ['log'], stdout: 'No commits')
      command('missing add', ['add', 'missing-file.txt'], exit_code: 1, stdout: 'File not found')
      index_check('missing add leaves index', [])
      command('empty commit before staging', ['commit', '-m', 'empty'], exit_code: 1, stdout: 'Nothing to commit')
      command('empty status', ['status'], stdout: "Staged files:\n(none)") if @phase == 'v2'
      @data[:order].each { |name| stage(name, @data[:files].fetch(name)) }
      command('duplicate add', ['add', @data[:order].first])
      index_check('staging deduplicated', @data[:order], sorted: true)
      command('init with staging', ['init'], stdout: 'Repository already initialized')
      index_check('init preserves staging', @data[:order], sorted: true)
      if @phase == 'v2'
        command('sorted status', ['status'], stdout: "Staged files:\n#{@data[:files].keys.sort.join("\n")}")
        name = @data[:order][1]
        command('rm staged', ['rm', name])
        index_check('rm only index', @data[:files].keys - [name], sorted: true)
        file_check('rm preserves working bytes', name, @data[:files].fetch(name))
        file_check('rm preserves blob', ".minigit/objects/#{MiniGitScenarios.mini_hash(@data[:files].fetch(name))}", @data[:files].fetch(name))
        command('rm invalid', ['rm', name], exit_code: 1, stdout: 'File not in index')
        command('restage removed', ['add', name])
      end
      c1 = commit('first snapshot', @data[:files], nil, 1)
      log_check([c1], 'first log')
      head_check('HEAD first', c1[:id])
      # Snapshot two intentionally omits binary and UTF-8 entries: no parent union.
      changed_name = @data[:names][1]
      unchanged_name = @data[:names][0]
      second_files = { changed_name => @data[:changed], unchanged_name => ''.b, @data[:added] => "new file\n".b }
      second_files.to_a.reverse_each { |name, data| stage(name, data) }
      c2 = commit('second snapshot', second_files, c1[:id], 2)
      log_check([c2, c1], 'parent chain log')
      command('empty commit after snapshot', ['commit', '-m', 'empty'], exit_code: 1, stdout: 'Nothing to commit')
      head_check('empty commit preserves HEAD', c2[:id])
      index_check('empty commit index', [])
      command('init populated', ['init'], stdout: 'Repository already initialized')
      head_check('populated init preserves HEAD', c2[:id])
      file_check('populated init preserves blob', ".minigit/objects/#{MiniGitScenarios.mini_hash(@data[:changed])}", @data[:changed])
      run_v2(c1, c2) if @phase == 'v2'
      result
    end

    def run_v2(c1, c2)
      [c1, c2].each { |c| show_check(c) }
      differences = (@data[:files].keys | c2[:files].keys).sort.filter_map do |name|
        if !@data[:files].key?(name) then "Added: #{name}"
        elsif !c2[:files].key?(name) then "Removed: #{name}"
        elsif @data[:files][name] != c2[:files][name] then "Modified: #{name}"
        end
      end
      command('diff forward', ['diff', c1[:id], c2[:id]], stdout: differences.join("\n"))
      reverse = differences.map { |line| line.sub(/\A(Added|Removed):/) { $1 == 'Added' ? 'Removed:' : 'Added:' } }
      command('diff reverse', ['diff', c2[:id], c1[:id]], stdout: reverse.join("\n"))
      command('diff self', ['diff', c1[:id], c1[:id]], stdout: '')
      # A syntactically valid hash absent from the observed commit directory.
      invalid_number = 0xffffffffffffffff
      loop do
        candidate = '%016x' % invalid_number
        break unless File.exist?(File.join(@workspace, '.minigit/commits', candidate)) || [c1[:id], c2[:id]].include?(candidate)
        invalid_number -= 1
      end
      invalid = '%016x' % invalid_number
      [['show', invalid], ['diff', invalid, c1[:id]], ['diff', c1[:id], invalid], ['checkout', invalid], ['reset', invalid]].each do |args|
        command("invalid #{args.join(' ')}", args, exit_code: 1, stdout: 'Invalid commit')
      end
      dirty = "dirty working bytes\x00\xff".b
      @data[:files].each_key { |name| File.binwrite(File.join(@workspace, name), dirty) }
      File.binwrite(File.join(@workspace, @data[:extra]), "keep me\n")
      command('stage before checkout', ['add', @data[:names][0]])
      command('checkout first', ['checkout', c1[:id]], stdout: "Checked out #{c1[:id]}")
      c1[:files].each { |name, data| file_check("checkout restores #{name}", name, data) }
      file_check('checkout preserves unmentioned snapshot file', @data[:added], c2[:files].fetch(@data[:added]))
      file_check('checkout preserves untracked file', @data[:extra], "keep me\n")
      head_check('checkout HEAD', c1[:id])
      index_check('checkout clears index', [])
      log_check([c1], 'checkout log')
      File.binwrite(File.join(@workspace, @data[:names][1]), dirty)
      command('stage before reset', ['add', @data[:names][1]])
      preserved = c1[:files].merge(@data[:names][1] => dirty,
                                   @data[:added] => c2[:files].fetch(@data[:added]),
                                   @data[:extra] => "keep me\n")
      command('reset second', ['reset', c2[:id]], stdout: "Reset to #{c2[:id]}")
      preserved.each { |name, data| file_check("reset preserves #{name}", name, data) }
      head_check('reset HEAD', c2[:id])
      index_check('reset clears index', [])
      command('reset empty status', ['status'], stdout: "Staged files:\n(none)")
      log_check([c2, c1], 'reset log')
    end

    def result
      public_commands = @commands.map { |c| c.merge('argv' => ['<EXECUTABLE>', *c['argv'].drop(1)]) }
      payload = { 'phase' => @phase, 'seed' => @seed, 'commands' => public_commands,
                  'observations' => @observations }
      { 'schema_version' => 1, 'phase' => @phase, 'seed' => @seed,
        'passed' => @checks.all? { |c| c['passed'] }, 'checks' => @checks, 'commands' => @commands,
        'fingerprint' => Fingerprint.compute(payload, @validated_commits), 'errors' => [],
        'diagnostics' => @diagnostics }
    end
  end

  def self.cli(argv)
    options = {}
    OptionParser.new do |p|
      p.on('--executable PATH') { |v| options[:executable] = v }
      p.on('--phase PHASE', %w[v1 v2]) { |v| options[:phase] = v }
      p.on('--seed INTEGER', Integer) { |v| options[:seed] = v }
      p.on('--workspace PATH') { |v| options[:workspace] = v }
      p.on('--command-timeout SECONDS', Float) { |v| options[:command_timeout] = v }
    end.parse!(argv)
    raise ArgumentError, 'all five options required; no positional arguments' unless argv.empty? && options.size == 5
    raise ArgumentError, 'timeout must be positive and finite' unless options[:command_timeout].finite? && options[:command_timeout] > 0
    options[:executable] = File.expand_path(options[:executable])
    options[:workspace] = File.expand_path(options[:workspace])
    raise ArgumentError, 'executable must be an executable file' unless File.file?(options[:executable]) && File.executable?(options[:executable])
    workspace = options[:workspace]
    raise ArgumentError, 'workspace must be absent or an empty, non-symlink directory' if File.symlink?(workspace) || (File.exist?(workspace) && (!File.directory?(workspace) || !Dir.empty?(workspace)))
    raise ArgumentError, 'executable must be outside workspace' if options[:executable].start_with?(workspace + '/')
    FileUtils.mkdir_p(workspace)
    puts JSON.generate(Runner.new(**options).run)
    0
  rescue StandardError => e
    puts JSON.generate('schema_version' => 1, 'phase' => options && options[:phase], 'seed' => options && options[:seed],
                       'passed' => false, 'checks' => [], 'commands' => [], 'fingerprint' => nil,
                       'errors' => ["#{e.class}: #{e.message}"])
    1
  end
end

exit MiniGitScenarios.cli(ARGV) if $PROGRAM_NAME == __FILE__
