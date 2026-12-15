# frozen_string_literal: true

module OpenAI
  module Models
    module Beta
      class BetaResponseClientVideoReference < OpenAI::Internal::Type::BaseModel
        # @!attribute execution
        #
        #   @return [Symbol, :client]
        required :execution, const: :client

        # @!attribute type
        #
        #   @return [Symbol, :input_video_reference]
        required :type, const: :input_video_reference

        # @!attribute video_id
        #   The client video ID, 1 to 64 UTF-8 bytes.
        #
        #   @return [String]
        required :video_id, String

        # @!attribute prompt_cache_breakpoint
        #   Marks the end of the prompt prefix through this reference, before any reads.
        #
        #   @return [OpenAI::Models::Beta::BetaResponseClientVideoReference::PromptCacheBreakpoint, nil]
        optional(
          :prompt_cache_breakpoint,
          -> { OpenAI::Beta::BetaResponseClientVideoReference::PromptCacheBreakpoint },
          nil?: true
        )

        # @!method initialize(video_id:, prompt_cache_breakpoint: nil, execution: :client, type: :input_video_reference)
        #   A video the client reads locally.
        #
        #   @param video_id [String]
        #     The client video ID, 1 to 64 UTF-8 bytes.
        #
        #   @param prompt_cache_breakpoint [OpenAI::Models::Beta::BetaResponseClientVideoReference::PromptCacheBreakpoint, nil]
        #     Marks the end of the prompt prefix through this reference, before any reads.
        #
        #   @param execution [Symbol, :client]
        #
        #   @param type [Symbol, :input_video_reference]

        # @see OpenAI::Models::Beta::BetaResponseClientVideoReference#prompt_cache_breakpoint
        class PromptCacheBreakpoint < OpenAI::Internal::Type::BaseModel
          # @!attribute mode
          #   The breakpoint mode. Always `explicit`.
          #
          #   @return [Symbol, :explicit]
          required :mode, const: :explicit

          # @!attribute ttl
          #   The minimum lifetime of this cache breakpoint. Defaults to the request TTL.
          #
          #   @return [Symbol, OpenAI::Models::Beta::BetaResponseClientVideoReference::PromptCacheBreakpoint::Ttl, nil]
          optional :ttl, enum: -> { OpenAI::Beta::BetaResponseClientVideoReference::PromptCacheBreakpoint::Ttl }

          # @!method initialize(ttl: nil, mode: :explicit)
          #   Marks the end of the prompt prefix through this reference, before any reads.
          #
          #   @param ttl [Symbol, OpenAI::Models::Beta::BetaResponseClientVideoReference::PromptCacheBreakpoint::Ttl]
          #     The minimum lifetime of this cache breakpoint. Defaults to the request TTL.
          #
          #   @param mode [Symbol, :explicit]
          #     The breakpoint mode. Always `explicit`.

          # The minimum lifetime of this cache breakpoint. Defaults to the request TTL.
          #
          # @see OpenAI::Models::Beta::BetaResponseClientVideoReference::PromptCacheBreakpoint#ttl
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

    BetaResponseClientVideoReference = Beta::BetaResponseClientVideoReference
  end
end
