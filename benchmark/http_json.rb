# frozen_string_literal: true

# Run from each checkout with bundle exec ruby /path/to/benchmark/http_json.rb
# KIB=65536 SAMPLES=1 ITERATIONS=1 measures one large response in a fresh VM.
# RAW=1 also retains the response bytes. Only the client's CPU and RSS are measured.
require "openai"
require "socket"

require_relative "http_request"

bytes = Integer(ENV.fetch("KIB", "256"), 10) * 1024
iterations = Integer(ENV.fetch("ITERATIONS", "20"), 10)
samples = Integer(ENV.fetch("SAMPLES", "9"), 10)
raw = ENV["RAW"] == "1"
raise "KIB, SAMPLES and ITERATIONS must be positive" unless [bytes, samples, iterations].all?(&:positive?)
prefix = "{\"id\":\"resp_synthetic\",\"object\":\"response\",\"output\":[],\"future\":\"".b
suffix = "end\"}".b
length = prefix.bytesize + bytes + suffix.bytesize
server = TCPServer.new("127.0.0.1", 0)
client = OpenAI::Client.new(
  api_key: "synthetic",
  base_url: "http://127.0.0.1:#{server.addr[1]}/v1",
  max_retries: 0,
  timeout: 30
)

pid = fork do
  chunk = "x".b * (16 * 1024)
  whole, remainder = bytes.divmod(chunk.bytesize)
  loop do
    socket = server.accept
    begin
      socket.timeout = 5
      next unless BenchmarkHTTPRequest.consume(socket)
      socket.timeout = nil
      socket.write(
        "HTTP/1.1 200 OK\r\nContent-Type: application/json\r\nContent-Length: #{length}\r\nConnection: close\r\n\r\n"
      )
      socket.write(prefix)
      whole.times { socket.write(chunk) }
      socket.write(chunk.byteslice(0, remainder)) unless remainder.zero?
      socket.write(suffix)
    rescue IO::TimeoutError, Errno::ECONNRESET, Errno::EPIPE
      # An idle or disconnected local peer must not stop the benchmark server.
      next
    ensure
      socket.close
    end
  end
end

server.close

begin
  request = lambda do
    response = client.responses.create(model: "gpt-4.1", input: "test", request_options: {include_raw_body: raw})
    text = response[:future]
    raise "unexpected text" unless text.bytesize == bytes + 3 && text.end_with?("end")
    body = response.last_response.body
    raise "unexpected raw body" unless raw ? body.frozen? && body.bytesize == length : body.nil?
  end

  request.call if samples > 1
  results = Array.new(samples) do
    GC.start
    before = GC.stat(:total_allocated_objects)
    start = Process.clock_gettime(Process::CLOCK_PROCESS_CPUTIME_ID)
    iterations.times { request.call }
    elapsed = Process.clock_gettime(Process::CLOCK_PROCESS_CPUTIME_ID) - start
    [(elapsed * 1000) / iterations, (GC.stat(:total_allocated_objects) - before).fdiv(iterations)]
  end

  if File.readable?("/proc/self/status")
    high_water = File.read("/proc/self/status")[/^VmHWM:\s+(\d+)/, 1]
    peak = Integer(high_water, 10) if high_water
  end

  cpu, objects = results.transpose.map do |values|
    sorted = values.sort
    (sorted[(samples - 1) / 2] + sorted[samples / 2]) / 2.0
  end

  puts(
    JSON.generate(
      ruby: RUBY_VERSION,
      bytes: bytes,
      raw: raw,
      cpu_ms: cpu,
      objects: objects,
      peak_kib: peak,
      samples: results
    )
  )
ensure
  Process.kill("TERM", pid)
  Process.wait(pid)
end
