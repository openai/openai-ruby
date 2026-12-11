# typed: strong

module OpenAI
  module Models

    BetaResponseVideoMediaInput = Beta::BetaResponseVideoMediaInput

    module Beta

      class BetaResponseVideoMediaInput < OpenAI::Internal::Type::BaseModel

        OrHash = T.type_alias do
          T.any(
            OpenAI::Beta::BetaResponseVideoMediaInput,
            OpenAI::Internal::AnyHash
          )
        end

        sig { returns(T.nilable(OpenAI::Beta::BetaResponseVideoMediaInput::Audio)) }
        attr_reader :audio

        sig { params(audio: T.nilable(OpenAI::Beta::BetaResponseVideoMediaInput::Audio::OrHash)).void }
        attr_writer :audio

        # Frames in strictly increasing timestamp order. For a client read, supply at
        # least one frame if frames were requested. For a server read, replay the returned
        # media unchanged. The requested interval may contain only audio or only frames,
        # even when both were requested.
        sig { returns(T.nilable(T::Array[OpenAI::Beta::BetaResponseVideoMediaInput::Frame])) }
        attr_accessor :frames

        # Timestamped frames and audio for a requested video interval.
        sig do
          params(

            audio: T.nilable(OpenAI::Beta::BetaResponseVideoMediaInput::Audio::OrHash),

            frames: T.nilable(T::Array[OpenAI::Beta::BetaResponseVideoMediaInput::Frame::OrHash])
          )
            .returns(T.attached_class)
        end
        def self.new(

          audio: nil,

          # Frames in strictly increasing timestamp order. For a client read, supply at
          # least one frame if frames were requested. For a server read, replay the returned
          # media unchanged. The requested interval may contain only audio or only frames,
          # even when both were requested.

          frames: nil
        )
        end

        sig do
          override.returns(
            {
              audio: T.nilable(OpenAI::Beta::BetaResponseVideoMediaInput::Audio),
              frames: T.nilable(T::Array[OpenAI::Beta::BetaResponseVideoMediaInput::Frame])
            }
          )
        end
        def to_hash
        end

        class Audio < OpenAI::Internal::Type::BaseModel
          OrHash = T.type_alias do
            T.any(
              OpenAI::Beta::BetaResponseVideoMediaInput::Audio,
              OpenAI::Internal::AnyHash
            )
          end

          # For a client read, supply one WAV or M4A recording at least 12.5 milliseconds
          # long as an inline base64 data URL. When replaying a server read, pass back the
          # original `audio/pcm` data URL unchanged. It contains mono 24 kHz PCM16 audio.
          sig { returns(String) }
          attr_accessor :audio_url

          # The recording's start time in source seconds. For a client-executed read, match
          # the requested start. A server read may start at the first available sample.
          sig { returns(Float) }
          attr_accessor :start_seconds

          sig do
            params(

              audio_url: String,

              start_seconds: Float
            )
              .returns(T.attached_class)
          end
          def self.new(

            # For a client read, supply one WAV or M4A recording at least 12.5 milliseconds
            # long as an inline base64 data URL. When replaying a server read, pass back the
            # original `audio/pcm` data URL unchanged. It contains mono 24 kHz PCM16 audio.
            audio_url:,

            # The recording's start time in source seconds. For a client-executed read, match
            # the requested start. A server read may start at the first available sample.

            start_seconds:
          )
          end

          sig do
            override.returns(
              {audio_url: String, start_seconds: Float}
            )
          end
          def to_hash
          end

        end

        class Frame < OpenAI::Internal::Type::BaseModel
          OrHash = T.type_alias do
            T.any(
              OpenAI::Beta::BetaResponseVideoMediaInput::Frame,
              OpenAI::Internal::AnyHash
            )
          end

          # A PNG or JPEG frame as an inline base64 data URL. Each image may be up to 50 MiB
          # before base64 encoding.
          sig { returns(String) }
          attr_accessor :image_url

          # The decoded frame's timestamp in source seconds. It must fall in the requested
          # interval, inclusive of the start and exclusive of the end, with the end capped
          # at the source duration.
          sig { returns(Float) }
          attr_accessor :timestamp_seconds

          sig do
            params(

              image_url: String,

              timestamp_seconds: Float
            )
              .returns(T.attached_class)
          end
          def self.new(

            # A PNG or JPEG frame as an inline base64 data URL. Each image may be up to 50 MiB
            # before base64 encoding.
            image_url:,

            # The decoded frame's timestamp in source seconds. It must fall in the requested
            # interval, inclusive of the start and exclusive of the end, with the end capped
            # at the source duration.

            timestamp_seconds:
          )
          end

          sig do
            override.returns(
              {image_url: String, timestamp_seconds: Float}
            )
          end
          def to_hash
          end

        end

      end

    end

  end
end
