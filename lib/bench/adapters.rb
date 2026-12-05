# frozen_string_literal: true
require 'json'

module Bench
  module Adapters
    PLACEHOLDER = 'benchmark-placeholder-not-a-provider-credential'
    SUBAGENT_ENTRY = '/opt/pi/node_modules/pi-subagents/bundle/index.js'

    def self.files(config, endpoint)
      model = config.fetch('model')
      effort = config.fetch('effort')
      case config.fetch('harness')
      when 'pi'
        overrides = %w[scout worker reviewer researcher delegate oracle advisor].to_h do |agent|
          [agent, {model: "openai/#{model}", thinking: effort, inheritProjectContext: false,
                   inheritGlobalContext: false, inheritSkills: false, defaultContext: 'fresh', extensions: []}]
        end
        {
          'pi/settings.json' => JSON.pretty_generate({defaultProvider: 'openai', defaultModel: model,
            defaultThinkingLevel: effort, defaultTools: ['+subagent'], retry: {enabled: false},
            subagents: {defaultModel: "openai/#{model}", defaultThinking: effort,
              defaultExtensions: [], defaultSubagentOnlyExtensions: [], agentOverrides: overrides,
              modelScope: {enforce: true, allow: ["openai/#{model}"]}}}),
          'pi/models.json' => JSON.pretty_generate({providers: {openai: {
            baseUrl: "#{endpoint}/openai", api: 'openai-responses', apiKey: PLACEHOLDER,
            # Pi's automatic ChatGPT compatibility detection requires the literal
            # official URL. Reproduce its verified OAuth omissions behind a proxy.
            modelOverrides: {model => {compat: {supportsMidConvoEffort: false,
              supportsMaxOutputTokens: false, supportsLongCacheRetention: false,
              supportsExplicitPromptCacheMode: false}}}}}}),
          'pi/extensions/subagent/config.json' => JSON.pretty_generate({artifactDir: 'session',
            intercomBridge: {resultDelivery: false}, asyncByDefault: true, globalConcurrencyLimit: 4})
        }
      when 'codex'
        {'codex/config.toml' => "model_provider = \"benchmark\"\n" \
          "model = #{model.to_json}\nmodel_reasoning_effort = #{effort.to_json}\n" \
          "[model_providers.benchmark]\nname = \"Subscription auth proxy\"\n" \
          "base_url = #{"#{endpoint}/openai".to_json}\nwire_api = \"responses\"\n" \
          "requires_openai_auth = false\nrequest_max_retries = 0\nstream_max_retries = 0\n"}
      when 'claude'
        {'claude/settings.json' => '{}'}
      end
    end

    def self.command(config, root, endpoint, prompt)
      common = ['env', "HOME=#{root}/home", "TMPDIR=#{root}/tmp"]
      case config.fetch('harness')
      when 'pi'
        common + ["PI_CODING_AGENT_DIR=#{root}/pi", 'PI_OFFLINE=1', 'pi',
          '--offline', '--no-extensions', '--extension', SUBAGENT_ENTRY,
          '--no-skills', '--no-prompt-templates', '--no-context-files', '--no-mcp', '--no-approve',
          '--provider', 'openai', '--model', config.fetch('model'), '--thinking', config.fetch('effort'),
          '--session-dir', "#{root}/pi/sessions", '--mode', 'json', '--print', '--', prompt]
      when 'codex'
        common + ["CODEX_HOME=#{root}/codex", 'codex', 'exec', '--json', '--color', 'never',
          '--skip-git-repo-check', '--ignore-rules', '--dangerously-bypass-approvals-and-sandbox',
          '--model', config.fetch('model'), '-c', "model_reasoning_effort=#{config.fetch('effort').to_json}",
          '--', prompt]
      when 'claude'
        common + ["CLAUDE_CONFIG_DIR=#{root}/claude", "ANTHROPIC_BASE_URL=#{endpoint}/anthropic",
          "ANTHROPIC_AUTH_TOKEN=#{PLACEHOLDER}", 'CLAUDE_CODE_SAFE_MODE=1',
          'CLAUDE_CODE_DISABLE_NONESSENTIAL_TRAFFIC=1', 'DISABLE_AUTOUPDATER=1',
          'claude', '--safe-mode', '--setting-sources', '', '--strict-mcp-config', '--mcp-config', '{"mcpServers":{}}',
          '--model', config.fetch('model'), '--effort', config.fetch('effort'),
          '--dangerously-skip-permissions', '--output-format', 'json', '--print', '--', prompt]
      end
    end

    def self.events(path)
      raw = File.read(path)
      begin
        data = JSON.parse(raw)
        return data.is_a?(Array) ? data : [data]
      rescue JSON::ParserError
        raw.split("\n").filter_map do |line|
          JSON.parse(line) rescue nil
        end
      end
    end

    def self.usage(config, path)
      events = events(path)
      if config.fetch('harness') == 'claude'
        result = events.reverse.find { |e| e['type'] == 'result' }
        return [nil, false, false] unless result
        u = result['usage'] || {}
        usage = {'input_tokens' => u['input_tokens'], 'output_tokens' => u['output_tokens'],
          'cache_read_tokens' => u['cache_read_input_tokens'] || 0,
          'cache_creation_tokens' => u['cache_creation_input_tokens'] || 0,
          'cost_usd' => result['total_cost_usd']}
        usage['total_tokens'] = usage.values_at('input_tokens', 'output_tokens', 'cache_read_tokens', 'cache_creation_tokens').compact.sum
        [usage, !u.empty?, !result['is_error']]
      elsif config.fetch('harness') == 'codex'
        turns = events.select { |e| e['type'] == 'turn.completed' && e['usage'].is_a?(Hash) }
        return [nil, false, false] if turns.empty?
        input = turns.sum { |t| t['usage']['input_tokens'] || 0 }
        cached = turns.sum { |t| t['usage']['cached_input_tokens'] || 0 }
        output = turns.sum { |t| t['usage']['output_tokens'] || 0 }
        [{'input_tokens' => input - cached, 'cache_read_tokens' => cached, 'output_tokens' => output,
          'cache_creation_tokens' => 0, 'total_tokens' => input + output, 'cost_usd' => nil}, true,
          events.none? { |e| %w[error turn.failed].include?(e['type']) }]
      else
        # Pi uses persisted root + child sessions, collected inside the container.
        [nil, false, events.any? { |e| e['type'] == 'agent_settled' && !e['aborted'] } &&
          events.none? { |e| e.dig('message', 'stopReason') == 'error' }]
      end
    end
  end
end
