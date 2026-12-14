# frozen_string_literal: true

require "minitest/autorun"
require "json"
require "yaml"

require_relative "../../lib/openai/version"

class ReleaseWorkflowTest < Minitest::Test
  ROOT = File.expand_path("../..", __dir__)
  BEDROCK_LOCKFILE = "gemfiles/bedrock.gemfile.lock"

  def test_publish_uses_frozen_and_immutable_tooling
    workflow = YAML.safe_load_file(File.join(ROOT, ".github/workflows/create-releases.yml"))
    install = workflow.dig("jobs", "publish", "steps").find { _1["run"] == "bundle install" }
    assert_equal("true", install.dig("env", "BUNDLE_FROZEN"))

    revision = File.read(File.join(ROOT, "Gemfile"))[/gem "syntax_tree-rbs".*ref: "([a-f0-9]{40})"/, 1]
    refute_nil(revision)
    ["Gemfile.lock", BEDROCK_LOCKFILE, "gemfiles/vertex.gemfile.lock"].each do |path|
      lock = File.read(File.join(ROOT, path))
      assert_includes(lock, "  revision: #{revision}\n  ref: #{revision}\n")
    end
  end

  def test_release_please_updates_bedrock_lockfile
    config = JSON.parse(File.read(File.join(ROOT, "release-please-config.json")))
    package = config.merge(config.fetch("packages").fetch("."))

    assert_includes(package.fetch("extra-files"), BEDROCK_LOCKFILE)
  end

  def test_bedrock_release_markers_update_only_the_sdk_version
    lockfile = File.read(File.join(ROOT, BEDROCK_LOCKFILE))
    markers = %w[x-release-please-start-version x-release-please-end]
    sdk_entry = "    openai (#{OpenAI::VERSION})"

    assert_equal(markers, lockfile.scan(/x-release-please-[\w-]+/))
    assert_includes(
      lockfile,
      "  # #{markers.first}\n#{sdk_entry}\n  # #{markers.last}\n",
      "Restore the release-please markers around only the openai version after regenerating the lockfile"
    )

    # Simulate the generic updater's stable-version replacement inside marked blocks.
    next_version = "#{Integer(OpenAI::VERSION.split(".").first, 10) + 1}.0.0"
    updated = lockfile.gsub(/x-release-please-start-version\n.*?x-release-please-end/m) do |block|
      block.gsub(/\d+\.\d+\.\d+/, next_version)
    end

    assert_equal(lockfile.sub(sdk_entry, "    openai (#{next_version})"), updated)
  end
end
