# frozen_string_literal: true

module OpenAI
  module Models
    module Beta
      class BetaResponseVideoMediaInput < OpenAI::Internal::Type::BaseModel
        # @!attribute audio
        #
        #   @return [OpenAI::Models::Beta::BetaResponseVideoMediaInput::Audio, nil]
        optional :audio, -> { OpenAI::Beta::BetaResponseVideoMediaInput::Audio }, nil?: true

        # @!attribute frames
        #   Frames in strictly increasing timestamp order. For a client read, supply at
        #   least one frame if frames were requested. For a server read, replay the returned
        #   media unchanged. The requested interval may contain only audio or only frames,
        #   even when both were requested.
        #
        #   @return [Array<OpenAI::Models::Beta::BetaResponseVideoMediaInput::Frame>, nil]
        optional(
          :frames,
          -> { OpenAI::Internal::Type::ArrayOf[OpenAI::Beta::BetaResponseVideoMediaInput::Frame] },
          nil?: true
        )

        # @!method initialize(audio: nil, frames: nil)
        #   Timestamped frames and audio for a requested video interval.
        #
        #   @param audio [OpenAI::Models::Beta::BetaResponseVideoMediaInput::Audio, nil]
        #
        #   @param frames [Array<OpenAI::Models::Beta::BetaResponseVideoMediaInput::Frame>, nil]
        #     Frames in strictly increasing timestamp order. For a client read, supply at
        #     least one frame if frames were requested. For a server read, replay the returned
        #     media unchanged. The requested interval may contain only audio or only frames,
        #     even when both were requested.

        # @see OpenAI::Models::Beta::BetaResponseVideoMediaInput#audio
        class Audio < OpenAI::Internal::Type::BaseModel
          # @!attribute audio_url
          #   For a client read, supply one WAV or M4A recording at least 12.5 milliseconds
          #   long as an inline base64 data URL. When replaying a server read, pass back the
          #   original `audio/pcm` data URL unchanged. It contains mono 24 kHz PCM16 audio.
          #
          #   @return [String]
          required :audio_url, String

          # @!attribute start_seconds
          #   The recording's start time in source seconds. For a client-executed read, match
          #   the requested start. A server read may start at the first available sample.
          #
          #   @return [Float]
          required :start_seconds, Float

          # @!method initialize(audio_url:, start_seconds:)
          #   @param audio_url [String]
          #     For a client read, supply one WAV or M4A recording at least 12.5 milliseconds
          #     long as an inline base64 data URL. When replaying a server read, pass back the
          #     original `audio/pcm` data URL unchanged. It contains mono 24 kHz PCM16 audio.
          #
          #   @param start_seconds [Float]
          #     The recording's start time in source seconds. For a client-executed read, match
          #     the requested start. A server read may start at the first available sample.
        end

        class Frame < OpenAI::Internal::Type::BaseModel
          # @!attribute image_url
          #   A PNG or JPEG frame as an inline base64 data URL. Each image may be up to 50 MiB
          #   before base64 encoding.
          #
          #   @return [String]
          required :image_url, String

          # @!attribute timestamp_seconds
          #   The decoded frame's timestamp in source seconds. It must fall in the requested
          #   interval, inclusive of the start and exclusive of the end, with the end capped
          #   at the source duration.
          #
          #   @return [Float]
          required :timestamp_seconds, Float

          # @!method initialize(image_url:, timestamp_seconds:)
          #   @param image_url [String]
          #     A PNG or JPEG frame as an inline base64 data URL. Each image may be up to 50 MiB
          #     before base64 encoding.
          #
          #   @param timestamp_seconds [Float]
          #     The decoded frame's timestamp in source seconds. It must fall in the requested
          #     interval, inclusive of the start and exclusive of the end, with the end capped
          #     at the source duration.
        end
      end
    end

    BetaResponseVideoMediaInput = Beta::BetaResponseVideoMediaInput
  end
end
