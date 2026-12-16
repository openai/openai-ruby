# frozen_string_literal: true

# Run in a fresh process from each checkout with bundle exec ruby /path/to/benchmark/json_response.rb
# RAW=1 retains the exact body. BUFFERED=1 simulates a transport that already owns all chunks.
# On Linux VmHWM includes the interpreter and SDK.
require "openai"

mib = Integer(ENV.fetch("MIB", "64"), 10)
raw = ENV["RAW"] == "1"
buffered = ENV["BUFFERED"] == "1"
bytes = (mib * 1024 * 1024) + 1
chunk_bytes = 16 * 1024
item = {
  id: "msg_test",
  type: "message",
  role: "assistant",
  status: "completed",
  content: [{type: "output_text", text: "PLACEHOLDER", annotations: []}]
}
json = JSON.generate(
  id: "resp_test",
  object: "response",
  status: "completed",
  model: "gpt-4.1",
  created_at: 1,
  output: [item]
)
head, tail = json.b.split("PLACEHOLDER")
stream = Enumerator.new do |chunks|
  chunks << head
  (bytes / chunk_bytes).times { chunks << ("x".b * chunk_bytes) }
  chunks << ("x".b * (bytes % chunk_bytes))
  chunks << tail
end

body = buffered ? stream.to_a : stream
transport = Object.new
transport.define_singleton_method(:execute) do |_request|
  OpenAI::HTTPClient::Response.new(status: 200, headers: {"content-type" => "application/json"}, body: body)
end

client = OpenAI::Client.new(api_key: "synthetic", base_url: "https://example.invalid/v1", http_client: transport)
GC.start
start = Process.clock_gettime(Process::CLOCK_PROCESS_CPUTIME_ID)
result = client.responses.create(model: "gpt-4.1", input: "synthetic", request_options: {include_raw_body: raw})
seconds = Process.clock_gettime(Process::CLOCK_PROCESS_CPUTIME_ID) - start
peak = File.foreach("/proc/self/status").grep(/^VmHWM:/).first if File.readable?("/proc/self/status")

raise "unexpected output length" unless result.output.first.content.first.text.bytesize == bytes
raw_body = result.last_response.body
if raw
  raise "unexpected raw response" unless raw_body.frozen? && raw_body.bytesize == head.bytesize + bytes + tail.bytesize
else
  raise "unexpected raw response" unless raw_body.nil?
end

puts(RUBY_DESCRIPTION)
puts(format("%d text bytes, raw=%s, buffered=%s, %.2f ms CPU", bytes, raw, buffered, seconds * 1000))
puts(peak) if peak
