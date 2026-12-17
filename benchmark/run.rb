# frozen_string_literal: true

require "json"
require "open3"
require "rubygems/package"
require "time"
require "tmpdir"

module SDKBenchmark
  module_function

  def capture(*command)
    output, error, status = Open3.capture3(*command)
    raise "Command failed (#{status}): #{error}" unless status.success?
    output
  end

  def package_metrics
    Dir.mktmpdir("openai-benchmark") do |directory|
      archive = File.join(directory, "openai.gem")
      capture(RbConfig.ruby, "scripts/build_gem.rb", archive)
      package = Gem::Package.new(archive)
      root = File.join(directory, "unpacked")
      package.extract_files(root)
      sizes = package.contents.map { File.size(File.join(root, _1)) }
      {
        "gem.archive_bytes" => File.size(archive),
        "gem.files" => sizes.size,
        "gem.unpacked_bytes" => sizes.sum,
        "gem.file_bytes_4k" => sizes.sum { ((_1 + 4095) / 4096) * 4096 }
      }
    end
  end

  def run(count)
    raise ArgumentError, "SAMPLES must be positive" unless count.positive?

    # Use the caller's checkout and bundle even when running this script from another worktree.
    environment = ENV.keys.grep(/\AOPENAI_/).to_h { [_1, nil] }
    {
      schema: 1,
      commit: capture("git", "rev-parse", "HEAD").strip,
      dirty: !capture("git", "status", "--porcelain").empty?,
      timestamp: Time.now.utc.iso8601,
      ruby: RUBY_DESCRIPTION,
      json: JSON::VERSION,
      package: package_metrics,
      samples: Array.new(count) do
        JSON.parse(capture(environment, RbConfig.ruby, File.join(__dir__, "sample.rb")))
      end
    }
  end
end

if $PROGRAM_NAME == __FILE__
  puts(JSON.pretty_generate(SDKBenchmark.run(Integer(ENV.fetch("SAMPLES", "7"), 10))))
end
