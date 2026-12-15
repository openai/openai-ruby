# frozen_string_literal: true

module OpenAI
  module Models
    module Beta
      class BetaResponseReturnedVideoReference < OpenAI::Internal::Type::BaseModel
        # @!attribute execution
        #
        #   @return [Symbol, OpenAI::Models::Beta::BetaResponseReturnedVideoReference::Execution]
        required :execution, enum: -> { OpenAI::Beta::BetaResponseReturnedVideoReference::Execution }

        # @!attribute type
        #
        #   @return [Symbol, :input_video_reference]
        required :type, const: :input_video_reference

        # @!attribute file_id
        #   The uploaded file ID returned for server execution.
        #
        #   @return [String, nil]
        optional :file_id, String

        # @!attribute prompt_cache_breakpoint
        #   Marks the exact end of a reusable prompt prefix. When `ttl` is omitted, the
        #   breakpoint inherits the request's `prompt_cache_options.ttl`; the boundary is
        #   not rounded to a token block.
        #
        #   @return [OpenAI::Models::Beta::BetaResponseReturnedVideoReference::PromptCacheBreakpoint, nil]
        optional(
          :prompt_cache_breakpoint,
          -> { OpenAI::Beta::BetaResponseReturnedVideoReference::PromptCacheBreakpoint }
        )

        # @!attribute video_id
        #   The local identifier returned for client execution.
        #
        #   @return [String, nil]
        optional :video_id, String

        # @!method initialize(execution:, file_id: nil, prompt_cache_breakpoint: nil, video_id: nil, type: :input_video_reference)
        #   A stored video reference with its resolved execution mode and source ID.
        #
        #   @param execution [Symbol, OpenAI::Models::Beta::BetaResponseReturnedVideoReference::Execution]
        #
        #   @param file_id [String]
        #     The uploaded file ID returned for server execution.
        #
        #   @param prompt_cache_breakpoint [OpenAI::Models::Beta::BetaResponseReturnedVideoReference::PromptCacheBreakpoint]
        #     Marks the exact end of a reusable prompt prefix. When `ttl` is omitted, the
        #     breakpoint inherits the request's `prompt_cache_options.ttl`; the boundary is
        #     not rounded to a token block.
        #
        #   @param video_id [String]
        #     The local identifier returned for client execution.
        #
        #   @param type [Symbol, :input_video_reference]

        # @see OpenAI::Models::Beta::BetaResponseReturnedVideoReference#execution
        module Execution
          extend OpenAI::Internal::Type::Enum

          CLIENT = :client
          SERVER = :server

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # @see OpenAI::Models::Beta::BetaResponseReturnedVideoReference#prompt_cache_breakpoint
        class PromptCacheBreakpoint < OpenAI::Internal::Type::BaseModel
          # @!attribute mode
          #   The breakpoint mode. Always `explicit`.
          #
          #   @return [Symbol, :explicit]
          required :mode, const: :explicit

          # @!attribute ttl
          #   The minimum lifetime of this cache breakpoint. Defaults to the request TTL.
          #
          #   @return [Symbol, OpenAI::Models::Beta::BetaResponseReturnedVideoReference::PromptCacheBreakpoint::Ttl, nil]
          optional :ttl, enum: -> { OpenAI::Beta::BetaResponseReturnedVideoReference::PromptCacheBreakpoint::Ttl }

          # @!method initialize(ttl: nil, mode: :explicit)
          #   Marks the exact end of a reusable prompt prefix. When `ttl` is omitted, the
          #   breakpoint inherits the request's `prompt_cache_options.ttl`; the boundary is
          #   not rounded to a token block.
          #
          #   @param ttl [Symbol, OpenAI::Models::Beta::BetaResponseReturnedVideoReference::PromptCacheBreakpoint::Ttl]
          #     The minimum lifetime of this cache breakpoint. Defaults to the request TTL.
          #
          #   @param mode [Symbol, :explicit]
          #     The breakpoint mode. Always `explicit`.

          # The minimum lifetime of this cache breakpoint. Defaults to the request TTL.
          #
          # @see OpenAI::Models::Beta::BetaResponseReturnedVideoReference::PromptCacheBreakpoint#ttl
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

    BetaResponseReturnedVideoReference = Beta::BetaResponseReturnedVideoReference
  end
end
