# frozen_string_literal: true
# Runs INSIDE the container. Never walk generated symlinks on the host.
require 'json'
require 'find'
require 'digest'

root, work, extensions, model, effort = ARGV
files = []
Find.find(work) do |path|
  if File.symlink?(path) || (File.directory?(path) && %w[node_modules target .git .pi testrepo].include?(File.basename(path)))
    Find.prune
  elsif File.file?(path) && (extensions.split(',').include?(File.extname(path).delete_prefix('.')) || path == File.join(work, 'minigit'))
    files << path
  end
end
loc = files.sum do |path|
  content = File.read(path, encoding: 'UTF-8')
  content.valid_encoding? && !content.include?("\0") ? content.lines.count { |line| !line.strip.empty? } : 0
rescue StandardError
  0
end

usage = {'input_tokens' => 0, 'output_tokens' => 0, 'cache_read_tokens' => 0,
         'cache_creation_tokens' => 0, 'total_tokens' => 0, 'cost_usd' => nil}
seen = {}
sessions = []
errors = []
models = []
efforts = []
costs = []
Find.find(root) do |path|
  if File.symlink?(path)
    Find.prune
  elsif File.file?(path) && File.extname(path) == '.jsonl'
    File.open(path) do |file|
      header = JSON.parse(file.gets || '{}') rescue {}
      next unless header['type'] == 'session'
      sessions << header['id']
      file.each_line do |line|
        entry = JSON.parse(line) rescue next
        message = entry['message']
        assistant = entry['type'] == 'message' && message.is_a?(Hash) && message['role'] == 'assistant'
        auxiliary = %w[usage compaction branch_summary].include?(entry['type'])
        next unless assistant || auxiliary
        record = assistant ? message : entry
        u = record['usage']
        unless u.is_a?(Hash)
          errors << 'missing_summary_usage' if auxiliary && !entry['fromHook']
          next
        end
        # Forked sessions can contain copied history. Count each original record once.
        key = Digest::SHA256.hexdigest(JSON.generate(record))
        next if seen[key]
        seen[key] = true
        models << record['model']
        efforts << (record['thinkingLevel'] || record['providerThinkingLevel']) if assistant
        errors << 'assistant_error' if %w[error aborted].include?(record['stopReason'])
        {'input_tokens' => 'input', 'output_tokens' => 'output', 'cache_read_tokens' => 'cacheRead',
         'cache_creation_tokens' => 'cacheWrite'}.each { |to, from| usage[to] += u[from] || 0 }
        costs << u.dig('cost', 'total')
      end
    end
  elsif File.file?(path) && File.basename(path).end_with?('_meta.json')
    metadata = JSON.parse(File.read(path)) rescue {}
    errors << 'child_exit_failure' if metadata['exitCode'] && metadata['exitCode'] != 0
    child_model, child_effort = metadata['model']&.split('/')&.last&.split(':')
    errors << 'unexpected_child_model' if child_model && child_model != model
    efforts << child_effort if child_effort
  elsif File.file?(path) && File.basename(path) == 'status.json'
    status = JSON.parse(File.read(path)) rescue {}
    state = status['state'] || status['status']
    errors << "child_state:#{state}" if %w[running queued pending paused failed rejected stopped].include?(state)
  end
end
errors << 'unexpected_model' if models.compact.any? { |m| m != model }
errors << 'unexpected_effort' if effort && efforts.compact.any? { |value| value != effort }
usage['total_tokens'] = usage.values_at('input_tokens', 'output_tokens', 'cache_read_tokens', 'cache_creation_tokens').sum
usage['cost_usd'] = costs.sum if !costs.empty? && costs.none?(&:nil?)
puts JSON.generate({loc: loc, pi_usage: usage, sessions: sessions.compact.uniq.size,
  actual_models: models.compact.uniq, actual_efforts: efforts.compact.uniq,
  usage_complete: !seen.empty? && errors.empty?, errors: errors.uniq})
