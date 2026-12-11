# typed: strong

module OpenAI
  module Models

    BetaResponseVideoMetadata = Beta::BetaResponseVideoMetadata

    module Beta

      class BetaResponseVideoMetadata < OpenAI::Internal::Type::BaseModel

        OrHash = T.type_alias do
          T.any(
            OpenAI::Beta::BetaResponseVideoMetadata,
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

        sig { returns(T.nilable(Float)) }
        attr_reader :source_fps

        sig { params(source_fps: Float).void }
        attr_writer :source_fps

        # Properties of the source video.
        sig do
          params(

            duration_seconds: Float,

            has_audio: T::Boolean,

            height: Integer,

            width: Integer,

            source_fps: Float
          )
            .returns(T.attached_class)
        end
        def self.new(

          duration_seconds:,

          has_audio:,

          height:,

          width:,

          source_fps: nil
        )
        end

        sig do
          override.returns(
            {duration_seconds: Float, has_audio: T::Boolean, height: Integer, width: Integer, source_fps: Float}
          )
        end
        def to_hash
        end

      end

    end

  end
end
