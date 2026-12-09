# frozen_string_literal: true

module OpenAI
  module Models
    # @see OpenAI::Resources::Images#create_variation
    class ImagesResponse < OpenAI::Internal::Type::BaseModel
      # @!attribute created
      #   The Unix timestamp (in seconds) of when the image was created.
      #
      #   @return [Integer]
      required :created, Integer

      # @!attribute background
      #   The background parameter used for the image generation. Either `transparent` or
      #   `opaque`.
      #
      #   @return [Symbol, OpenAI::Models::ImagesResponse::Background, nil]
      optional :background, enum: -> { OpenAI::ImagesResponse::Background }

      # @!attribute data
      #   The list of generated images.
      #
      #   @return [Array<OpenAI::Models::Image>, nil]
      optional :data, -> { OpenAI::Internal::Type::ArrayOf[OpenAI::Image] }

      # @!attribute model
      #   The image model ID for this request. For some model names, the API returns a
      #   dated version. For example, requesting `gpt-image-2` returns
      #   `gpt-image-2-2026-04-21`. Otherwise, the API returns the requested model ID or
      #   the endpoint’s default model ID.
      #
      #   @return [String, nil]
      optional :model, String

      # @!attribute output_format
      #   The output format of the generated or edited image.
      #
      #   @return [Symbol, OpenAI::Models::ImagesResponse::OutputFormat, nil]
      optional :output_format, enum: -> { OpenAI::ImagesResponse::OutputFormat }

      # @!attribute quality
      #   The quality of the image generated. One of `low`, `medium`, `high`, `xhigh`, or
      #   `max`.
      #
      #   @return [Symbol, OpenAI::Models::ImagesResponse::Quality, nil]
      optional :quality, enum: -> { OpenAI::ImagesResponse::Quality }

      # @!attribute safety_identifier
      #   The effective safety identifier used for safety monitoring and abuse detection.
      #   This is the non-empty `safety_identifier` from the request, or the deprecated
      #   `user` value when `safety_identifier` is omitted, null, or empty.
      #
      #   @return [String, nil]
      optional :safety_identifier, String, nil?: true

      # @!attribute size
      #   The image dimensions as a `WIDTHxHEIGHT` string, for example `1536x864`.
      #
      #   @return [String, nil]
      optional :size, String

      # @!attribute svg_usage
      #   Token usage for SVG authoring, separate from image rendering usage.
      #
      #   @return [OpenAI::Models::ImagesResponse::SvgUsage, nil]
      optional :svg_usage, -> { OpenAI::ImagesResponse::SvgUsage }

      # @!attribute usage
      #   Token usage information for image generation with GPT Image models.
      #
      #   @return [OpenAI::Models::ImagesResponse::Usage, nil]
      optional :usage, -> { OpenAI::ImagesResponse::Usage }

      # @!method initialize(created:, background: nil, data: nil, model: nil, output_format: nil, quality: nil, safety_identifier: nil, size: nil, svg_usage: nil, usage: nil)
      #   The response from the image generation endpoint.
      #
      #   @param created [Integer]
      #     The Unix timestamp (in seconds) of when the image was created.
      #
      #   @param background [Symbol, OpenAI::Models::ImagesResponse::Background]
      #     The background parameter used for the image generation. Either `transparent` or
      #     `opaque`.
      #
      #   @param data [Array<OpenAI::Models::Image>]
      #     The list of generated images.
      #
      #   @param model [String]
      #     The image model ID for this request. For some model names, the API returns a
      #     dated version. For example, requesting `gpt-image-2` returns
      #     `gpt-image-2-2026-04-21`. Otherwise, the API returns the requested model ID or
      #     the endpoint’s default model ID.
      #
      #   @param output_format [Symbol, OpenAI::Models::ImagesResponse::OutputFormat]
      #     The output format of the generated or edited image.
      #
      #   @param quality [Symbol, OpenAI::Models::ImagesResponse::Quality]
      #     The quality of the image generated. One of `low`, `medium`, `high`, `xhigh`, or
      #     `max`.
      #
      #   @param safety_identifier [String, nil]
      #     The effective safety identifier used for safety monitoring and abuse detection.
      #     This is the non-empty `safety_identifier` from the request, or the deprecated
      #     `user` value when `safety_identifier` is omitted, null, or empty.
      #
      #   @param size [String, Symbol, OpenAI::Models::ImagesResponse::Size]
      #     The image dimensions as a `WIDTHxHEIGHT` string, for example `1536x864`.
      #
      #   @param svg_usage [OpenAI::Models::ImagesResponse::SvgUsage]
      #     Token usage for SVG authoring, separate from image rendering usage.
      #
      #   @param usage [OpenAI::Models::ImagesResponse::Usage]
      #     Token usage information for image generation with GPT Image models.

      # The background parameter used for the image generation. Either `transparent` or
      # `opaque`.
      #
      # @see OpenAI::Models::ImagesResponse#background
      module Background
        extend OpenAI::Internal::Type::Enum

        TRANSPARENT = :transparent
        OPAQUE = :opaque

        # @!method self.values
        #   @return [Array<Symbol>]
      end

      # The output format of the generated or edited image.
      #
      # @see OpenAI::Models::ImagesResponse#output_format
      module OutputFormat
        extend OpenAI::Internal::Type::Enum

        PNG = :png
        WEBP = :webp
        JPEG = :jpeg
        GIF = :gif
        SVG = :svg

        # @!method self.values
        #   @return [Array<Symbol>]
      end

      # The quality of the image generated. One of `low`, `medium`, `high`, `xhigh`, or
      # `max`.
      #
      # @see OpenAI::Models::ImagesResponse#quality
      module Quality
        extend OpenAI::Internal::Type::Enum

        LOW = :low
        MEDIUM = :medium
        HIGH = :high
        XHIGH = :xhigh
        MAX = :max

        # @!method self.values
        #   @return [Array<Symbol>]
      end

      # The image dimensions as a `WIDTHxHEIGHT` string, for example `1536x864`.
      #
      # @see OpenAI::Models::ImagesResponse#size
      module Size
        extend OpenAI::Internal::Type::Union

        variant String

        # @!method self.variants
        #   @return [Array(String)]

        define_sorbet_constant!(:Variants) do
          T.type_alias { String }
        end

        # @!group

        SIZE_1024X1024 = "1024x1024"
        SIZE_1024X1536 = "1024x1536"
        SIZE_1536X1024 = "1536x1024"

        # @!endgroup

        # Preserve the enum helper available before arbitrary strings were supported.
        #
        # @return [Array<String>]
        def self.values = [SIZE_1024X1024, SIZE_1024X1536, SIZE_1536X1024]
      end

      # @see OpenAI::Models::ImagesResponse#svg_usage
      class SvgUsage < OpenAI::Internal::Type::BaseModel
        # @!attribute input_tokens
        #
        #   @return [Integer]
        required :input_tokens, Integer

        # @!attribute model
        #
        #   @return [String]
        required :model, String

        # @!attribute output_tokens
        #
        #   @return [Integer]
        required :output_tokens, Integer

        # @!attribute reasoning_tokens
        #
        #   @return [Integer]
        required :reasoning_tokens, Integer

        # @!attribute total_tokens
        #
        #   @return [Integer]
        required :total_tokens, Integer

        # @!method initialize(input_tokens:, model:, output_tokens:, reasoning_tokens:, total_tokens:)
        #   Token usage for SVG authoring, separate from image rendering usage.
        #
        #   @param input_tokens [Integer]
        #   @param model [String]
        #   @param output_tokens [Integer]
        #   @param reasoning_tokens [Integer]
        #   @param total_tokens [Integer]
      end

      # @see OpenAI::Models::ImagesResponse#usage
      class Usage < OpenAI::Internal::Type::BaseModel
        # @!attribute input_tokens
        #   The number of tokens (images and text) in the input prompt.
        #
        #   @return [Integer]
        required :input_tokens, Integer

        # @!attribute input_tokens_details
        #   The input tokens detailed information for the image generation.
        #
        #   @return [OpenAI::Models::ImagesResponse::Usage::InputTokensDetails]
        required :input_tokens_details, -> { OpenAI::ImagesResponse::Usage::InputTokensDetails }

        # @!attribute output_tokens
        #   The number of output tokens generated by the model.
        #
        #   @return [Integer]
        required :output_tokens, Integer

        # @!attribute total_tokens
        #   The total number of tokens (images and text) used for the image generation.
        #
        #   @return [Integer]
        required :total_tokens, Integer

        # @!attribute output_tokens_details
        #   The output token details for the image generation.
        #
        #   @return [OpenAI::Models::ImagesResponse::Usage::OutputTokensDetails, nil]
        optional :output_tokens_details, -> { OpenAI::ImagesResponse::Usage::OutputTokensDetails }

        # @!method initialize(input_tokens:, input_tokens_details:, output_tokens:, total_tokens:, output_tokens_details: nil)
        #   Token usage information for image generation with GPT Image models.
        #
        #   @param input_tokens [Integer]
        #     The number of tokens (images and text) in the input prompt.
        #
        #   @param input_tokens_details [OpenAI::Models::ImagesResponse::Usage::InputTokensDetails]
        #     The input tokens detailed information for the image generation.
        #
        #   @param output_tokens [Integer]
        #     The number of output tokens generated by the model.
        #
        #   @param total_tokens [Integer]
        #     The total number of tokens (images and text) used for the image generation.
        #
        #   @param output_tokens_details [OpenAI::Models::ImagesResponse::Usage::OutputTokensDetails]
        #     The output token details for the image generation.

        # @see OpenAI::Models::ImagesResponse::Usage#input_tokens_details
        class InputTokensDetails < OpenAI::Internal::Type::BaseModel
          # @!attribute image_tokens
          #   The number of image tokens in the input prompt.
          #
          #   @return [Integer]
          required :image_tokens, Integer

          # @!attribute text_tokens
          #   The number of text tokens in the input prompt.
          #
          #   @return [Integer]
          required :text_tokens, Integer

          # @!method initialize(image_tokens:, text_tokens:)
          #   The input tokens detailed information for the image generation.
          #
          #   @param image_tokens [Integer]
          #     The number of image tokens in the input prompt.
          #
          #   @param text_tokens [Integer]
          #     The number of text tokens in the input prompt.
        end

        # @see OpenAI::Models::ImagesResponse::Usage#output_tokens_details
        class OutputTokensDetails < OpenAI::Internal::Type::BaseModel
          # @!attribute image_tokens
          #   The number of image output tokens generated by the model.
          #
          #   @return [Integer]
          required :image_tokens, Integer

          # @!attribute text_tokens
          #   The number of text output tokens generated by the model.
          #
          #   @return [Integer]
          required :text_tokens, Integer

          # @!method initialize(image_tokens:, text_tokens:)
          #   The output token details for the image generation.
          #
          #   @param image_tokens [Integer]
          #     The number of image output tokens generated by the model.
          #
          #   @param text_tokens [Integer]
          #     The number of text output tokens generated by the model.
        end
      end
    end
  end
end
