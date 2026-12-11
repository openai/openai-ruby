# frozen_string_literal: true

module OpenAI
  module Models
    module Responses
      class ResponseReturnedInputAudio < OpenAI::Internal::Type::BaseModel
        # @!attribute type
        #   The type of the input item. Always `input_audio`.
        #
        #   @return [Symbol, :input_audio]
        required :type, const: :input_audio

        # @!attribute audio_url
        #   The base64-encoded audio data URL.
        #
        #   @return [String, nil]
        optional :audio_url, String

        # @!attribute file_id
        #   The ID of the uploaded audio file.
        #
        #   @return [String, nil]
        optional :file_id, String

        # @!attribute format_
        #
        #   @return [OpenAI::Models::Responses::ResponseReturnedInputAudio::Format, nil]
        optional :format_, -> { OpenAI::Responses::ResponseReturnedInputAudio::Format }, api_name: :format

        # @!attribute prompt_cache_breakpoint
        #   Marks the exact end of a reusable prompt prefix. When `ttl` is omitted, the
        #   breakpoint inherits the request's `prompt_cache_options.ttl`; the boundary is
        #   not rounded to a token block.
        #
        #   @return [OpenAI::Models::Responses::ResponseReturnedInputAudio::PromptCacheBreakpoint, nil]
        optional(
          :prompt_cache_breakpoint,
          -> { OpenAI::Responses::ResponseReturnedInputAudio::PromptCacheBreakpoint }
        )

        # @!method initialize(audio_url: nil, file_id: nil, format_: nil, prompt_cache_breakpoint: nil, type: :input_audio)
        #   An audio input to the model.
        #
        #   @param audio_url [String]
        #     The base64-encoded audio data URL.
        #
        #   @param file_id [String]
        #     The ID of the uploaded audio file.
        #
        #   @param format_ [OpenAI::Models::Responses::ResponseReturnedInputAudio::Format]
        #
        #   @param prompt_cache_breakpoint [OpenAI::Models::Responses::ResponseReturnedInputAudio::PromptCacheBreakpoint]
        #     Marks the exact end of a reusable prompt prefix. When `ttl` is omitted, the
        #     breakpoint inherits the request's `prompt_cache_options.ttl`; the boundary is
        #     not rounded to a token block.
        #
        #   @param type [Symbol, :input_audio]
        #     The type of the input item. Always `input_audio`.

        # @see OpenAI::Models::Responses::ResponseReturnedInputAudio#format_
        class Format < OpenAI::Internal::Type::BaseModel
          # @!attribute type
          #   The source encoding, such as audio/pcm or audio/wav.
          #
          #   @return [String]
          required :type, String

          # @!attribute sample_rate
          #   The source sample rate in Hz for raw audio.
          #
          #   @return [Integer, nil]
          optional :sample_rate, Integer

          # @!method initialize(type:, sample_rate: nil)
          #   @param type [String]
          #     The source encoding, such as audio/pcm or audio/wav.
          #
          #   @param sample_rate [Integer]
          #     The source sample rate in Hz for raw audio.
        end

        # @see OpenAI::Models::Responses::ResponseReturnedInputAudio#prompt_cache_breakpoint
        class PromptCacheBreakpoint < OpenAI::Internal::Type::BaseModel
          # @!attribute mode
          #   The breakpoint mode. Always `explicit`.
          #
          #   @return [Symbol, :explicit]
          required :mode, const: :explicit

          # @!attribute ttl
          #   The minimum lifetime of this cache breakpoint. Defaults to the request TTL.
          #
          #   @return [Symbol, OpenAI::Models::Responses::ResponseReturnedInputAudio::PromptCacheBreakpoint::Ttl, nil]
          optional :ttl, enum: -> { OpenAI::Responses::ResponseReturnedInputAudio::PromptCacheBreakpoint::Ttl }

          # @!method initialize(ttl: nil, mode: :explicit)
          #   Marks the exact end of a reusable prompt prefix. When `ttl` is omitted, the
          #   breakpoint inherits the request's `prompt_cache_options.ttl`; the boundary is
          #   not rounded to a token block.
          #
          #   @param ttl [Symbol, OpenAI::Models::Responses::ResponseReturnedInputAudio::PromptCacheBreakpoint::Ttl]
          #     The minimum lifetime of this cache breakpoint. Defaults to the request TTL.
          #
          #   @param mode [Symbol, :explicit]
          #     The breakpoint mode. Always `explicit`.

          # The minimum lifetime of this cache breakpoint. Defaults to the request TTL.
          #
          # @see OpenAI::Models::Responses::ResponseReturnedInputAudio::PromptCacheBreakpoint#ttl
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
