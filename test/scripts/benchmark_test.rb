# frozen_string_literal: true

require "minitest/autorun"
require "open3"
require "rbconfig"
require "stringio"
require "tempfile"

require_relative "../../benchmark/compare"
require_relative "../../benchmark/http_request"
require_relative "../../benchmark/run"

class BenchmarkTest < Minitest::Test
  def test_comparison_uses_medians_and_the_first_revision_as_base
    first = report("a", [2, 100, 1], 0)
    second = report("b", [4, 2], 10)
    third = report("c", [1], 20)
    third.fetch("samples").first.delete("rss")

    table = BenchmarkComparison.table([first, second, third])
    assert_includes(table, "| time | 2 | 3 (+50.0%) | 1 (-50.0%) |")
    assert_includes(table, "| size | 0 | 10 | 20 |")
    assert_includes(table, "| rss | 42 | 42 (+0.0%) | n/a |")
  end

  def test_comparison_rejects_unsafe_labels_without_echoing_them
    ["\e[2J", "\u009b2J", "line\nbreak", "extra|column"].each do |label|
      commit = report(label, [1], 10)
      package = report("b", [1], 10)
      package.fetch("package")[label] = 10
      sample = report("c", [1], 10)
      sample.fetch("samples").first[label] = 1
      [commit, package, sample].each do |bad|
        error = assert_raises(ArgumentError) { BenchmarkComparison.table([report("a", [1], 10), bad]) }
        refute_includes(error.message, label)
      end
    end
  end

  def test_comparison_does_not_echo_malformed_json_to_the_terminal
    script = File.expand_path("../../benchmark/compare.rb", __dir__)
    Tempfile.create("benchmark") do |file|
      file.write("{\"commit\":\"\e[31mexample\"}")
      file.close
      output, error, status = Open3.capture3(RbConfig.ruby, script, file.path)
      refute_predicate(status, :success?)
      assert_empty(output)
      assert_equal("invalid JSON in benchmark report 1\n", error)
    end
  end

  def test_http_benchmark_drains_only_the_declared_body_in_bounded_reads
    body = "x" * ((128 * 1024) + 3)
    socket = StringIO.new("POST / HTTP/1.1\r\nContent-Length: #{body.bytesize}\r\n\r\n#{body}after")
    reads = []
    socket.define_singleton_method(:read) do |length, *args|
      reads << length
      super(length, *args)
    end

    assert(BenchmarkHTTPRequest.consume(socket))
    assert_operator(reads.max, :<, body.bytesize)
    assert_equal("after", socket.gets)
  end

  def test_http_benchmark_discards_truncated_and_malformed_requests
    ["536870912", (2 ** 80).to_s, "123oops", "", "-1", "2\r\nContent-Length: 2"].each do |length|
      socket = StringIO.new("POST / HTTP/1.1\r\nContent-Length: #{length}\r\n\r\n{}")
      refute(BenchmarkHTTPRequest.consume(socket))
    end
  end

  def test_rejects_invalid_inputs
    assert_raises(ArgumentError) { SDKBenchmark.run(0) }
    assert_raises(ArgumentError) { BenchmarkComparison.metrics(report("a", [], 10)) }
    assert_raises(ArgumentError) { BenchmarkComparison.metrics({"schema" => 2}) }
  end

  def test_fresh_process_sample
    output, error, status = Open3.capture3(RbConfig.ruby, File.expand_path("../../benchmark/sample.rb", __dir__))
    assert_predicate(status, :success?, error)
    metrics = JSON.parse(output)
    %w[require responses_1 responses_100 dump_request text_reader embeddings output_text_16mib].each do |name|
      assert_operator(metrics.fetch("#{name}.cpu_ms"), :>=, 0)
    end

    assert_operator(metrics.fetch("require.objects"), :>, 0)
    assert_operator(metrics.fetch("require.live_slots_added"), :>, 0)
  end

  private def report(commit, times, bytes)
    {
      "schema" => 1,
      "commit" => commit,
      "dirty" => false,
      "package" => {"size" => bytes},
      "samples" => times.map { {"time" => _1, "rss" => 42} }
    }
  end
end
