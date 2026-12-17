# frozen_string_literal: true

# Run from either checkout with bundle exec ruby /path/to/benchmark/response_models.rb
require "openai"

require_relative "fixtures"

puts(RUBY_DESCRIPTION)
[1, 100].each do |size|
  request = BenchmarkFixtures.responses(size)
  3.times do
    result = request.call
    raise "unexpected output" unless result.output.size == size && result.output.last.content.first.text == "sample"
  end

  iterations = size == 1 ? 200 : 20
  samples = Array.new(7) do
    GC.start
    before = GC.stat(:total_allocated_objects)
    start = Process.clock_gettime(Process::CLOCK_PROCESS_CPUTIME_ID)
    iterations.times { request.call }
    seconds = Process.clock_gettime(Process::CLOCK_PROCESS_CPUTIME_ID) - start
    objects = GC.stat(:total_allocated_objects) - before
    [seconds * 1000 / iterations, Float(objects) / iterations]
  end

  puts(
    format(
      "message count %d, median per request: %.3f ms CPU, %.0f objects",
      size,
      *samples.transpose.map { _1.sort[3] }
    )
  )
end
