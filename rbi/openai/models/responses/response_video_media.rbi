# typed: strong

module OpenAI
  module Models

    module Responses

      class ResponseVideoMedia < OpenAI::Internal::Type::BaseModel

        OrHash = T.type_alias do
          T.any(
            OpenAI::Responses::ResponseVideoMedia,
            OpenAI::Internal::AnyHash
          )
        end

        sig { returns(T.nilable(OpenAI::Responses::ResponseVideoMedia::Audio)) }
        attr_reader :audio

        sig { params(audio: OpenAI::Responses::ResponseVideoMedia::Audio::OrHash).void }
        attr_writer :audio

        sig { returns(T.nilable(T::Array[OpenAI::Responses::ResponseVideoMedia::Frame])) }
        attr_reader :frames

        sig { params(frames: T::Array[OpenAI::Responses::ResponseVideoMedia::Frame::OrHash]).void }
        attr_writer :frames

        # Timestamped frames and audio for a requested video interval.
        sig do
          params(

            audio: OpenAI::Responses::ResponseVideoMedia::Audio::OrHash,

            frames: T::Array[OpenAI::Responses::ResponseVideoMedia::Frame::OrHash]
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
              audio: OpenAI::Responses::ResponseVideoMedia::Audio,
              frames: T::Array[OpenAI::Responses::ResponseVideoMedia::Frame]
            }
          )
        end
        def to_hash
        end

        class Audio < OpenAI::Internal::Type::BaseModel
          OrHash = T.type_alias do
            T.any(
              OpenAI::Responses::ResponseVideoMedia::Audio,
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
              OpenAI::Responses::ResponseVideoMedia::Frame,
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
