# frozen_string_literal: true

module OpenAI
  module Models
    module Beta
      class BetaResponseHostedVideoReference < OpenAI::Internal::Type::BaseModel
        # @!attribute execution
        #
        #   @return [Symbol, :server]
        required :execution, const: :server

        # @!attribute file_id
        #   The ID of the uploaded video file, 1 to 64 UTF-8 bytes.
        #
        #   @return [String]
        required :file_id, String

        # @!attribute type
        #
        #   @return [Symbol, :input_video_reference]
        required :type, const: :input_video_reference

        # @!attribute prompt_cache_breakpoint
        #   Marks the end of the prompt prefix through this reference, before any reads.
        #
        #   @return [OpenAI::Models::Beta::BetaResponseHostedVideoReference::PromptCacheBreakpoint, nil]
        optional(
          :prompt_cache_breakpoint,
          -> { OpenAI::Beta::BetaResponseHostedVideoReference::PromptCacheBreakpoint },
          nil?: true
        )

        # @!method initialize(file_id:, prompt_cache_breakpoint: nil, execution: :server, type: :input_video_reference)
        #   An uploaded video the server reads through the Files API.
        #
        #   @param file_id [String]
        #     The ID of the uploaded video file, 1 to 64 UTF-8 bytes.
        #
        #   @param prompt_cache_breakpoint [OpenAI::Models::Beta::BetaResponseHostedVideoReference::PromptCacheBreakpoint, nil]
        #     Marks the end of the prompt prefix through this reference, before any reads.
        #
        #   @param execution [Symbol, :server]
        #
        #   @param type [Symbol, :input_video_reference]

        # @see OpenAI::Models::Beta::BetaResponseHostedVideoReference#prompt_cache_breakpoint
        class PromptCacheBreakpoint < OpenAI::Internal::Type::BaseModel
          # @!attribute mode
          #   The breakpoint mode. Always `explicit`.
          #
          #   @return [Symbol, :explicit]
          required :mode, const: :explicit

          # @!attribute ttl
          #   The minimum lifetime of this cache breakpoint. Defaults to the request TTL.
          #
          #   @return [Symbol, OpenAI::Models::Beta::BetaResponseHostedVideoReference::PromptCacheBreakpoint::Ttl, nil]
          optional :ttl, enum: -> { OpenAI::Beta::BetaResponseHostedVideoReference::PromptCacheBreakpoint::Ttl }

          # @!method initialize(ttl: nil, mode: :explicit)
          #   Marks the end of the prompt prefix through this reference, before any reads.
          #
          #   @param ttl [Symbol, OpenAI::Models::Beta::BetaResponseHostedVideoReference::PromptCacheBreakpoint::Ttl]
          #     The minimum lifetime of this cache breakpoint. Defaults to the request TTL.
          #
          #   @param mode [Symbol, :explicit]
          #     The breakpoint mode. Always `explicit`.

          # The minimum lifetime of this cache breakpoint. Defaults to the request TTL.
          #
          # @see OpenAI::Models::Beta::BetaResponseHostedVideoReference::PromptCacheBreakpoint#ttl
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

    BetaResponseHostedVideoReference = Beta::BetaResponseHostedVideoReference
  end
end
