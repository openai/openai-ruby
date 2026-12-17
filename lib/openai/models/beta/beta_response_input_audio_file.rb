# frozen_string_literal: true

module OpenAI
  module Models
    module Beta
      class BetaResponseInputAudioFile < OpenAI::Internal::Type::BaseModel
        # @!attribute file_id
        #   The ID of an uploaded audio file.
        #
        #   @return [String]
        required :file_id, String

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
        #   @return [OpenAI::Models::Beta::BetaResponseInputAudioFile::PromptCacheBreakpoint, nil]
        optional(
          :prompt_cache_breakpoint,
          -> { OpenAI::Beta::BetaResponseInputAudioFile::PromptCacheBreakpoint },
          nil?: true
        )

        # @!method initialize(file_id:, format_: nil, prompt_cache_breakpoint: nil, type: :input_audio)
        #   Audio in a user message or tool result, supplied through the Files API. The
        #   uploaded file must be at most 100 MiB and the complete clip at most 20 minutes.
        #   Use a .wav, .mp3, .m4a, .webm, .ogg, or .pcm filename extension. Container
        #   formats may omit `format`; raw PCM requires it.
        #
        #   @param file_id [String]
        #     The ID of an uploaded audio file.
        #
        #   @param format_ [OpenAI::Models::Beta::BetaResponseInputAudioFormat::BetaEncodedAudioFormatParam, OpenAI::Models::Beta::BetaResponseInputAudioFormat::BetaRawAudioFormatParam]
        #     Audio format. For WAV, MP3, M4A, WebM, and Ogg, omit `sample_rate`. For raw PCM,
        #     use `audio/pcm` with an integer `sample_rate` from 8,000 to 48,000 Hz. Raw PCM
        #     must be mono, signed 16-bit little-endian.
        #
        #   @param prompt_cache_breakpoint [OpenAI::Models::Beta::BetaResponseInputAudioFile::PromptCacheBreakpoint, nil]
        #     Marks the exact end of a reusable prompt prefix. When `ttl` is omitted, the
        #     breakpoint inherits the request's `prompt_cache_options.ttl`; the boundary is
        #     not rounded to a token block.
        #
        #   @param type [Symbol, :input_audio]
        #     The type of the input item. Always `input_audio`.

        # @see OpenAI::Models::Beta::BetaResponseInputAudioFile#prompt_cache_breakpoint
        class PromptCacheBreakpoint < OpenAI::Internal::Type::BaseModel
          # @!attribute mode
          #   The breakpoint mode. Always `explicit`.
          #
          #   @return [Symbol, :explicit]
          required :mode, const: :explicit

          # @!attribute ttl
          #   The minimum lifetime of this cache breakpoint. Defaults to the request TTL.
          #
          #   @return [Symbol, OpenAI::Models::Beta::BetaResponseInputAudioFile::PromptCacheBreakpoint::Ttl, nil]
          optional :ttl, enum: -> { OpenAI::Beta::BetaResponseInputAudioFile::PromptCacheBreakpoint::Ttl }

          # @!method initialize(ttl: nil, mode: :explicit)
          #   Marks the exact end of a reusable prompt prefix. When `ttl` is omitted, the
          #   breakpoint inherits the request's `prompt_cache_options.ttl`; the boundary is
          #   not rounded to a token block.
          #
          #   @param ttl [Symbol, OpenAI::Models::Beta::BetaResponseInputAudioFile::PromptCacheBreakpoint::Ttl]
          #     The minimum lifetime of this cache breakpoint. Defaults to the request TTL.
          #
          #   @param mode [Symbol, :explicit]
          #     The breakpoint mode. Always `explicit`.

          # The minimum lifetime of this cache breakpoint. Defaults to the request TTL.
          #
          # @see OpenAI::Models::Beta::BetaResponseInputAudioFile::PromptCacheBreakpoint#ttl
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

    BetaResponseInputAudioFile = Beta::BetaResponseInputAudioFile
  end
end
