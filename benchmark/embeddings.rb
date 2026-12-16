# frozen_string_literal: true

# Run from either checkout with bundle exec ruby /path/to/benchmark/embeddings.rb
require "openai"

model = "text-embedding-3-small"
inputs = Array.new(16, "synthetic")
vector = Array.new(1536) { |i| ((i % 101) - 50) / 100.0 }
data = inputs.each_index.map { |index| {object: "embedding", index: index, embedding: vector} }
body = JSON
  .generate(
    object: "list",
    data: data,
    model: model,
    usage: {prompt_tokens: inputs.size, total_tokens: inputs.size}
  )
  .b
  .freeze
transport = Object.new
transport.define_singleton_method(:execute) do |_request|
  OpenAI::HTTPClient::Response.new(status: 200, headers: {"content-type" => "application/json"}, body: body)
end

client = OpenAI::Client.new(api_key: "synthetic", base_url: "https://example.invalid/v1", http_client: transport)
request = -> { client.embeddings.create(model: model, input: inputs) }

3.times do
  result = request.call
  raise "unexpected embedding" unless result.data.size == inputs.size && result.data.all? { _1.embedding == vector }
end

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
