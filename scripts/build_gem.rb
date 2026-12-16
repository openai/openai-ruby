# frozen_string_literal: true

require "digest/sha2"
require "fileutils"
require "json"
require "rubygems/package"
require "tmpdir"

load(File.expand_path("validate-rbs", __dir__))

# Keep the generated checkout intact for editors, source checks and regeneration.
module GemBuild
  MAX_BYTES = 64 * 1024
  RBI_HEADER = "# typed: strong\n\n"

  module_function

  def build(output)
    spec = Gem::Specification.load("openai.gemspec").dup
    inventory = JSON.parse(File.read("scripts/castiron/generated-files.json")).fetch("files")
    destination = File.expand_path(output || File.join("pkg", spec.file_name))

    Dir.mktmpdir("openai-gem") do |stage|
      files = spec.files - [".ignore"]
      spec.files = stage_files(files, inventory, stage) + [".ignore"]
      # Editors can navigate signatures without duplicate hits in text searches.
      File.write(File.join(stage, ".ignore"), "rbi/*\nsig/*\n")
      Dir.chdir(stage) { Gem::Package.build(spec) }
      FileUtils.mv(File.join(stage, spec.file_name), destination)
    end
  end

  def stage_files(files, inventory, stage)
    root = File.realpath(".")
    # Tapioca merges reopened namespaces in discovery order. Batch only
    # consecutive paths in both Dir.glob order and fully sorted order.
    order = Dir.glob(%w[rbi/**/*.rbi sig/**/*.rbs]).each_with_index.to_h
    rbi_directories = Set.new
    staged = []
    parts = []
    bytes = 0

    files.sort.each do |path|
      # A symlink in a parent directory can also point outside the checkout.
      unless File.realpath(path) == File.join(root, path) && File.file?(path)
        raise "Expected a regular file in the checkout: #{path}"
      end

      directory = File.dirname(path)
      part = signature_part(path, inventory)
      # Tapioca resolves reopened scopes against earlier files only. Let
      # the first RBI establish the namespace before grouping its siblings.
      part = nil if part && path.end_with?(".rbi") && rbi_directories.add?(directory)

      if part && !parts.empty? && directory == File.dirname(staged.last)
        adjacent = order.fetch(path) == order.fetch(staged.last) + parts.size
        if adjacent && bytes + part.bytesize <= MAX_BYTES
          parts << part
          bytes += part.bytesize
          next
        end
      end

      write_group(stage, staged.last, parts) unless parts.empty?
      parts.clear
      if staged.empty? || File.dirname(staged.last) != directory
        FileUtils.mkdir_p(File.join(stage, directory))
      end

      staged << path

      if part
        parts << (header(path) + part)
        bytes = parts.first.bytesize
      else
        FileUtils.cp(path, File.join(stage, path))
      end
    end

    write_group(stage, staged.last, parts) unless parts.empty?
    staged
  end

  def write_group(stage, first, parts)
    # Reuse the first path. Inventing a filename can change sort order or
    # collide with another signature, including a handwritten one.
    target = File.join(stage, first)
    if parts.one?
      FileUtils.cp(first, target)
    else
      File.binwrite(target, parts.join)
    end
  end

  def header(path) = path.end_with?(".rbi") ? RBI_HEADER : ""

  def signature_part(path, inventory)
    return unless path.match?(%r{\A(?:rbi|sig)/openai/(?:models|resources)/[a-z0-9_/]+\.rb[is]\z})
    return unless inventory.key?(path) && File.size(path) < MAX_BYTES

    source = File.binread(path)
    return unless Digest::SHA256.hexdigest(source) == inventory.fetch(path).fetch("sha256")
    return unless source.start_with?("#{header(path)}module OpenAI\n") && source.end_with?("\n")
    return if source.include?("\0") || source.match?(OpenAI::RBSValidation::FILE_SCOPED_DIRECTIVE)

    body = source.delete_prefix(header(path))
    return if body.match?(/^\s*(?:#\s*typed\s*:|# Source:|__END__\b)/)

    "# Source: #{path}\n\n#{body}\n"
  end
end

GemBuild.build(ARGV.first) if $PROGRAM_NAME == __FILE__
