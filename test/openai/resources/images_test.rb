# frozen_string_literal: true

require_relative "../test_helper"

class OpenAI::Test::Resources::ImagesTest < OpenAI::Test::ResourceTest
  def test_create_variation_required_params
    response = @openai.images.create_variation(image: StringIO.new("Example data"))

    assert_pattern do
      response => OpenAI::ImagesResponse
    end

    assert_pattern do
      response => {
          created: Integer,
          background: OpenAI::ImagesResponse::Background | nil,
          data: ^(OpenAI::Internal::Type::ArrayOf[OpenAI::Image]) | nil,
          model: String | nil,
          output_format: OpenAI::ImagesResponse::OutputFormat | nil,
          quality: OpenAI::ImagesResponse::Quality | nil,
          safety_identifier: String | nil,
          size: String | nil,
          svg_usage: OpenAI::ImagesResponse::SvgUsage | nil,
          usage: OpenAI::ImagesResponse::Usage | nil
        }
    end
  end

  def test_edit_required_params
    response = @openai.images.edit(
      prompt: "A cute baby sea otter wearing a beret",
      image: "<binary image file>",
      model: "gpt-image-2.6-flare",
      previous_request_id: "req_123",
      quality: "high",
      size: "1024x1024"
    )

    assert_pattern do
      response => OpenAI::ImagesResponse
    end

    assert_pattern do
      response => {
          created: Integer,
          background: OpenAI::ImagesResponse::Background | nil,
          data: ^(OpenAI::Internal::Type::ArrayOf[OpenAI::Image]) | nil,
          model: String | nil,
          output_format: OpenAI::ImagesResponse::OutputFormat | nil,
          quality: OpenAI::ImagesResponse::Quality | nil,
          safety_identifier: String | nil,
          size: String | nil,
          svg_usage: OpenAI::ImagesResponse::SvgUsage | nil,
          usage: OpenAI::ImagesResponse::Usage | nil
        }
    end
  end

  def test_generate_required_params
    response = @openai.images.generate(prompt: "A cute baby sea otter")

    assert_pattern do
      response => OpenAI::ImagesResponse
    end

    assert_pattern do
      response => {
          created: Integer,
          background: OpenAI::ImagesResponse::Background | nil,
          data: ^(OpenAI::Internal::Type::ArrayOf[OpenAI::Image]) | nil,
          model: String | nil,
          output_format: OpenAI::ImagesResponse::OutputFormat | nil,
          quality: OpenAI::ImagesResponse::Quality | nil,
          safety_identifier: String | nil,
          size: String | nil,
          svg_usage: OpenAI::ImagesResponse::SvgUsage | nil,
          usage: OpenAI::ImagesResponse::Usage | nil
        }
    end
  end
end
