# frozen_string_literal: true

module OpenAI
  module Models
    module Responses
      class ResponseVideoMedia < OpenAI::Internal::Type::BaseModel
        # @!attribute audio
        #
        #   @return [OpenAI::Models::Responses::ResponseVideoMedia::Audio, nil]
        optional :audio, -> { OpenAI::Responses::ResponseVideoMedia::Audio }

        # @!attribute frames
        #
        #   @return [Array<OpenAI::Models::Responses::ResponseVideoMedia::Frame>, nil]
        optional :frames, -> { OpenAI::Internal::Type::ArrayOf[OpenAI::Responses::ResponseVideoMedia::Frame] }

        # @!attribute prompt_cache_breakpoint
        #   Marks the exact end of a reusable prompt prefix. When `ttl` is omitted, the
        #   breakpoint inherits the request's `prompt_cache_options.ttl`; the boundary is
        #   not rounded to a token block.
        #
        #   @return [OpenAI::Models::Responses::ResponseVideoMedia::PromptCacheBreakpoint, nil]
        optional :prompt_cache_breakpoint, -> { OpenAI::Responses::ResponseVideoMedia::PromptCacheBreakpoint }

        # @!method initialize(audio: nil, frames: nil, prompt_cache_breakpoint: nil)
        #   Timestamped frames and audio for a requested video interval.
        #
        #   @param audio [OpenAI::Models::Responses::ResponseVideoMedia::Audio]
        #
        #   @param frames [Array<OpenAI::Models::Responses::ResponseVideoMedia::Frame>]
        #
        #   @param prompt_cache_breakpoint [OpenAI::Models::Responses::ResponseVideoMedia::PromptCacheBreakpoint]
        #     Marks the exact end of a reusable prompt prefix. When `ttl` is omitted, the
        #     breakpoint inherits the request's `prompt_cache_options.ttl`; the boundary is
        #     not rounded to a token block.

        # @see OpenAI::Models::Responses::ResponseVideoMedia#audio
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

        # @see OpenAI::Models::Responses::ResponseVideoMedia#prompt_cache_breakpoint
        class PromptCacheBreakpoint < OpenAI::Internal::Type::BaseModel
          # @!attribute mode
          #   The breakpoint mode. Always `explicit`.
          #
          #   @return [Symbol, :explicit]
          required :mode, const: :explicit

          # @!attribute ttl
          #   The minimum lifetime of this cache breakpoint. Defaults to the request TTL.
          #
          #   @return [Symbol, OpenAI::Models::Responses::ResponseVideoMedia::PromptCacheBreakpoint::Ttl, nil]
          optional :ttl, enum: -> { OpenAI::Responses::ResponseVideoMedia::PromptCacheBreakpoint::Ttl }

          # @!method initialize(ttl: nil, mode: :explicit)
          #   Marks the exact end of a reusable prompt prefix. When `ttl` is omitted, the
          #   breakpoint inherits the request's `prompt_cache_options.ttl`; the boundary is
          #   not rounded to a token block.
          #
          #   @param ttl [Symbol, OpenAI::Models::Responses::ResponseVideoMedia::PromptCacheBreakpoint::Ttl]
          #     The minimum lifetime of this cache breakpoint. Defaults to the request TTL.
          #
          #   @param mode [Symbol, :explicit]
          #     The breakpoint mode. Always `explicit`.

          # The minimum lifetime of this cache breakpoint. Defaults to the request TTL.
          #
          # @see OpenAI::Models::Responses::ResponseVideoMedia::PromptCacheBreakpoint#ttl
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
