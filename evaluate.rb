#!/usr/bin/env ruby
# frozen_string_literal: true
require_relative 'lib/evaluation/runner'
exit Evaluation::Runner.new(File.expand_path(__dir__)).cli(ARGV) if $PROGRAM_NAME == __FILE__
