# frozen_string_literal: true
require 'json'

module Bench
  LANGUAGES = {
    'rust' => {exts: %w[rs], version: 'rustc --version'},
    'go' => {exts: %w[go], version: 'go version'},
    'c' => {exts: %w[c h], version: 'gcc --version'},
    'typescript' => {exts: %w[ts], version: 'tsx --version'},
    'javascript' => {exts: %w[js], version: 'node --version'},
    'java' => {exts: %w[java], version: 'java --version'},
    'perl' => {exts: %w[pl pm], version: 'perl -e "print $^V"'},
    'python' => {exts: %w[py], version: 'python3 --version'},
    'python/mypy' => {exts: %w[py], version: 'mypy --version',
      extra: 'Write fully type-annotated Python code. All functions must have complete type hints. After passing the tests, also verify type correctness by running: mypy --strict *.py'},
    'ruby' => {exts: %w[rb], version: 'ruby --version'},
    'ruby/steep' => {exts: %w[rb rbs], version: 'steep --version',
      extra: 'Write Ruby code with RBS type signatures. Create .rbs files for all Ruby source files. After passing the tests, also verify type correctness by running: steep check'},
    'lua' => {exts: %w[lua], version: 'lua -v'},
    'scheme' => {exts: %w[scm], version: 'guile --version'},
    'ocaml' => {exts: %w[ml mli], version: 'ocaml --version'},
    'haskell' => {exts: %w[hs], version: 'ghc --version'}
  }.freeze
  EXPECTED_TESTS = {'v1' => 11, 'v2' => 30}.freeze

  def self.load_config(path)
    config = JSON.parse(File.read(path))
    raise ArgumentError, 'Expected schema_version 2' unless config['schema_version'] == 2
    rows = config.fetch('configurations')
    raise ArgumentError, 'Empty configurations' if rows.empty?
    ids = rows.map { |r| r.fetch('id') }
    raise ArgumentError, 'Duplicate configuration IDs' unless ids.uniq == ids
    rows.each do |r|
      raise ArgumentError, 'Unsafe configuration ID' unless /\A[a-z0-9][a-z0-9-]*\z/.match?(r.fetch('id'))
      raise ArgumentError, 'Unknown harness' unless %w[pi codex claude].include?(r.fetch('harness'))
      raise ArgumentError, 'Missing model or effort' unless %w[model effort].all? { |k| r[k].is_a?(String) && !r[k].empty? }
    end
    %w[phase_timeout test_timeout].each do |key|
      raise ArgumentError, "#{key} must be positive" unless config.fetch(key).is_a?(Integer) && config[key].positive?
    end
    config
  end

  def self.prompt(phase, language)
    text = if phase == 'v1'
      "Implement minigit as described in SPEC-v1.txt using #{language}. " \
      "The executable must be named 'minigit' and be runnable as ./minigit. " \
      'For compiled languages, include a Makefile or build script. ' \
      'For interpreted languages, ensure the minigit file has a proper shebang line and is executable. ' \
      'Verify your implementation passes all tests by running: bash test-v1.sh'
    else
      'Read SPEC-v2.txt and extend the existing minigit implementation to implement ALL commands and requirements in that specification. ' \
      'Verify your implementation passes all tests by running: bash test-v2.sh'
    end
    [text, LANGUAGES.fetch(language)[:extra]].compact.join(' ')
  end
end
