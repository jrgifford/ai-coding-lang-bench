# frozen_string_literal: true
require_relative 'runtime'
result = EvaluationRuntime.capture(['tar', '-xf', '/tmp/frozen.tar', '-C', '/run/bench', '--no-same-owner', '--same-permissions'], directory: '/tmp', timeout: 120)
puts JSON.generate({status: EvaluationRuntime.success?(result) ? 'ready' : 'failed', command: result})
