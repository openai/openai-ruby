# frozen_string_literal: true

require "minitest/autorun"
require "open3"
require "rbconfig"

require_relative "../../benchmark/compare"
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
