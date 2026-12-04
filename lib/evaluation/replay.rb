# frozen_string_literal: true
require 'fileutils'
# Each replay starts from identical frozen bytes. A private writable copy avoids
# rejecting legitimate launchers which produce compiler/cache files beside code.
# No changed execution copy is reused, and the immutable template is never edited.
FileUtils.cp_r('/frozen/.', '/run/bench', preserve: true)
FileUtils.mkdir_p('/scratch/home')
ENV['HOME'] = '/scratch/home'
exec('ruby', *ARGV)
