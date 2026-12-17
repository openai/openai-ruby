# frozen_string_literal: true

# Count SDK allocation sites in a separate short-lived VM. Tracing distorts timing.
require "objspace"

case ARGV
when ["require"]
  operation = -> { require "openai" }
when ["responses"]
  require "openai"

  require_relative "fixtures"

  operation = BenchmarkFixtures.responses(100)
  operation.call
else
  abort("usage: bundle exec ruby benchmark/profile.rb require|responses")
end

GC.start
GC.disable
generation = GC.count
ObjectSpace.trace_object_allocations { operation.call }
sites = Hash.new(0)
ObjectSpace.each_object do |object|
  next unless ObjectSpace.allocation_generation(object) == generation
  file = ObjectSpace.allocation_sourcefile(object)
  next unless file&.include?("/lib/openai/")
  sites[[file.split("/lib/").last, ObjectSpace.allocation_sourceline(object)]] += 1
end

sites.sort_by { |_, count| -count }.first(25).each do |(file, line), count|
  puts(format("%8d  %s:%d", count, file, line))
end
