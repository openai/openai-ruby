# typed: strong

module OpenAI
  module Models

    BetaResponseVideoMetadataInput = Beta::BetaResponseVideoMetadataInput

    module Beta

      class BetaResponseVideoMetadataInput < OpenAI::Internal::Type::BaseModel

        OrHash = T.type_alias do
          T.any(
            OpenAI::Beta::BetaResponseVideoMetadataInput,
            OpenAI::Internal::AnyHash
          )
        end

        sig { returns(Float) }
        attr_accessor :duration_seconds

        sig { returns(T::Boolean) }
        attr_accessor :has_audio

        sig { returns(Integer) }
        attr_accessor :height

        sig { returns(Integer) }
        attr_accessor :width

        # The source frame rate. Required for client-executed metadata calls.
        sig { returns(T.nilable(Float)) }
        attr_accessor :source_fps

        # Properties of the source video.
        sig do
          params(

            duration_seconds: Float,

            has_audio: T::Boolean,

            height: Integer,

            width: Integer,

            source_fps: T.nilable(Float)
          )
            .returns(T.attached_class)
        end
        def self.new(

          duration_seconds:,

          has_audio:,

          height:,

          width:,

          # The source frame rate. Required for client-executed metadata calls.

          source_fps: nil
        )
        end

        sig do
          override.returns(
            {
              duration_seconds: Float,
              has_audio: T::Boolean,
              height: Integer,
              width: Integer,
              source_fps: T.nilable(Float)
            }
          )
        end
        def to_hash
        end

      end

    end

  end
end
