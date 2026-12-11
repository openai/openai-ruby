# typed: strong

module OpenAI
  module Models

    BetaResponseVideoMedia = Beta::BetaResponseVideoMedia

    module Beta

      class BetaResponseVideoMedia < OpenAI::Internal::Type::BaseModel

        OrHash = T.type_alias do
          T.any(
            OpenAI::Beta::BetaResponseVideoMedia,
            OpenAI::Internal::AnyHash
          )
        end

        sig { returns(T.nilable(OpenAI::Beta::BetaResponseVideoMedia::Audio)) }
        attr_reader :audio

        sig { params(audio: OpenAI::Beta::BetaResponseVideoMedia::Audio::OrHash).void }
        attr_writer :audio

        sig { returns(T.nilable(T::Array[OpenAI::Beta::BetaResponseVideoMedia::Frame])) }
        attr_reader :frames

        sig { params(frames: T::Array[OpenAI::Beta::BetaResponseVideoMedia::Frame::OrHash]).void }
        attr_writer :frames

        # Timestamped frames and audio for a requested video interval.
        sig do
          params(

            audio: OpenAI::Beta::BetaResponseVideoMedia::Audio::OrHash,

            frames: T::Array[OpenAI::Beta::BetaResponseVideoMedia::Frame::OrHash]
          )
            .returns(T.attached_class)
        end
        def self.new(

          audio: nil,

          frames: nil
        )
        end

        sig do
          override.returns(
            {
              audio: OpenAI::Beta::BetaResponseVideoMedia::Audio,
              frames: T::Array[OpenAI::Beta::BetaResponseVideoMedia::Frame]
            }
          )
        end
        def to_hash
        end

        class Audio < OpenAI::Internal::Type::BaseModel
          OrHash = T.type_alias do
            T.any(
              OpenAI::Beta::BetaResponseVideoMedia::Audio,
              OpenAI::Internal::AnyHash
            )
          end

          sig { returns(Float) }
          attr_accessor :start_seconds

          sig { returns(T.nilable(String)) }
          attr_reader :audio_url

          sig { params(audio_url: String).void }
          attr_writer :audio_url

          sig do
            params(

              start_seconds: Float,

              audio_url: String
            )
              .returns(T.attached_class)
          end
          def self.new(

            start_seconds:,

            audio_url: nil
          )
          end

          sig do
            override.returns(
              {start_seconds: Float, audio_url: String}
            )
          end
          def to_hash
          end

        end

        class Frame < OpenAI::Internal::Type::BaseModel
          OrHash = T.type_alias do
            T.any(
              OpenAI::Beta::BetaResponseVideoMedia::Frame,
              OpenAI::Internal::AnyHash
            )
          end

          sig { returns(Float) }
          attr_accessor :timestamp_seconds

          sig { returns(T.nilable(String)) }
          attr_reader :image_url

          sig { params(image_url: String).void }
          attr_writer :image_url

          sig do
            params(

              timestamp_seconds: Float,

              image_url: String
            )
              .returns(T.attached_class)
          end
          def self.new(

            timestamp_seconds:,

            image_url: nil
          )
          end

          sig do
            override.returns(
              {timestamp_seconds: Float, image_url: String}
            )
          end
          def to_hash
          end

        end

      end

    end

  end
end
