# frozen_string_literal: true

module OpenAI
  module Models
    module Beta
      class BetaResponseInputAudioURL < OpenAI::Internal::Type::BaseModel
        # @!attribute audio_url
        #   A base64-encoded audio file in a data URL. Remote URLs are not supported.
        #
        #   @return [String]
        required :audio_url, String

        # @!attribute type
        #   The type of the input item. Always `input_audio`.
        #
        #   @return [Symbol, :input_audio]
        required :type, const: :input_audio

        # @!attribute format_
        #   Audio format. For WAV, MP3, M4A, WebM, and Ogg, omit `sample_rate`. For raw PCM,
        #   use `audio/pcm` with an integer `sample_rate` from 8,000 to 48,000 Hz. Raw PCM
        #   must be mono, signed 16-bit little-endian.
        #
        #   @return [OpenAI::Models::Beta::BetaResponseInputAudioFormat::BetaEncodedAudioFormatParam, OpenAI::Models::Beta::BetaResponseInputAudioFormat::BetaRawAudioFormatParam, nil]
        optional :format_, union: -> { OpenAI::Beta::BetaResponseInputAudioFormat }, api_name: :format

        # @!attribute prompt_cache_breakpoint
        #   Marks the exact end of a reusable prompt prefix. When `ttl` is omitted, the
        #   breakpoint inherits the request's `prompt_cache_options.ttl`; the boundary is
        #   not rounded to a token block.
        #
        #   @return [OpenAI::Models::Beta::BetaResponseInputAudioURL::PromptCacheBreakpoint, nil]
        optional(
          :prompt_cache_breakpoint,
          -> { OpenAI::Beta::BetaResponseInputAudioURL::PromptCacheBreakpoint },
          nil?: true
        )

        # @!method initialize(audio_url:, format_: nil, prompt_cache_breakpoint: nil, type: :input_audio)
        #   Audio in a user message or tool result, supplied as a base64 data URL. The
        #   complete clip must be at most 20 minutes and its data URL at most 50 MiB,
        #   including the prefix and base64 payload. Remote URLs are not supported.
        #   Container formats may omit `format`; raw PCM requires it.
        #
        #   @param audio_url [String]
        #     A base64-encoded audio file in a data URL. Remote URLs are not supported.
        #
        #   @param format_ [OpenAI::Models::Beta::BetaResponseInputAudioFormat::BetaEncodedAudioFormatParam, OpenAI::Models::Beta::BetaResponseInputAudioFormat::BetaRawAudioFormatParam]
        #     Audio format. For WAV, MP3, M4A, WebM, and Ogg, omit `sample_rate`. For raw PCM,
        #     use `audio/pcm` with an integer `sample_rate` from 8,000 to 48,000 Hz. Raw PCM
        #     must be mono, signed 16-bit little-endian.
        #
        #   @param prompt_cache_breakpoint [OpenAI::Models::Beta::BetaResponseInputAudioURL::PromptCacheBreakpoint, nil]
        #     Marks the exact end of a reusable prompt prefix. When `ttl` is omitted, the
        #     breakpoint inherits the request's `prompt_cache_options.ttl`; the boundary is
        #     not rounded to a token block.
        #
        #   @param type [Symbol, :input_audio]
        #     The type of the input item. Always `input_audio`.

        # @see OpenAI::Models::Beta::BetaResponseInputAudioURL#prompt_cache_breakpoint
        class PromptCacheBreakpoint < OpenAI::Internal::Type::BaseModel
          # @!attribute mode
          #   The breakpoint mode. Always `explicit`.
          #
          #   @return [Symbol, :explicit]
          required :mode, const: :explicit

          # @!attribute ttl
          #   The minimum lifetime of this cache breakpoint. Defaults to the request TTL.
          #
          #   @return [Symbol, OpenAI::Models::Beta::BetaResponseInputAudioURL::PromptCacheBreakpoint::Ttl, nil]
          optional :ttl, enum: -> { OpenAI::Beta::BetaResponseInputAudioURL::PromptCacheBreakpoint::Ttl }

          # @!method initialize(ttl: nil, mode: :explicit)
          #   Marks the exact end of a reusable prompt prefix. When `ttl` is omitted, the
          #   breakpoint inherits the request's `prompt_cache_options.ttl`; the boundary is
          #   not rounded to a token block.
          #
          #   @param ttl [Symbol, OpenAI::Models::Beta::BetaResponseInputAudioURL::PromptCacheBreakpoint::Ttl]
          #     The minimum lifetime of this cache breakpoint. Defaults to the request TTL.
          #
          #   @param mode [Symbol, :explicit]
          #     The breakpoint mode. Always `explicit`.

          # The minimum lifetime of this cache breakpoint. Defaults to the request TTL.
          #
          # @see OpenAI::Models::Beta::BetaResponseInputAudioURL::PromptCacheBreakpoint#ttl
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

    BetaResponseInputAudioURL = Beta::BetaResponseInputAudioURL
  end
end
