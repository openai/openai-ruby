# frozen_string_literal: true

# Run in a new Ruby VM for every sample. Keep requires out of the startup measurement.
def rss_kib
  return unless File.readable?("/proc/self/status")
  value = File.read("/proc/self/status")[/^VmRSS:\s+(\d+)/, 1]
  Integer(value, 10) if value
end

def cpu_ms = Process.clock_gettime(Process::CLOCK_PROCESS_CPUTIME_ID, :float_millisecond)

def measure(metrics, name, iterations, &operation)
  GC.start
  before = GC.stat(:total_allocated_objects)
  start = cpu_ms
  iterations.times(&operation)
  elapsed = cpu_ms - start
  objects = GC.stat(:total_allocated_objects) - before
  metrics["#{name}.cpu_ms"] = elapsed / iterations
  metrics["#{name}.objects"] = objects.fdiv(iterations)
end

def startup
  raise "openai already loaded" if defined?(OpenAI::Client)
  GC.start
  slots = GC.stat(:heap_live_slots)
  before = GC.stat(:total_allocated_objects)
  cpu = cpu_ms
  start = Process.clock_gettime(Process::CLOCK_MONOTONIC, :float_millisecond)
  require "openai"

  elapsed = Process.clock_gettime(Process::CLOCK_MONOTONIC, :float_millisecond) - start
  cost = cpu_ms - cpu
  objects = GC.stat(:total_allocated_objects) - before
  GC.start
  {
    "require.wall_ms" => elapsed,
    "require.cpu_ms" => cost,
    "require.objects" => objects,
    "require.live_slots_added" => GC.stat(:heap_live_slots) - slots,
    "require.rss_kib" => rss_kib
  }.compact
end

def workloads(metrics)
  require_relative "fixtures"

  [1, 100].each do |size|
    request = BenchmarkFixtures.responses(size)
    result = request.call
    raise "unexpected output" unless result.output_text == "sample" * size
    measure(metrics, "responses_#{size}", size == 1 ? 200 : 20) { request.call }
    next unless size == 100

    part = result.output.last.content.first
    measure(metrics, "text_reader", 10_000) { part.text }
    measure(metrics, "output_text_100", 100) { result.output_text }
  end

  params = {model: "gpt-4.1", input: "synthetic"}
  dump = -> { OpenAI::Responses::ResponseCreateParams.dump_request(params) }
  raise "unexpected request" unless dump.call.first == params
  measure(metrics, "dump_request", 1000) { dump.call }

  embeddings = BenchmarkFixtures.embeddings
  measure(metrics, "embeddings", 10) { embeddings.call }

  # Keep the source alive and exclude decoding, validation and mutation from the getter cost.
  response = BenchmarkFixtures.responses(1, text: "x" * (16 * 1024 * 1024)).call
  GC.start
  before = rss_kib
  start = cpu_ms
  text = response.output_text
  metrics["output_text_16mib.cpu_ms"] = cpu_ms - start
  metrics["output_text_16mib.rss_delta_kib"] = rss_kib - before if before
  raise "unexpected text" unless text.bytesize == 16 * 1024 * 1024 && text == response.output.first.content.first.text
  text.setbyte(0, 0)
  raise "aliased text" unless response.output.first.content.first.text.start_with?("x")
end

metrics = startup
workloads(metrics)
puts(JSON.generate(metrics))
