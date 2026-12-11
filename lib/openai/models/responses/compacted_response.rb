# frozen_string_literal: true

module OpenAI
  module Models
    module Responses
      # @see OpenAI::Resources::Responses#compact
      class CompactedResponse < OpenAI::Internal::Type::BaseModel
        # @!attribute id
        #   The unique identifier for the compacted response.
        #
        #   @return [String]
        required :id, String

        # @!attribute created_at
        #   Unix timestamp (in seconds) when the compacted conversation was created.
        #
        #   @return [Integer]
        required :created_at, Integer

        # @!attribute object
        #   The object type. Always `response.compaction`.
        #
        #   @return [Symbol, :"response.compaction"]
        required :object, const: :"response.compaction"

        # @!attribute output
        #   The compacted history can include retained messages, tool calls, other output
        #   items, and compaction records. To continue the conversation, pass the entire
        #   array as input in its original order.
        #
        #   @return [Array<OpenAI::Models::Responses::ResponseInputMessageItem, OpenAI::Models::Responses::ResponseOutputMessage, OpenAI::Models::Responses::ResponseFileSearchToolCall, OpenAI::Models::Responses::ResponseComputerToolCall, OpenAI::Models::Responses::ResponseComputerToolCallOutputItem, OpenAI::Models::Responses::ResponseFunctionWebSearch, OpenAI::Models::Responses::ResponseFunctionToolCallItem, OpenAI::Models::Responses::ResponseFunctionToolCallOutputItem, OpenAI::Models::Responses::ResponseToolSearchCall, OpenAI::Models::Responses::ResponseToolSearchOutputItem, OpenAI::Models::Responses::ResponseItem::AdditionalTools, OpenAI::Models::Responses::ResponseConfigurationUpdateItem, OpenAI::Models::Responses::ResponseReasoningItem, OpenAI::Models::Responses::ResponseReasoningDeadline, OpenAI::Models::Responses::ResponseCurrentTimeReminder, OpenAI::Models::Responses::ResponseClockCall, OpenAI::Models::Responses::ResponseClockCallOutput, OpenAI::Models::Responses::ResponseItem::Program, OpenAI::Models::Responses::ResponseItem::ProgramOutput, OpenAI::Models::Responses::ResponseCompactionItem, OpenAI::Models::Responses::ResponseItem::ImageGenerationCall, OpenAI::Models::Responses::ResponseCodeInterpreterToolCall, OpenAI::Models::Responses::ResponseItem::LocalShellCall, OpenAI::Models::Responses::ResponseItem::LocalShellCallOutput, OpenAI::Models::Responses::ResponseFunctionShellToolCall, OpenAI::Models::Responses::ResponseFunctionShellToolCallOutput, OpenAI::Models::Responses::ResponseApplyPatchToolCall, OpenAI::Models::Responses::ResponseApplyPatchToolCallOutput, OpenAI::Models::Responses::ResponseItem::McpListTools, OpenAI::Models::Responses::ResponseItem::McpApprovalRequest, OpenAI::Models::Responses::ResponseItem::McpApprovalResponse, OpenAI::Models::Responses::ResponseItem::McpCall, OpenAI::Models::Responses::ResponseCustomToolCallItem, OpenAI::Models::Responses::ResponseCustomToolCallOutputItem, OpenAI::Models::Responses::ResponseVideoMetadataCall, OpenAI::Models::Responses::ResponseVideoReadCall, OpenAI::Models::Responses::ResponseVideoMetadataCallOutput, OpenAI::Models::Responses::ResponseVideoReadCallOutput>]
        required :output, -> { OpenAI::Internal::Type::ArrayOf[union: OpenAI::Responses::ResponseItem] }

        # @!attribute usage
        #   Token accounting for the compaction pass, including cached, reasoning, and total
        #   tokens.
        #
        #   @return [OpenAI::Models::Responses::ResponseUsage]
        required :usage, -> { OpenAI::Responses::ResponseUsage }

        # @!attribute image
        #
        #   @return [OpenAI::Models::Responses::CompactedResponse::Image, nil]
        optional :image, -> { OpenAI::Responses::CompactedResponse::Image }

        # @!attribute safety_identifier
        #   A stable identifier that was used for safety monitoring and abuse detection.
        #
        #   @return [String, nil]
        optional :safety_identifier, String, nil?: true

        # @!attribute service_tier
        #   The service tier used for compaction, when reported.
        #
        #   @return [String, nil]
        optional :service_tier, String

        # @!method initialize(id:, created_at:, output:, usage:, image: nil, safety_identifier: nil, service_tier: nil, object: :"response.compaction")
        #   @param id [String]
        #     The unique identifier for the compacted response.
        #
        #   @param created_at [Integer]
        #     Unix timestamp (in seconds) when the compacted conversation was created.
        #
        #   @param output [Array<OpenAI::Models::Responses::ResponseInputMessageItem, OpenAI::Models::Responses::ResponseOutputMessage, OpenAI::Models::Responses::ResponseFileSearchToolCall, OpenAI::Models::Responses::ResponseComputerToolCall, OpenAI::Models::Responses::ResponseComputerToolCallOutputItem, OpenAI::Models::Responses::ResponseFunctionWebSearch, OpenAI::Models::Responses::ResponseFunctionToolCallItem, OpenAI::Models::Responses::ResponseFunctionToolCallOutputItem, OpenAI::Models::Responses::ResponseToolSearchCall, OpenAI::Models::Responses::ResponseToolSearchOutputItem, OpenAI::Models::Responses::ResponseItem::AdditionalTools, OpenAI::Models::Responses::ResponseConfigurationUpdateItem, OpenAI::Models::Responses::ResponseReasoningItem, OpenAI::Models::Responses::ResponseReasoningDeadline, OpenAI::Models::Responses::ResponseCurrentTimeReminder, OpenAI::Models::Responses::ResponseClockCall, OpenAI::Models::Responses::ResponseClockCallOutput, OpenAI::Models::Responses::ResponseItem::Program, OpenAI::Models::Responses::ResponseItem::ProgramOutput, OpenAI::Models::Responses::ResponseCompactionItem, OpenAI::Models::Responses::ResponseItem::ImageGenerationCall, OpenAI::Models::Responses::ResponseCodeInterpreterToolCall, OpenAI::Models::Responses::ResponseItem::LocalShellCall, OpenAI::Models::Responses::ResponseItem::LocalShellCallOutput, OpenAI::Models::Responses::ResponseFunctionShellToolCall, OpenAI::Models::Responses::ResponseFunctionShellToolCallOutput, OpenAI::Models::Responses::ResponseApplyPatchToolCall, OpenAI::Models::Responses::ResponseApplyPatchToolCallOutput, OpenAI::Models::Responses::ResponseItem::McpListTools, OpenAI::Models::Responses::ResponseItem::McpApprovalRequest, OpenAI::Models::Responses::ResponseItem::McpApprovalResponse, OpenAI::Models::Responses::ResponseItem::McpCall, OpenAI::Models::Responses::ResponseCustomToolCallItem, OpenAI::Models::Responses::ResponseCustomToolCallOutputItem, OpenAI::Models::Responses::ResponseVideoMetadataCall, OpenAI::Models::Responses::ResponseVideoReadCall, OpenAI::Models::Responses::ResponseVideoMetadataCallOutput, OpenAI::Models::Responses::ResponseVideoReadCallOutput>]
        #     The compacted history can include retained messages, tool calls, other output
        #     items, and compaction records. To continue the conversation, pass the entire
        #     array as input in its original order.
        #
        #   @param usage [OpenAI::Models::Responses::ResponseUsage]
        #     Token accounting for the compaction pass, including cached, reasoning, and total
        #     tokens.
        #
        #   @param image [OpenAI::Models::Responses::CompactedResponse::Image]
        #
        #   @param safety_identifier [String, nil]
        #     A stable identifier that was used for safety monitoring and abuse detection.
        #
        #   @param service_tier [String]
        #     The service tier used for compaction, when reported.
        #
        #   @param object [Symbol, :"response.compaction"]
        #     The object type. Always `response.compaction`.

        # @see OpenAI::Models::Responses::CompactedResponse#image
        class Image < OpenAI::Internal::Type::BaseModel
          # @!attribute context_compression
          #   Effective image context optimization policy.
          #
          #   @return [Symbol, OpenAI::Models::Responses::CompactedResponse::Image::ContextCompression]
          required(
            :context_compression,
            enum: -> { OpenAI::Responses::CompactedResponse::Image::ContextCompression }
          )

          # @!method initialize(context_compression:)
          #   @param context_compression [Symbol, OpenAI::Models::Responses::CompactedResponse::Image::ContextCompression]
          #     Effective image context optimization policy.

          # Effective image context optimization policy.
          #
          # @see OpenAI::Models::Responses::CompactedResponse::Image#context_compression
          module ContextCompression
            extend OpenAI::Internal::Type::Enum

            ENABLED = :enabled
            DISABLED = :disabled

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end
      end
    end
  end
end
