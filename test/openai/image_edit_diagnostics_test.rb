# frozen_string_literal: true

require_relative "test_helper"

class OpenAI::Test::ImageEditDiagnosticsTest < Minitest::Test
  def test_image_edit_references_hide_image_urls_in_diagnostics
    image_url = "https://example.com/test-only-image?signature=fake-signature"
    reference = OpenAI::ImageEditReference.new(image_url: image_url)
    edits = [
      OpenAI::ImageEditParams.new(prompt: "test", images: [reference]),
      OpenAI::ImageEditParams.new(prompt: "test", images: [{image_url: image_url}]),
      OpenAI::ImageEditParams.new(prompt: "test", images: [{"image_url" => image_url}])
    ]

    [reference, *edits].each do |model|
      [model.inspect, model.to_s].each do |diagnostic|
        refute_includes(diagnostic, image_url)
        assert_includes(diagnostic, "[REDACTED]")
      end
    end

    assert_equal(image_url, JSON.parse(reference.to_json).fetch("image_url"))
    edits.each do |edit|
      assert_equal(image_url, JSON.parse(edit.to_json).fetch("images").first.fetch("image_url"))
    end
  end
end
