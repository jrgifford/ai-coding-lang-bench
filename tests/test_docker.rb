# frozen_string_literal: true
require 'minitest/autorun'
require 'tmpdir'
require 'securerandom'
require_relative '../lib/bench/runner'

# Opt-in: requires the built Docker image. BENCH_LIVE=1 additionally uses subscriptions.
class DockerTest < Minitest::Test
  def setup
    skip 'Set BENCH_DOCKER=1 to exercise Docker isolation' unless ENV['BENCH_DOCKER'] == '1'
    @base = File.expand_path('..', __dir__)
    @commands = Bench::Commands.new
    @config = Bench.load_config(File.join(@base, 'benchmark-config.json'))
    @config['phase_timeout'] = 180
    @name = "minigit-bench-test-#{SecureRandom.hex(5)}"
    @container = Bench::TrialContainer.new(@commands, @config, @name, "#{@name}-data")
    @container.start
  end

  def teardown
    @proxy&.stop
    @container&.cleanup(remove_volume: true)
  end

  def test_container_is_nonroot_and_has_no_bind_mounts_or_credentials
    details = JSON.parse(@commands.check(['docker', 'inspect', @name])).first
    assert_equal 'bench', details.dig('Config', 'User')
    assert details.dig('HostConfig', 'ReadonlyRootfs')
    assert_equal ['ALL'], details.dig('HostConfig', 'CapDrop')
    assert details['Mounts'].all? { |m| m['Type'] != 'bind' }
    network = JSON.parse(@commands.check(['docker', 'network', 'inspect', @container.network])).first
    assert network['Internal']
    assert_equal "1000\n", @container.exec(['id', '-u'])
    @container.exec(['sh', '-c', 'test ! -f /home/bench/.pi/agent/auth.json && test ! -f /home/bench/.codex/auth.json && test ! -f /home/bench/.claude/.credentials.json && test ! -S /var/run/docker.sock'])
    @container.exec(['sh', '-c', 'if touch /opt/benchmark/forbidden 2>/dev/null; then exit 1; fi'])
    # An internal network must not have direct external HTTP egress.
    @container.exec(['sh', '-c', 'if curl --max-time 2 -s http://1.1.1.1 >/dev/null; then exit 1; fi'])
  end

  def test_live_harnesses_and_pi_delegation_through_secretless_proxy
    skip 'Set BENCH_LIVE=1 to make three small subscription-backed inference calls' unless ENV['BENCH_LIVE'] == '1'
    directory = Dir.mktmpdir('minigit-bench-live-')
    puts "Live smoke logs: #{directory}"
    %w[pi-sol codex-sol claude-sonnet].each do |id|
      config = @config['configurations'].find { |c| c['id'] == id }
      logs = File.join(directory, id)
      FileUtils.mkdir_p(logs)
      @proxy = Bench::AuthProxy.new(@base, @commands)
      @proxy.start(config['harness'], config['model'], @container.network, logs, image: @config.fetch('image'))
      relay = JSON.parse(@commands.check(['docker', 'inspect', "#{@container.network}-relay"])).first
      mounts = relay.fetch('Mounts')
      assert_equal 1, mounts.size
      assert_equal '/broker', mounts.first['Destination']
      refute mounts.first['RW']
      assert_equal ['auth.sock'], Dir.children(mounts.first.fetch('Source'))
      root = @container.prepare('v1')
      Bench::Adapters.files(config, @proxy.endpoint).each { |path, content| @container.write("#{root}/#{path}", content) }
      prompt = id == 'pi-sol' ? 'Use exactly one worker subagent tasked to reply with just OK. Wait for its completion, then reply OK. Do not edit files or run shell commands.' : 'Reply with just OK. Do not use any tools.'
      out, err = %w[stdout.jsonl stderr.log].map { |name| File.join(logs, name) }
      result = @container.generate(config, root, @proxy.endpoint, prompt, out, err)
      assert result[:success], "#{id} process failed; inspect #{logs}"
      events = Bench::Adapters.events(out)
      text = case config['harness']
      when 'pi'
        events.select { |e| e['type'] == 'message_end' && e.dig('message', 'role') == 'assistant' }
          .flat_map { |e| e['message']['content'] || [] }.filter_map { |c| c['text'] }.join("\n")
      when 'codex'
        events.select { |e| e['type'] == 'item.completed' && e.dig('item', 'type') == 'agent_message' }.map { |e| e.dig('item', 'text') }.join("\n")
      when 'claude'
        events.find { |e| e['type'] == 'result' }&.fetch('result', '')
      end
      assert_match(/\bOK\b/, text.to_s, "#{id} returned no assistant OK; inspect #{logs}")
      if id == 'pi-sol'
        metrics = @container.metrics(root, 'python', config['model'])
        assert_operator metrics['sessions'], :>=, 2, "Pi child session was not retained: #{logs}"
        assert metrics['usage_complete'], metrics['errors'].inspect
      else
        usage, complete, success = Bench::Adapters.usage(config, out)
        assert complete, "#{id} usage missing"
        assert success, "#{id} protocol failure"
        assert_operator usage['total_tokens'], :>, 0
      end
      @container.archive(File.join(logs, 'artifacts.tar'))
      @proxy.stop
    end
  end
end
