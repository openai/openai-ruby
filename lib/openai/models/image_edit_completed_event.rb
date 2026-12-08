# frozen_string_literal: true

module OpenAI
  module Models
    class ImageEditCompletedEvent < OpenAI::Internal::Type::BaseModel
      # @!attribute b64_json
      #   Base64-encoded final edited image data, suitable for rendering as an image.
      #
      #   @return [String]
      required :b64_json, String

      # @!attribute background
      #   The background setting for the edited image.
      #
      #   @return [Symbol, OpenAI::Models::ImageEditCompletedEvent::Background]
      required :background, enum: -> { OpenAI::ImageEditCompletedEvent::Background }

      # @!attribute created_at
      #   The Unix timestamp when the event was created.
      #
      #   @return [Integer]
      required :created_at, Integer

      # @!attribute output_format
      #   The output format for the edited image.
      #
      #   @return [Symbol, OpenAI::Models::ImageEditCompletedEvent::OutputFormat]
      required :output_format, enum: -> { OpenAI::ImageEditCompletedEvent::OutputFormat }

      # @!attribute quality
      #   The quality setting for the edited image.
      #
      #   @return [Symbol, OpenAI::Models::ImageEditCompletedEvent::Quality]
      required :quality, enum: -> { OpenAI::ImageEditCompletedEvent::Quality }

      # @!attribute size
      #   The image dimensions as a `WIDTHxHEIGHT` string, for example `1536x864`.
      #
      #   @return [String]
      required :size, String

      # @!attribute type
      #   The type of the event. Always `image_edit.completed`.
      #
      #   @return [Symbol, :"image_edit.completed"]
      required :type, const: :"image_edit.completed"

      # @!attribute usage
      #   For the GPT image models only, the token usage information for the image
      #   generation.
      #
      #   @return [OpenAI::Models::ImageEditCompletedEvent::Usage]
      required :usage, -> { OpenAI::ImageEditCompletedEvent::Usage }

      # @!attribute model
      #   The image model ID for this request. For some model names, the API returns a
      #   dated version. For example, requesting `gpt-image-2` returns
      #   `gpt-image-2-2026-04-21`. Otherwise, the API returns the requested model ID or
      #   the endpoint’s default model ID.
      #
      #   @return [String, nil]
      optional :model, String

      # @!attribute safety_identifier
      #   The effective safety identifier used for safety monitoring and abuse detection.
      #   This is the non-empty `safety_identifier` from the request, or the deprecated
      #   `user` value when `safety_identifier` is omitted, null, or empty.
      #
      #   @return [String, nil]
      optional :safety_identifier, String, nil?: true

      # @!method initialize(b64_json:, background:, created_at:, output_format:, quality:, size:, usage:, model: nil, safety_identifier: nil, type: :"image_edit.completed")
      #   Emitted when image editing has completed and the final image is available.
      #
      #   @param b64_json [String]
      #     Base64-encoded final edited image data, suitable for rendering as an image.
      #
      #   @param background [Symbol, OpenAI::Models::ImageEditCompletedEvent::Background]
      #     The background setting for the edited image.
      #
      #   @param created_at [Integer]
      #     The Unix timestamp when the event was created.
      #
      #   @param output_format [Symbol, OpenAI::Models::ImageEditCompletedEvent::OutputFormat]
      #     The output format for the edited image.
      #
      #   @param quality [Symbol, OpenAI::Models::ImageEditCompletedEvent::Quality]
      #     The quality setting for the edited image.
      #
      #   @param size [String, Symbol, OpenAI::Models::ImageEditCompletedEvent::Size]
      #     The image dimensions as a `WIDTHxHEIGHT` string, for example `1536x864`.
      #
      #   @param usage [OpenAI::Models::ImageEditCompletedEvent::Usage]
      #     For the GPT image models only, the token usage information for the image
      #     generation.
      #
      #   @param model [String]
      #     The image model ID for this request. For some model names, the API returns a
      #     dated version. For example, requesting `gpt-image-2` returns
      #     `gpt-image-2-2026-04-21`. Otherwise, the API returns the requested model ID or
      #     the endpoint’s default model ID.
      #
      #   @param safety_identifier [String, nil]
      #     The effective safety identifier used for safety monitoring and abuse detection.
      #     This is the non-empty `safety_identifier` from the request, or the deprecated
      #     `user` value when `safety_identifier` is omitted, null, or empty.
      #
      #   @param type [Symbol, :"image_edit.completed"]
      #     The type of the event. Always `image_edit.completed`.

      # The background setting for the edited image.
      #
      # @see OpenAI::Models::ImageEditCompletedEvent#background
      module Background
        extend OpenAI::Internal::Type::Enum

        TRANSPARENT = :transparent
        OPAQUE = :opaque
        AUTO = :auto

        # @!method self.values
        #   @return [Array<Symbol>]
      end

      # The output format for the edited image.
      #
      # @see OpenAI::Models::ImageEditCompletedEvent#output_format
      module OutputFormat
        extend OpenAI::Internal::Type::Enum

        PNG = :png
        WEBP = :webp
        JPEG = :jpeg

        # @!method self.values
        #   @return [Array<Symbol>]
      end

      # The quality setting for the edited image.
      #
      # @see OpenAI::Models::ImageEditCompletedEvent#quality
      module Quality
        extend OpenAI::Internal::Type::Enum

        LOW = :low
        MEDIUM = :medium
        HIGH = :high
        XHIGH = :xhigh
        MAX = :max
        AUTO = :auto

        # @!method self.values
        #   @return [Array<Symbol>]
      end

      # The image dimensions as a `WIDTHxHEIGHT` string, for example `1536x864`.
      #
      # @see OpenAI::Models::ImageEditCompletedEvent#size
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
        AUTO = "auto"

        # @!endgroup

        # Preserve the enum helper available before arbitrary strings were supported.
        #
        # @return [Array<String>]
        def self.values = [SIZE_1024X1024, SIZE_1024X1536, SIZE_1536X1024, AUTO]
      end

      # @see OpenAI::Models::ImageEditCompletedEvent#usage
      class Usage < OpenAI::Internal::Type::BaseModel
        # @!attribute input_tokens
        #   The number of tokens (images and text) in the input prompt.
        #
        #   @return [Integer]
        required :input_tokens, Integer

        # @!attribute input_tokens_details
        #   The input tokens detailed information for the image generation.
        #
        #   @return [OpenAI::Models::ImageEditCompletedEvent::Usage::InputTokensDetails]
        required :input_tokens_details, -> { OpenAI::ImageEditCompletedEvent::Usage::InputTokensDetails }

        # @!attribute output_tokens
        #   The number of image tokens in the output image.
        #
        #   @return [Integer]
        required :output_tokens, Integer

        # @!attribute total_tokens
        #   The total number of tokens (images and text) used for the image generation.
        #
        #   @return [Integer]
        required :total_tokens, Integer

        # @!method initialize(input_tokens:, input_tokens_details:, output_tokens:, total_tokens:)
        #   For the GPT image models only, the token usage information for the image
        #   generation.
        #
        #   @param input_tokens [Integer]
        #     The number of tokens (images and text) in the input prompt.
        #
        #   @param input_tokens_details [OpenAI::Models::ImageEditCompletedEvent::Usage::InputTokensDetails]
        #     The input tokens detailed information for the image generation.
        #
        #   @param output_tokens [Integer]
        #     The number of image tokens in the output image.
        #
        #   @param total_tokens [Integer]
        #     The total number of tokens (images and text) used for the image generation.

        # @see OpenAI::Models::ImageEditCompletedEvent::Usage#input_tokens_details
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
      end
    end
  end
end
