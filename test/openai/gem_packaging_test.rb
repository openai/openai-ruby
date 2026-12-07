# frozen_string_literal: true

require "rubygems/package"
require "open3"
require "pathname"
require "rbconfig"
require "tmpdir"
require "uri"

require_relative "test_helper"

class OpenAI::Test::GemPackagingTest < Minitest::Test
  ROOT = File.expand_path("../..", __dir__)

  def test_packages_every_relative_documentation_link
    Dir.mktmpdir("openai-gem-packaging-test") do |directory|
      gem_file = File.join(directory, "openai.gem")
      build_gem(gem_file)
      package = Gem::Package.new(gem_file)

      package.extract_files(directory, "*.md")
      links = package.contents.grep(/\.md\z/).to_h do |path|
        [path, relative_links(directory, path)]
      end

      links.each do |path, targets|
        assert_empty(targets - package.contents, "#{path} links to files missing from the built gem")
      end

      assert_includes(package.contents, "docs/architecture/security-model.md")
      assert_includes(package.contents, "examples/realtime/function_calling.rb")
      assert_includes(package.contents, "examples/realtime/image_input.rb")
      assert_includes(package.contents, "examples/realtime/mcp_approval.rb")
      assert_includes(package.contents, "examples/realtime/sideband.rb")
      assert_includes(package.contents, "lib/openai/helpers/realtime/sideband_connection.rb")
      assert_includes(package.contents, "rbi/openai/helpers/realtime/sideband_connection.rbi")
      assert_includes(package.contents, "sig/openai/helpers/realtime/sideband_connection.rbs")
      assert_includes(package.contents, "examples/realtime/websocket_transcription.rb")
      assert_includes(package.contents, "examples/realtime/websocket_text.rb")
      assert_includes(package.contents, "examples/realtime/websocket_voice_turn.rb")

      package.extract_files(directory, "examples/realtime/websocket_voice_turn.rb")
      voice_turn_source = File.read(File.join(directory, "examples/realtime/websocket_voice_turn.rb"))
      refute_includes(voice_turn_source, "require \"base64\"")
      refute_match(/\bBase64\./, voice_turn_source)

      linked_guides = links.fetch("README.md").grep(/\.md\z/)
      assert_empty(linked_guides - package.spec.extra_rdoc_files, "README guides are missing from RDoc")
    end
  end

  def test_installed_gem_completes_real_x509_issuer_and_api_handshakes
    smoke_script = File.expand_path("support/x509_installed_gem_smoke.rb", __dir__)

    Dir.mktmpdir("openai-x509-installed-gem") do |directory|
      gem_file = File.join(directory, "openai.gem")
      install_directory = File.join(directory, "install")
      build_gem(gem_file)
      install_output, install_status = Open3.capture2e(
        RbConfig.ruby,
        "-S",
        "gem",
        "install",
        "--local",
        "--ignore-dependencies",
        "--no-document",
        "--install-dir",
        install_directory,
        gem_file
      )
      assert_predicate(install_status, :success?, install_output)

      environment = {
        "GEM_HOME" => install_directory,
        "GEM_PATH" => ([install_directory] + Gem.path).join(File::PATH_SEPARATOR),
        "OPENAI_X509_EXPECTED_GEM_ROOT" => install_directory,
        "OPENAI_API_KEY" => nil,
        "OPENAI_ADMIN_KEY" => nil,
        "OPENAI_BASE_URL" => nil,
        "OPENAI_CUSTOM_HEADERS" => nil,
        "OPENAI_LOG" => nil,
        "OPENAI_ORG_ID" => nil,
        "OPENAI_PROJECT_ID" => nil,
        "OPENAI_WEBHOOK_SECRET" => nil,
        "BUNDLE_GEMFILE" => nil,
        "RUBYOPT" => nil,
        "RUBYLIB" => nil
      }
      output, status = Open3.capture2e(environment, RbConfig.ruby, smoke_script, chdir: directory)
      assert_predicate(status, :success?, output)
      assert_includes(output, "installed gem X.509 issuer/API mTLS verification passed")
    end
  end

  private

  def relative_links(directory, path)
    markdown = File.read(File.join(directory, path))
    markdown.scan(/\[[^\]]+\]\(([^\s)]+)(?:\s+[^)]*)?\)/).flatten.filter_map do |target|
      uri = URI.parse(target)
      next unless uri.relative? && uri.host.nil? && !uri.path.empty?

      Pathname(path).dirname.join(uri.path).cleanpath.to_s
    end
  end

  def build_gem(gem_file)
    # RubyGems reads gemspec paths relative to the process-wide working
    # directory. Build in a child process so parallel tests that temporarily
    # change directory cannot corrupt the archive.
    output, status = Open3.capture2e(
      RbConfig.ruby,
      "-S",
      "gem",
      "build",
      "openai.gemspec",
      "--output",
      gem_file,
      chdir: ROOT
    )
    assert_predicate(status, :success?, output)
  end
end
