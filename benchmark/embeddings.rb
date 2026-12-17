# frozen_string_literal: true

# Run from either checkout with bundle exec ruby /path/to/benchmark/embeddings.rb
require "openai"

require_relative "fixtures"

request = BenchmarkFixtures.embeddings
iterations = 10
samples = Array.new(7) do
  GC.start
  before = GC.stat(:total_allocated_objects)
  start = Process.clock_gettime(Process::CLOCK_PROCESS_CPUTIME_ID)
  iterations.times { request.call }
  seconds = Process.clock_gettime(Process::CLOCK_PROCESS_CPUTIME_ID) - start
  objects = GC.stat(:total_allocated_objects) - before
  [seconds * 1000 / iterations, Float(objects) / iterations]
end

puts(RUBY_DESCRIPTION)
puts(format("16 x 1536, median per request: %.2f ms CPU, %.0f objects", *samples.transpose.map { _1.sort[3] }))
