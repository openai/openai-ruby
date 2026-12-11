# typed: strong

module OpenAI
  module Models

    module Responses

      # Audio format. For WAV, MP3, M4A, WebM, and Ogg, omit `sample_rate`. For raw PCM,
      # use `audio/pcm` with an integer `sample_rate` from 8,000 to 48,000 Hz. Raw PCM
      # must be mono, signed 16-bit little-endian.
      module ResponseInputAudioFormat
        extend OpenAI::Internal::Type::Union

        Variants = T.type_alias do
          T.any(
            OpenAI::Responses::ResponseInputAudioFormat::EncodedAudioFormatParam,
            OpenAI::Responses::ResponseInputAudioFormat::RawAudioFormatParam
          )
        end

        class EncodedAudioFormatParam < OpenAI::Internal::Type::BaseModel
          OrHash = T.type_alias do
            T.any(
              OpenAI::Responses::ResponseInputAudioFormat::EncodedAudioFormatParam,
              OpenAI::Internal::AnyHash
            )
          end

          sig { returns(OpenAI::Responses::ResponseInputAudioFormat::EncodedAudioFormatParam::Type::OrSymbol) }
          attr_accessor :type

          # A WAV, MP3, M4A, WebM, or Ogg container. Omit `sample_rate`; the container
          # carries its audio metadata.
          sig do
            params(

              type: OpenAI::Responses::ResponseInputAudioFormat::EncodedAudioFormatParam::Type::OrSymbol
            )
              .returns(T.attached_class)
          end
          def self.new(

            type:
          )
          end

          sig do
            override.returns(
              {type: OpenAI::Responses::ResponseInputAudioFormat::EncodedAudioFormatParam::Type::OrSymbol}
            )
          end
          def to_hash
          end

          module Type
            extend OpenAI::Internal::Type::Enum

            TaggedSymbol = T.type_alias {
              T.all(Symbol, OpenAI::Responses::ResponseInputAudioFormat::EncodedAudioFormatParam::Type)
            }
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            AUDIO_WAV = T.let(
              :"audio/wav",
              OpenAI::Responses::ResponseInputAudioFormat::EncodedAudioFormatParam::Type::TaggedSymbol
            )
            AUDIO_MPEG = T.let(
              :"audio/mpeg",
              OpenAI::Responses::ResponseInputAudioFormat::EncodedAudioFormatParam::Type::TaggedSymbol
            )
            AUDIO_MP4 = T.let(
              :"audio/mp4",
              OpenAI::Responses::ResponseInputAudioFormat::EncodedAudioFormatParam::Type::TaggedSymbol
            )
            AUDIO_WEBM = T.let(
              :"audio/webm",
              OpenAI::Responses::ResponseInputAudioFormat::EncodedAudioFormatParam::Type::TaggedSymbol
            )
            AUDIO_OGG = T.let(
              :"audio/ogg",
              OpenAI::Responses::ResponseInputAudioFormat::EncodedAudioFormatParam::Type::TaggedSymbol
            )

            sig {
              override.returns(
                T::Array[OpenAI::Responses::ResponseInputAudioFormat::EncodedAudioFormatParam::Type::TaggedSymbol]
              )
            }
            def self.values
            end
          end
        end

        class RawAudioFormatParam < OpenAI::Internal::Type::BaseModel
          OrHash = T.type_alias do
            T.any(
              OpenAI::Responses::ResponseInputAudioFormat::RawAudioFormatParam,
              OpenAI::Internal::AnyHash
            )
          end

          # Source sample rate in Hz, as an integer from 8,000 through 48,000.
          sig { returns(Integer) }
          attr_accessor :sample_rate

          sig { returns(Symbol) }
          attr_accessor :type

          # Headerless mono, signed 16-bit little-endian PCM. Declare the actual source
          # sample rate.
          sig do
            params(

              sample_rate: Integer,

              type: Symbol
            )
              .returns(T.attached_class)
          end
          def self.new(

            # Source sample rate in Hz, as an integer from 8,000 through 48,000.
            sample_rate:,

            type: :"audio/pcm"
          )
          end

          sig do
            override.returns(
              {sample_rate: Integer, type: Symbol}
            )
          end
          def to_hash
          end

        end

        sig { override.returns(T::Array[OpenAI::Responses::ResponseInputAudioFormat::Variants]) }
        def self.variants
        end

      end

    end

  end
end
