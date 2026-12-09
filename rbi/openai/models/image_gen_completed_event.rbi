# typed: strong

module OpenAI
  module Models

    class ImageGenCompletedEvent < OpenAI::Internal::Type::BaseModel

      OrHash = T.type_alias do
        T.any(
          OpenAI::ImageGenCompletedEvent,
          OpenAI::Internal::AnyHash
        )
      end

      # Base64-encoded image data, suitable for rendering as an image.
      sig { returns(String) }
      attr_accessor :b64_json

      # The background setting for the generated image.
      sig { returns(OpenAI::ImageGenCompletedEvent::Background::TaggedSymbol) }
      attr_accessor :background

      # The Unix timestamp when the event was created.
      sig { returns(Integer) }
      attr_accessor :created_at

      # The output format for the generated image.
      sig { returns(OpenAI::ImageGenCompletedEvent::OutputFormat::TaggedSymbol) }
      attr_accessor :output_format

      # The quality setting for the generated image.
      sig { returns(OpenAI::ImageGenCompletedEvent::Quality::TaggedSymbol) }
      attr_accessor :quality

      # The image dimensions as a `WIDTHxHEIGHT` string, for example `1536x864`.
      sig { returns(OpenAI::ImageGenCompletedEvent::Size::Variants) }
      attr_reader :size

      sig { params(size: T.any(String, OpenAI::ImageGenCompletedEvent::Size::OrSymbol)).void }
      attr_writer :size

      # The type of the event. Always `image_generation.completed`.
      sig { returns(Symbol) }
      attr_accessor :type

      # For the GPT image models only, the token usage information for the image
      # generation.
      sig { returns(OpenAI::ImageGenCompletedEvent::Usage) }
      attr_reader :usage

      sig { params(usage: OpenAI::ImageGenCompletedEvent::Usage::OrHash).void }
      attr_writer :usage

      # The image model ID for this request. For some model names, the API returns a
      # dated version. For example, requesting `gpt-image-2` returns
      # `gpt-image-2-2026-04-21`. Otherwise, the API returns the requested model ID or
      # the endpoint’s default model ID.
      sig { returns(T.nilable(String)) }
      attr_reader :model

      sig { params(model: String).void }
      attr_writer :model

      # The effective safety identifier used for safety monitoring and abuse detection.
      # This is the non-empty `safety_identifier` from the request, or the deprecated
      # `user` value when `safety_identifier` is omitted, null, or empty.
      sig { returns(T.nilable(String)) }
      attr_accessor :safety_identifier

      # Emitted when image generation has completed and the final image is available.
      sig do
        params(

          b64_json: String,

          background: OpenAI::ImageGenCompletedEvent::Background::OrSymbol,

          created_at: Integer,

          output_format: OpenAI::ImageGenCompletedEvent::OutputFormat::OrSymbol,

          quality: OpenAI::ImageGenCompletedEvent::Quality::OrSymbol,

          size: T.any(String, OpenAI::ImageGenCompletedEvent::Size::OrSymbol),

          usage: OpenAI::ImageGenCompletedEvent::Usage::OrHash,

          model: String,

          safety_identifier: T.nilable(String),

          type: Symbol
        )
          .returns(T.attached_class)
      end
      def self.new(

        # Base64-encoded image data, suitable for rendering as an image.
        b64_json:,

        # The background setting for the generated image.
        background:,

        # The Unix timestamp when the event was created.
        created_at:,

        # The output format for the generated image.
        output_format:,

        # The quality setting for the generated image.
        quality:,

        # The image dimensions as a `WIDTHxHEIGHT` string, for example `1536x864`.
        size:,

        # For the GPT image models only, the token usage information for the image
        # generation.
        usage:,

        # The image model ID for this request. For some model names, the API returns a
        # dated version. For example, requesting `gpt-image-2` returns
        # `gpt-image-2-2026-04-21`. Otherwise, the API returns the requested model ID or
        # the endpoint’s default model ID.
        model: nil,

        # The effective safety identifier used for safety monitoring and abuse detection.
        # This is the non-empty `safety_identifier` from the request, or the deprecated
        # `user` value when `safety_identifier` is omitted, null, or empty.
        safety_identifier: nil,

        # The type of the event. Always `image_generation.completed`.

        type: :"image_generation.completed"
      )
      end

      sig do
        override.returns(
          {
            b64_json: String,
            background: OpenAI::ImageGenCompletedEvent::Background::TaggedSymbol,
            created_at: Integer,
            output_format: OpenAI::ImageGenCompletedEvent::OutputFormat::TaggedSymbol,
            quality: OpenAI::ImageGenCompletedEvent::Quality::TaggedSymbol,
            size: T.any(String, OpenAI::ImageGenCompletedEvent::Size::OrSymbol),
            type: Symbol,
            usage: OpenAI::ImageGenCompletedEvent::Usage,
            model: String,
            safety_identifier: T.nilable(String)
          }
        )
      end
      def to_hash
      end

      # The background setting for the generated image.
      module Background
        extend OpenAI::Internal::Type::Enum

        TaggedSymbol = T.type_alias { T.all(Symbol, OpenAI::ImageGenCompletedEvent::Background) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        TRANSPARENT = T.let(:transparent, OpenAI::ImageGenCompletedEvent::Background::TaggedSymbol)
        OPAQUE = T.let(:opaque, OpenAI::ImageGenCompletedEvent::Background::TaggedSymbol)
        AUTO = T.let(:auto, OpenAI::ImageGenCompletedEvent::Background::TaggedSymbol)

        sig { override.returns(T::Array[OpenAI::ImageGenCompletedEvent::Background::TaggedSymbol]) }
        def self.values
        end
      end

      # The output format for the generated image.
      module OutputFormat
        extend OpenAI::Internal::Type::Enum

        TaggedSymbol = T.type_alias { T.all(Symbol, OpenAI::ImageGenCompletedEvent::OutputFormat) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        PNG = T.let(:png, OpenAI::ImageGenCompletedEvent::OutputFormat::TaggedSymbol)
        WEBP = T.let(:webp, OpenAI::ImageGenCompletedEvent::OutputFormat::TaggedSymbol)
        JPEG = T.let(:jpeg, OpenAI::ImageGenCompletedEvent::OutputFormat::TaggedSymbol)

        sig { override.returns(T::Array[OpenAI::ImageGenCompletedEvent::OutputFormat::TaggedSymbol]) }
        def self.values
        end
      end

      # The quality setting for the generated image.
      module Quality
        extend OpenAI::Internal::Type::Enum

        TaggedSymbol = T.type_alias { T.all(Symbol, OpenAI::ImageGenCompletedEvent::Quality) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        LOW = T.let(:low, OpenAI::ImageGenCompletedEvent::Quality::TaggedSymbol)
        MEDIUM = T.let(:medium, OpenAI::ImageGenCompletedEvent::Quality::TaggedSymbol)
        HIGH = T.let(:high, OpenAI::ImageGenCompletedEvent::Quality::TaggedSymbol)
        XHIGH = T.let(:xhigh, OpenAI::ImageGenCompletedEvent::Quality::TaggedSymbol)
        MAX = T.let(:max, OpenAI::ImageGenCompletedEvent::Quality::TaggedSymbol)
        AUTO = T.let(:auto, OpenAI::ImageGenCompletedEvent::Quality::TaggedSymbol)

        sig { override.returns(T::Array[OpenAI::ImageGenCompletedEvent::Quality::TaggedSymbol]) }
        def self.values
        end
      end

      # The image dimensions as a `WIDTHxHEIGHT` string, for example `1536x864`.
      module Size
        extend OpenAI::Internal::Type::Union

        Variants = T.type_alias { String }

        sig { override.returns(T::Array[OpenAI::ImageGenCompletedEvent::Size::Variants]) }
        def self.variants
        end

        TaggedSymbol = T.type_alias do
          T.all(Symbol, OpenAI::ImageGenCompletedEvent::Size)
        end

        OrSymbol = T.type_alias { T.any(Symbol, String) }

        SIZE_1024X1024 = T.let("1024x1024", String)
        SIZE_1024X1536 = T.let("1024x1536", String)
        SIZE_1536X1024 = T.let("1536x1024", String)
        AUTO = T.let("auto", String)

        sig { returns(T::Array[String]) }
        def self.values
        end

      end

      class Usage < OpenAI::Internal::Type::BaseModel
        OrHash = T.type_alias do
          T.any(
            OpenAI::ImageGenCompletedEvent::Usage,
            OpenAI::Internal::AnyHash
          )
        end

        # The number of tokens (images and text) in the input prompt.
        sig { returns(Integer) }
        attr_accessor :input_tokens

        # The input tokens detailed information for the image generation.
        sig { returns(OpenAI::ImageGenCompletedEvent::Usage::InputTokensDetails) }
        attr_reader :input_tokens_details

        sig { params(input_tokens_details: OpenAI::ImageGenCompletedEvent::Usage::InputTokensDetails::OrHash).void }
        attr_writer :input_tokens_details

        # The number of image tokens in the output image.
        sig { returns(Integer) }
        attr_accessor :output_tokens

        # The total number of tokens (images and text) used for the image generation.
        sig { returns(Integer) }
        attr_accessor :total_tokens

        # For the GPT image models only, the token usage information for the image
        # generation.
        sig do
          params(

            input_tokens: Integer,

            input_tokens_details: OpenAI::ImageGenCompletedEvent::Usage::InputTokensDetails::OrHash,

            output_tokens: Integer,

            total_tokens: Integer
          )
            .returns(T.attached_class)
        end
        def self.new(

          # The number of tokens (images and text) in the input prompt.
          input_tokens:,

          # The input tokens detailed information for the image generation.
          input_tokens_details:,

          # The number of image tokens in the output image.
          output_tokens:,

          # The total number of tokens (images and text) used for the image generation.

          total_tokens:
        )
        end

        sig do
          override.returns(
            {
              input_tokens: Integer,
              input_tokens_details: OpenAI::ImageGenCompletedEvent::Usage::InputTokensDetails,
              output_tokens: Integer,
              total_tokens: Integer
            }
          )
        end
        def to_hash
        end

        class InputTokensDetails < OpenAI::Internal::Type::BaseModel
          OrHash = T.type_alias do
            T.any(
              OpenAI::ImageGenCompletedEvent::Usage::InputTokensDetails,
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
      end

    end

  end
end
