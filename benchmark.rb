#!/usr/bin/env ruby
# frozen_string_literal: true
require_relative 'lib/bench/runner'
exit Bench::Runner.new(File.expand_path(__dir__)).cli(ARGV) if $PROGRAM_NAME == __FILE__
