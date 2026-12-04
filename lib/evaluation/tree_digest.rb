# frozen_string_literal: true
require 'json'
require 'digest'
require 'base64'

module EvaluationTree
  def self.digest(root)
    entries = [root] + Dir.glob("#{root}/**/*", File::FNM_DOTMATCH).reject { |p| %w[. ..].include?(File.basename(p)) }
    manifest = entries.sort.map do |path|
      relative = path == root ? '' : path.delete_prefix("#{root}/")
      stat = File.lstat(path)
      body = if stat.symlink?
        ['symlink', Base64.strict_encode64(File.readlink(path).b)]
      elsif stat.file?
        ['file', Digest::SHA256.file(path).hexdigest]
      elsif stat.directory?
        ['directory']
      else
        ['special', stat.ftype]
      end
      [Base64.strict_encode64(relative.b), stat.mode & 0o7777, *body]
    end
    {'tree_sha256' => Digest::SHA256.hexdigest(JSON.generate(manifest)), 'entry_count' => manifest.size}
  end
end
puts JSON.generate(EvaluationTree.digest(ARGV.fetch(0))) if $PROGRAM_NAME == __FILE__
