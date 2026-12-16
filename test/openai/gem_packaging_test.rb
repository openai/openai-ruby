# frozen_string_literal: true

require "rubygems/package"
require "digest/sha2"
require "fileutils"
require "json"
require "open3"
require "pathname"
require "rbconfig"
require "rbi"
require "stringio"
require "tmpdir"
require "uri"

require_relative "test_helper"

class OpenAI::Test::GemPackagingTest < Minitest::Test
  ROOT = File.expand_path("../..", __dir__)

  def before_all
    super
    # Exercise the same artifact in every consumer test. Each parallel test
    # gets its own reader and temporary directory.
    Dir.mktmpdir("openai-gem") do |directory|
      gem_file = File.join(directory, "openai.gem")
      build_gem(gem_file)
      @gem_bytes = File.binread(gem_file).freeze
    end
  end

  def test_packages_every_relative_documentation_link
    Dir.mktmpdir("openai-gem-packaging-test") do |directory|
      package = Gem::Package.new(StringIO.new(@gem_bytes))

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

  def test_packaged_signatures_preserve_source_text_and_discovery_order
    Dir.mktmpdir("openai-gem-signatures") do |directory|
      package = Gem::Package.new(StringIO.new(@gem_bytes))
      package.extract_files(directory, "*.rb[is]")
      inventory = JSON.parse(File.read(File.join(ROOT, "scripts/castiron/generated-files.json"))).fetch("files")

      %w[rbi sig].each do |tree|
        pattern = "#{tree}/**/*.#{tree == "rbi" ? "rbi" : "rbs"}"
        original = Dir.glob(pattern, base: ROOT)
        packaged = Dir.glob(pattern, base: directory)
        assert_operator(packaged.size, :<, original.size)

        sources = packaged.to_h do |path|
          text = File.binread(File.join(directory, path))
          next [path, [path]] if File.binread(File.join(ROOT, path)) == text

          assert_operator(text.bytesize, :<=, 64 * 1024)
          header, *parts = text.split(/^# Source: (.+)\n\n/)
          assert_equal(tree == "rbi" ? "# typed: strong\n\n" : "", header)
          assert_operator(parts.size, :>=, 4)
          names = parts.each_slice(2).map do |name, body|
            assert_equal(File.dirname(path), File.dirname(name))
            expected = inventory.fetch(name).fetch("sha256")
            source = header + body.delete_suffix("\n")
            assert_equal(File.binread(File.join(ROOT, name)), source, name)
            assert_equal(expected, Digest::SHA256.hexdigest(source), name)
            name
          end

          assert_equal(path, names.first)
          [path, names]
        end

        # Tapioca visits Dir.glob order. Other tools sort the paths first.
        assert_equal(original, sources.values.flatten)
        assert_equal(original.sort, packaged.sort.flat_map { sources.fetch(_1) })
        assert_no_new_rbi_duplicates(directory, sources) if tree == "rbi"
      end
    end
  end

  def test_packaging_keeps_unowned_modified_and_file_scoped_signatures_separate
    with_fixture do |root|
      inventory = {}
      %w[a.group a.manual a b handwritten i modified n scoped x y].each do |name|
        path = "sig/openai/models/#{name}.rbs"
        source = "module OpenAI\n  class #{name.capitalize.delete(".")}\n  end\nend\n"
        source += "# resolve-type-names: false\n" if name == "scoped"
        inventory[path] = {sha256: Digest::SHA256.hexdigest(source)} unless name == "handwritten"
        source += "# Local edit\n" if name == "modified"
        File.binwrite(File.join(root, path), source)
      end

      File.write(File.join(root, "scripts/castiron/generated-files.json"), JSON.generate(files: inventory))
      gem_file = File.join(root, "openai.gem")
      build_gem(gem_file, root: root)
      assert_equal(
        %w[a.group a.manual a handwritten i modified n scoped x].map { "sig/openai/models/#{_1}.rbs" },
        Gem::Package.new(gem_file).contents.grep(/\.rbs\z/).sort
      )
    end
  end

  def test_packaging_rejects_symlinked_input_directories
    with_fixture do |root|
      File.write(File.join(root, "scripts/castiron/generated-files.json"), JSON.generate(files: {}))
      File.write(File.join(root, "sig/openai/models/extra.rbs"), "module Extra\nend\n")
      File.rename(File.join(root, "sig"), File.join(root, "other"))
      File.symlink("other", File.join(root, "sig"))
      gem_file = File.join(root, "openai.gem")
      output, status = run_build(gem_file, root)
      refute_predicate(status, :success?)
      assert_includes(output, "Expected a regular file in the checkout: sig/openai/models/extra.rbs")
      refute_path_exists(gem_file)
    end
  end

  def test_installed_gem_completes_real_x509_issuer_and_api_handshakes
    smoke_script = File.expand_path("support/x509_installed_gem_smoke.rb", __dir__)

    Dir.mktmpdir("openai-x509-installed-gem") do |directory|
      gem_file = File.join(directory, "openai.gem")
      install_directory = File.join(directory, "install")
      File.binwrite(gem_file, @gem_bytes)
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

  def assert_no_new_rbi_duplicates(directory, sources)
    # Tapioca only indexes prior files when merging a tree. Multiple first
    # definitions in a group can therefore survive a conflict-free merge.
    seen = Set.new
    sources.each do |path, names|
      index = RBI::Parser.parse_file(File.join(directory, path)).index
      if names.size > 1
        duplicates = index.keys.select { |id| !seen.include?(id) && index[id].size > 1 }
        assert_empty(duplicates, path)
      end

      seen.merge(index.keys)
    end
  end

  def relative_links(directory, path)
    markdown = File.read(File.join(directory, path))
    markdown.scan(/\[[^\]]+\]\(([^\s)]+)(?:\s+[^)]*)?\)/).flatten.filter_map do |target|
      uri = URI.parse(target)
      next unless uri.relative? && uri.host.nil? && !uri.path.empty?

      Pathname(path).dirname.join(uri.path).cleanpath.to_s
    end
  end

  def with_fixture
    Dir.mktmpdir("openai-gem-inputs") do |root|
      File.write(
        File.join(root, "openai.gemspec"),
        <<~RUBY
          Gem::Specification.new do |spec|
            spec.name = "openai"
            spec.version = "0.0.0"
            spec.summary = "Packaging test"
            spec.authors = ["Test"]
            spec.files = Dir["sig/**/*.rbs"]
          end
        RUBY
      )
      FileUtils.mkdir_p(File.join(root, "scripts/castiron"))
      FileUtils.mkdir_p(File.join(root, "sig/openai/models"))
      yield(root)
    end
  end

  def build_gem(gem_file, root: ROOT)
    output, status = run_build(gem_file, root)
    assert_predicate(status, :success?, output)
  end

  def run_build(gem_file, root)
    # RubyGems reads gemspec paths relative to the process-wide working
    # directory. Build in a child process so parallel tests that temporarily
    # change directory cannot corrupt the archive.
    Open3.capture2e(RbConfig.ruby, File.join(ROOT, "scripts/build_gem.rb"), gem_file, chdir: root)
  end
end
