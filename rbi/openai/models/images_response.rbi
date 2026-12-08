# typed: strong

module OpenAI
  module Models

    class ImagesResponse < OpenAI::Internal::Type::BaseModel

      OrHash = T.type_alias do
        T.any(
          OpenAI::ImagesResponse,
          OpenAI::Internal::AnyHash
        )
      end

      # The Unix timestamp (in seconds) of when the image was created.
      sig { returns(Integer) }
      attr_accessor :created

      # The background parameter used for the image generation. Either `transparent` or
      # `opaque`.
      sig { returns(T.nilable(OpenAI::ImagesResponse::Background::TaggedSymbol)) }
      attr_reader :background

      sig { params(background: OpenAI::ImagesResponse::Background::OrSymbol).void }
      attr_writer :background

      # The list of generated images.
      sig { returns(T.nilable(T::Array[OpenAI::Image])) }
      attr_reader :data

      sig { params(data: T::Array[OpenAI::Image::OrHash]).void }
      attr_writer :data

      # The image model ID for this request. For some model names, the API returns a
      # dated version. For example, requesting `gpt-image-2` returns
      # `gpt-image-2-2026-04-21`. Otherwise, the API returns the requested model ID or
      # the endpoint’s default model ID.
      sig { returns(T.nilable(String)) }
      attr_reader :model

      sig { params(model: String).void }
      attr_writer :model

      # The output format of the generated or edited image.
      sig { returns(T.nilable(OpenAI::ImagesResponse::OutputFormat::TaggedSymbol)) }
      attr_reader :output_format

      sig { params(output_format: OpenAI::ImagesResponse::OutputFormat::OrSymbol).void }
      attr_writer :output_format

      # The quality of the image generated. One of `low`, `medium`, `high`, `xhigh`, or
      # `max`.
      sig { returns(T.nilable(OpenAI::ImagesResponse::Quality::TaggedSymbol)) }
      attr_reader :quality

      sig { params(quality: OpenAI::ImagesResponse::Quality::OrSymbol).void }
      attr_writer :quality

      # The effective safety identifier used for safety monitoring and abuse detection.
      # This is the non-empty `safety_identifier` from the request, or the deprecated
      # `user` value when `safety_identifier` is omitted, null, or empty.
      sig { returns(T.nilable(String)) }
      attr_accessor :safety_identifier

      # The image dimensions as a `WIDTHxHEIGHT` string, for example `1536x864`.
      sig { returns(T.nilable(OpenAI::ImagesResponse::Size::Variants)) }
      attr_reader :size

      sig { params(size: T.any(String, OpenAI::ImagesResponse::Size::OrSymbol)).void }
      attr_writer :size

      # Token usage for SVG authoring, separate from image rendering usage.
      sig { returns(T.nilable(OpenAI::ImagesResponse::SvgUsage)) }
      attr_reader :svg_usage

      sig { params(svg_usage: OpenAI::ImagesResponse::SvgUsage::OrHash).void }
      attr_writer :svg_usage

      # Token usage information for image generation with GPT Image models.
      sig { returns(T.nilable(OpenAI::ImagesResponse::Usage)) }
      attr_reader :usage

      sig { params(usage: OpenAI::ImagesResponse::Usage::OrHash).void }
      attr_writer :usage

      # The response from the image generation endpoint.
      sig do
        params(

          created: Integer,

          background: OpenAI::ImagesResponse::Background::OrSymbol,

          data: T::Array[OpenAI::Image::OrHash],

          model: String,

          output_format: OpenAI::ImagesResponse::OutputFormat::OrSymbol,

          quality: OpenAI::ImagesResponse::Quality::OrSymbol,

          safety_identifier: T.nilable(String),

          size: T.any(String, OpenAI::ImagesResponse::Size::OrSymbol),

          svg_usage: OpenAI::ImagesResponse::SvgUsage::OrHash,

          usage: OpenAI::ImagesResponse::Usage::OrHash
        )
          .returns(T.attached_class)
      end
      def self.new(

        # The Unix timestamp (in seconds) of when the image was created.
        created:,

        # The background parameter used for the image generation. Either `transparent` or
        # `opaque`.
        background: nil,

        # The list of generated images.
        data: nil,

        # The image model ID for this request. For some model names, the API returns a
        # dated version. For example, requesting `gpt-image-2` returns
        # `gpt-image-2-2026-04-21`. Otherwise, the API returns the requested model ID or
        # the endpoint’s default model ID.
        model: nil,

        # The output format of the generated or edited image.
        output_format: nil,

        # The quality of the image generated. One of `low`, `medium`, `high`, `xhigh`, or
        # `max`.
        quality: nil,

        # The effective safety identifier used for safety monitoring and abuse detection.
        # This is the non-empty `safety_identifier` from the request, or the deprecated
        # `user` value when `safety_identifier` is omitted, null, or empty.
        safety_identifier: nil,

        # The image dimensions as a `WIDTHxHEIGHT` string, for example `1536x864`.
        size: nil,

        # Token usage for SVG authoring, separate from image rendering usage.
        svg_usage: nil,

        # Token usage information for image generation with GPT Image models.

        usage: nil
      )
      end

      sig do
        override.returns(
          {
            created: Integer,
            background: OpenAI::ImagesResponse::Background::TaggedSymbol,
            data: T::Array[OpenAI::Image],
            model: String,
            output_format: OpenAI::ImagesResponse::OutputFormat::TaggedSymbol,
            quality: OpenAI::ImagesResponse::Quality::TaggedSymbol,
            safety_identifier: T.nilable(String),
            size: T.any(String, OpenAI::ImagesResponse::Size::OrSymbol),
            svg_usage: OpenAI::ImagesResponse::SvgUsage,
            usage: OpenAI::ImagesResponse::Usage
          }
        )
      end
      def to_hash
      end

      # The background parameter used for the image generation. Either `transparent` or
      # `opaque`.
      module Background
        extend OpenAI::Internal::Type::Enum

        TaggedSymbol = T.type_alias { T.all(Symbol, OpenAI::ImagesResponse::Background) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        TRANSPARENT = T.let(:transparent, OpenAI::ImagesResponse::Background::TaggedSymbol)
        OPAQUE = T.let(:opaque, OpenAI::ImagesResponse::Background::TaggedSymbol)

        sig { override.returns(T::Array[OpenAI::ImagesResponse::Background::TaggedSymbol]) }
        def self.values
        end
      end

      # The output format of the generated or edited image.
      module OutputFormat
        extend OpenAI::Internal::Type::Enum

        TaggedSymbol = T.type_alias { T.all(Symbol, OpenAI::ImagesResponse::OutputFormat) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        PNG = T.let(:png, OpenAI::ImagesResponse::OutputFormat::TaggedSymbol)
        WEBP = T.let(:webp, OpenAI::ImagesResponse::OutputFormat::TaggedSymbol)
        JPEG = T.let(:jpeg, OpenAI::ImagesResponse::OutputFormat::TaggedSymbol)
        GIF = T.let(:gif, OpenAI::ImagesResponse::OutputFormat::TaggedSymbol)
        SVG = T.let(:svg, OpenAI::ImagesResponse::OutputFormat::TaggedSymbol)

        sig { override.returns(T::Array[OpenAI::ImagesResponse::OutputFormat::TaggedSymbol]) }
        def self.values
        end
      end

      # The quality of the image generated. One of `low`, `medium`, `high`, `xhigh`, or
      # `max`.
      module Quality
        extend OpenAI::Internal::Type::Enum

        TaggedSymbol = T.type_alias { T.all(Symbol, OpenAI::ImagesResponse::Quality) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        LOW = T.let(:low, OpenAI::ImagesResponse::Quality::TaggedSymbol)
        MEDIUM = T.let(:medium, OpenAI::ImagesResponse::Quality::TaggedSymbol)
        HIGH = T.let(:high, OpenAI::ImagesResponse::Quality::TaggedSymbol)
        XHIGH = T.let(:xhigh, OpenAI::ImagesResponse::Quality::TaggedSymbol)
        MAX = T.let(:max, OpenAI::ImagesResponse::Quality::TaggedSymbol)

        sig { override.returns(T::Array[OpenAI::ImagesResponse::Quality::TaggedSymbol]) }
        def self.values
        end
      end

      # The image dimensions as a `WIDTHxHEIGHT` string, for example `1536x864`.
      module Size
        extend OpenAI::Internal::Type::Union

        Variants = T.type_alias { String }

        sig { override.returns(T::Array[OpenAI::ImagesResponse::Size::Variants]) }
        def self.variants
        end

        TaggedSymbol = T.type_alias do
          T.all(Symbol, OpenAI::ImagesResponse::Size)
        end

        OrSymbol = T.type_alias { T.any(Symbol, String) }

        SIZE_1024X1024 = T.let("1024x1024", String)
        SIZE_1024X1536 = T.let("1024x1536", String)
        SIZE_1536X1024 = T.let("1536x1024", String)

        sig { returns(T::Array[String]) }
        def self.values
        end

      end

      class SvgUsage < OpenAI::Internal::Type::BaseModel
        OrHash = T.type_alias do
          T.any(
            OpenAI::ImagesResponse::SvgUsage,
            OpenAI::Internal::AnyHash
          )
        end

        sig { returns(Integer) }
        attr_accessor :input_tokens

        sig { returns(String) }
        attr_accessor :model

        sig { returns(Integer) }
        attr_accessor :output_tokens

        sig { returns(Integer) }
        attr_accessor :reasoning_tokens

        sig { returns(Integer) }
        attr_accessor :total_tokens

        # Token usage for SVG authoring, separate from image rendering usage.
        sig do
          params(

            input_tokens: Integer,

            model: String,

            output_tokens: Integer,

            reasoning_tokens: Integer,

            total_tokens: Integer
          )
            .returns(T.attached_class)
        end
        def self.new(

          input_tokens:,

          model:,

          output_tokens:,

          reasoning_tokens:,

          total_tokens:
        )
        end

        sig do
          override.returns(
            {
              input_tokens: Integer,
              model: String,
              output_tokens: Integer,
              reasoning_tokens: Integer,
              total_tokens: Integer
            }
          )
        end
        def to_hash
        end

      end

      class Usage < OpenAI::Internal::Type::BaseModel
        OrHash = T.type_alias do
          T.any(
            OpenAI::ImagesResponse::Usage,
            OpenAI::Internal::AnyHash
          )
        end

        # The number of tokens (images and text) in the input prompt.
        sig { returns(Integer) }
        attr_accessor :input_tokens

        # The input tokens detailed information for the image generation.
        sig { returns(OpenAI::ImagesResponse::Usage::InputTokensDetails) }
        attr_reader :input_tokens_details

        sig { params(input_tokens_details: OpenAI::ImagesResponse::Usage::InputTokensDetails::OrHash).void }
        attr_writer :input_tokens_details

        # The number of output tokens generated by the model.
        sig { returns(Integer) }
        attr_accessor :output_tokens

        # The total number of tokens (images and text) used for the image generation.
        sig { returns(Integer) }
        attr_accessor :total_tokens

        # The output token details for the image generation.
        sig { returns(T.nilable(OpenAI::ImagesResponse::Usage::OutputTokensDetails)) }
        attr_reader :output_tokens_details

        sig { params(output_tokens_details: OpenAI::ImagesResponse::Usage::OutputTokensDetails::OrHash).void }
        attr_writer :output_tokens_details

        # Token usage information for image generation with GPT Image models.
        sig do
          params(

            input_tokens: Integer,

            input_tokens_details: OpenAI::ImagesResponse::Usage::InputTokensDetails::OrHash,

            output_tokens: Integer,

            total_tokens: Integer,

            output_tokens_details: OpenAI::ImagesResponse::Usage::OutputTokensDetails::OrHash
          )
            .returns(T.attached_class)
        end
        def self.new(

          # The number of tokens (images and text) in the input prompt.
          input_tokens:,

          # The input tokens detailed information for the image generation.
          input_tokens_details:,

          # The number of output tokens generated by the model.
          output_tokens:,

          # The total number of tokens (images and text) used for the image generation.
          total_tokens:,

          # The output token details for the image generation.

          output_tokens_details: nil
        )
        end

        sig do
          override.returns(
            {
              input_tokens: Integer,
              input_tokens_details: OpenAI::ImagesResponse::Usage::InputTokensDetails,
              output_tokens: Integer,
              total_tokens: Integer,
              output_tokens_details: OpenAI::ImagesResponse::Usage::OutputTokensDetails
            }
          )
        end
        def to_hash
        end

        class InputTokensDetails < OpenAI::Internal::Type::BaseModel
          OrHash = T.type_alias do
            T.any(
              OpenAI::ImagesResponse::Usage::InputTokensDetails,
              OpenAI::Internal::AnyHash
            )
          end

          # The number of image tokens in the input prompt.
          sig { returns(Integer) }
          attr_accessor :image_tokens

          # The number of text tokens in the input prompt.
          sig { returns(Integer) }
          attr_accessor :text_tokens

          # The input tokens detailed information for the image generation.
          sig do
            params(

              image_tokens: Integer,

              text_tokens: Integer
            )
              .returns(T.attached_class)
          end
          def self.new(

            # The number of image tokens in the input prompt.
            image_tokens:,

            # The number of text tokens in the input prompt.

            text_tokens:
          )
          end

          sig do
            override.returns(
              {image_tokens: Integer, text_tokens: Integer}
            )
          end
          def to_hash
          end

        end

        class OutputTokensDetails < OpenAI::Internal::Type::BaseModel
          OrHash = T.type_alias do
            T.any(
              OpenAI::ImagesResponse::Usage::OutputTokensDetails,
              OpenAI::Internal::AnyHash
            )
          end

          # The number of image output tokens generated by the model.
          sig { returns(Integer) }
          attr_accessor :image_tokens

          # The number of text output tokens generated by the model.
          sig { returns(Integer) }
          attr_accessor :text_tokens

          # The output token details for the image generation.
          sig do
            params(

              image_tokens: Integer,

              text_tokens: Integer
            )
              .returns(T.attached_class)
          end
          def self.new(

            # The number of image output tokens generated by the model.
            image_tokens:,

            # The number of text output tokens generated by the model.

            text_tokens:
          )
          end

          sig do
            override.returns(
              {image_tokens: Integer, text_tokens: Integer}
            )
          end
          def to_hash
          end

        end
      end

    end

  end
end
