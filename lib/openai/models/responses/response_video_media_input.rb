# frozen_string_literal: true

module OpenAI
  module Models
    module Responses
      class ResponseVideoMediaInput < OpenAI::Internal::Type::BaseModel
        # @!attribute audio
        #
        #   @return [OpenAI::Models::Responses::ResponseVideoMediaInput::Audio, nil]
        optional :audio, -> { OpenAI::Responses::ResponseVideoMediaInput::Audio }, nil?: true

        # @!attribute frames
        #   Frames in strictly increasing timestamp order. For a client read, supply at
        #   least one frame if frames were requested. For a server read, replay the returned
        #   media unchanged. The requested interval may contain only audio or only frames,
        #   even when both were requested.
        #
        #   @return [Array<OpenAI::Models::Responses::ResponseVideoMediaInput::Frame>, nil]
        optional(
          :frames,
          -> { OpenAI::Internal::Type::ArrayOf[OpenAI::Responses::ResponseVideoMediaInput::Frame] },
          nil?: true
        )

        # @!attribute prompt_cache_breakpoint
        #   Marks the end of the prompt prefix through all frames and audio in this read.
        #
        #   @return [OpenAI::Models::Responses::ResponseVideoMediaInput::PromptCacheBreakpoint, nil]
        optional(
          :prompt_cache_breakpoint,
          -> { OpenAI::Responses::ResponseVideoMediaInput::PromptCacheBreakpoint },
          nil?: true
        )

        # @!method initialize(audio: nil, frames: nil, prompt_cache_breakpoint: nil)
        #   Timestamped frames and audio for a requested video interval.
        #
        #   @param audio [OpenAI::Models::Responses::ResponseVideoMediaInput::Audio, nil]
        #
        #   @param frames [Array<OpenAI::Models::Responses::ResponseVideoMediaInput::Frame>, nil]
        #     Frames in strictly increasing timestamp order. For a client read, supply at
        #     least one frame if frames were requested. For a server read, replay the returned
        #     media unchanged. The requested interval may contain only audio or only frames,
        #     even when both were requested.
        #
        #   @param prompt_cache_breakpoint [OpenAI::Models::Responses::ResponseVideoMediaInput::PromptCacheBreakpoint, nil]
        #     Marks the end of the prompt prefix through all frames and audio in this read.

        # @see OpenAI::Models::Responses::ResponseVideoMediaInput#audio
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

        # @see OpenAI::Models::Responses::ResponseVideoMediaInput#prompt_cache_breakpoint
        class PromptCacheBreakpoint < OpenAI::Internal::Type::BaseModel
          # @!attribute mode
          #   The breakpoint mode. Always `explicit`.
          #
          #   @return [Symbol, :explicit]
          required :mode, const: :explicit

          # @!attribute ttl
          #   The minimum lifetime of this cache breakpoint. Defaults to the request TTL.
          #
          #   @return [Symbol, OpenAI::Models::Responses::ResponseVideoMediaInput::PromptCacheBreakpoint::Ttl, nil]
          optional :ttl, enum: -> { OpenAI::Responses::ResponseVideoMediaInput::PromptCacheBreakpoint::Ttl }

          # @!method initialize(ttl: nil, mode: :explicit)
          #   Marks the end of the prompt prefix through all frames and audio in this read.
          #
          #   @param ttl [Symbol, OpenAI::Models::Responses::ResponseVideoMediaInput::PromptCacheBreakpoint::Ttl]
          #     The minimum lifetime of this cache breakpoint. Defaults to the request TTL.
          #
          #   @param mode [Symbol, :explicit]
          #     The breakpoint mode. Always `explicit`.

          # The minimum lifetime of this cache breakpoint. Defaults to the request TTL.
          #
          # @see OpenAI::Models::Responses::ResponseVideoMediaInput::PromptCacheBreakpoint#ttl
          module Ttl
            extend OpenAI::Internal::Type::Enum

            TTL_30M = :"30m"
            TTL_12H = :"12h"

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end
      end
    end
  end
end
