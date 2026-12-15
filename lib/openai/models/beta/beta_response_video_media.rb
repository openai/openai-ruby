# frozen_string_literal: true

module OpenAI
  module Models
    module Beta
      class BetaResponseVideoMedia < OpenAI::Internal::Type::BaseModel
        # @!attribute audio
        #
        #   @return [OpenAI::Models::Beta::BetaResponseVideoMedia::Audio, nil]
        optional :audio, -> { OpenAI::Beta::BetaResponseVideoMedia::Audio }

        # @!attribute frames
        #
        #   @return [Array<OpenAI::Models::Beta::BetaResponseVideoMedia::Frame>, nil]
        optional :frames, -> { OpenAI::Internal::Type::ArrayOf[OpenAI::Beta::BetaResponseVideoMedia::Frame] }

        # @!attribute prompt_cache_breakpoint
        #   Marks the exact end of a reusable prompt prefix. When `ttl` is omitted, the
        #   breakpoint inherits the request's `prompt_cache_options.ttl`; the boundary is
        #   not rounded to a token block.
        #
        #   @return [OpenAI::Models::Beta::BetaResponseVideoMedia::PromptCacheBreakpoint, nil]
        optional :prompt_cache_breakpoint, -> { OpenAI::Beta::BetaResponseVideoMedia::PromptCacheBreakpoint }

        # @!method initialize(audio: nil, frames: nil, prompt_cache_breakpoint: nil)
        #   Timestamped frames and audio for a requested video interval.
        #
        #   @param audio [OpenAI::Models::Beta::BetaResponseVideoMedia::Audio]
        #
        #   @param frames [Array<OpenAI::Models::Beta::BetaResponseVideoMedia::Frame>]
        #
        #   @param prompt_cache_breakpoint [OpenAI::Models::Beta::BetaResponseVideoMedia::PromptCacheBreakpoint]
        #     Marks the exact end of a reusable prompt prefix. When `ttl` is omitted, the
        #     breakpoint inherits the request's `prompt_cache_options.ttl`; the boundary is
        #     not rounded to a token block.

        # @see OpenAI::Models::Beta::BetaResponseVideoMedia#audio
        class Audio < OpenAI::Internal::Type::BaseModel
          # @!attribute start_seconds
          #
          #   @return [Float]
          required :start_seconds, Float

          # @!attribute audio_url
          #
          #   @return [String, nil]
          optional :audio_url, String

          # @!method initialize(start_seconds:, audio_url: nil)
          #   @param start_seconds [Float]
          #   @param audio_url [String]
        end

        class Frame < OpenAI::Internal::Type::BaseModel
          # @!attribute timestamp_seconds
          #
          #   @return [Float]
          required :timestamp_seconds, Float

          # @!attribute image_url
          #
          #   @return [String, nil]
          optional :image_url, String

          # @!method initialize(timestamp_seconds:, image_url: nil)
          #   @param timestamp_seconds [Float]
          #   @param image_url [String]
        end

        # @see OpenAI::Models::Beta::BetaResponseVideoMedia#prompt_cache_breakpoint
        class PromptCacheBreakpoint < OpenAI::Internal::Type::BaseModel
          # @!attribute mode
          #   The breakpoint mode. Always `explicit`.
          #
          #   @return [Symbol, :explicit]
          required :mode, const: :explicit

          # @!attribute ttl
          #   The minimum lifetime of this cache breakpoint. Defaults to the request TTL.
          #
          #   @return [Symbol, OpenAI::Models::Beta::BetaResponseVideoMedia::PromptCacheBreakpoint::Ttl, nil]
          optional :ttl, enum: -> { OpenAI::Beta::BetaResponseVideoMedia::PromptCacheBreakpoint::Ttl }

          # @!method initialize(ttl: nil, mode: :explicit)
          #   Marks the exact end of a reusable prompt prefix. When `ttl` is omitted, the
          #   breakpoint inherits the request's `prompt_cache_options.ttl`; the boundary is
          #   not rounded to a token block.
          #
          #   @param ttl [Symbol, OpenAI::Models::Beta::BetaResponseVideoMedia::PromptCacheBreakpoint::Ttl]
          #     The minimum lifetime of this cache breakpoint. Defaults to the request TTL.
          #
          #   @param mode [Symbol, :explicit]
          #     The breakpoint mode. Always `explicit`.

          # The minimum lifetime of this cache breakpoint. Defaults to the request TTL.
          #
          # @see OpenAI::Models::Beta::BetaResponseVideoMedia::PromptCacheBreakpoint#ttl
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

    BetaResponseVideoMedia = Beta::BetaResponseVideoMedia
  end
end
