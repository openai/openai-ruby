# frozen_string_literal: true

require "json"

module BenchmarkComparison
  module_function

  def median(values)
    sorted = values.sort
    (sorted[(sorted.size - 1) / 2] + sorted[sorted.size / 2]) / 2.0
  end

  def metrics(report)
    raise ArgumentError, "unsupported benchmark schema" unless report.fetch("schema") == 1
    samples = report.fetch("samples")
    raise ArgumentError, "no benchmark samples" if samples.empty?
    medians = samples.first.keys.to_h { |key| [key, median(samples.map { _1.fetch(key) })] }
    report.fetch("package").merge(medians)
  end

  # Downloaded reports supply both metric names and revision headers.
  def report_label(value)
    raise ArgumentError, "invalid benchmark label" unless value.is_a?(String) && value.match?(/\A[A-Za-z0-9_.-]+\z/)

    value
  end

  def table(reports)
    header = reports.map { |r| report_label(r.fetch("commit"))[0, 10] + (r.fetch("dirty") ? "*" : "") }
    rows = [["Metric", *header], ["---", *header.map { "---:" }]]
    series = reports.map { metrics(_1) }
    series.flat_map(&:keys).uniq.each do |name|
      base = series.first[name]
      cells = series.each_with_index.map do |values, i|
        value = values[name]
        next "n/a" unless value

        label = value == value.round ? value.round.to_s : format("%.6g", value)
        label += format(" (%+.1f%%)", (value - base).fdiv(base) * 100) if i.positive? && base&.positive?
        label
      end

      rows << [report_label(name), *cells]
    end

    rows.map { "| #{_1.join(" | ")} |" }.join("\n")
  end
end

if $PROGRAM_NAME == __FILE__
  abort("usage: ruby benchmark/compare.rb BASE.json [NEXT.json ...]") if ARGV.empty?
  reports = ARGV.map.with_index(1) do |path, index|
    JSON.parse(File.read(path))
  rescue JSON::ParserError
    # Parser errors can quote raw bytes from the report.
    abort("invalid JSON in benchmark report #{index}")
  end

  warn("Ruby or JSON versions differ") if reports.map { _1.values_at("ruby", "json") }.uniq.size > 1
  puts(BenchmarkComparison.table(reports))
end
