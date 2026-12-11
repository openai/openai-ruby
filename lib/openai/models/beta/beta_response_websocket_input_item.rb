# frozen_string_literal: true

module OpenAI
  module Models
    module Beta
      # An input item for a response over WebSocket. Existing input items remain
      # accepted; user messages may also reference temporary content buffers.
      module BetaResponseWebsocketInputItem
        extend OpenAI::Internal::Type::Union

        variant -> { OpenAI::Beta::BetaResponseInputItem }

        # A user message with text, images, files, audio, video references, or temporary content buffers. Buffer references
        # are only accepted over WebSocket, in the content of a user message.
        variant -> { OpenAI::Beta::BetaResponseWebsocketUserMessage }

        # A request to return the source video's metadata.
        variant -> { OpenAI::Beta::BetaResponseVideoMetadataCallInput }

        # A request to read an interval of video. Only completed calls can be replayed.
        variant -> { OpenAI::Beta::BetaResponseVideoReadCallInput }

        # Source video metadata or a diagnostic from a server metadata call.
        variant -> { OpenAI::Beta::BetaResponseVideoMetadataCallOutputInput }

        # Media or a diagnostic supplied in response to a video read call.
        variant -> { OpenAI::Beta::BetaResponseVideoReadCallOutputInput }

        # @!method self.variants
        #   @return [Array(OpenAI::Models::Beta::BetaEasyInputMessage, OpenAI::Models::Beta::BetaResponseInputItem::Message, OpenAI::Models::Beta::BetaResponseOutputMessage, OpenAI::Models::Beta::BetaResponseFileSearchToolCall, OpenAI::Models::Beta::BetaResponseComputerToolCall, OpenAI::Models::Beta::BetaResponseInputItem::ComputerCallOutput, OpenAI::Models::Beta::BetaResponseFunctionWebSearch, OpenAI::Models::Beta::BetaResponseFunctionToolCall, OpenAI::Models::Beta::BetaResponseInputItem::FunctionCallOutput, OpenAI::Models::Beta::BetaResponseInputItem::AgentMessage, OpenAI::Models::Beta::BetaResponseInputItem::MultiAgentCall, OpenAI::Models::Beta::BetaResponseInputItem::MultiAgentCallOutput, OpenAI::Models::Beta::BetaResponseInputItem::ToolSearchCall, OpenAI::Models::Beta::BetaResponseToolSearchOutputItemParam, OpenAI::Models::Beta::BetaResponseInputItem::AdditionalTools, OpenAI::Models::Beta::BetaResponseConfigurationUpdateItemParam, OpenAI::Models::Beta::BetaResponseReasoningItem, OpenAI::Models::Beta::BetaResponseReasoningDeadlineParam, OpenAI::Models::Beta::BetaResponseCurrentTimeReminderParam, OpenAI::Models::Beta::BetaResponseClockCallParam, OpenAI::Models::Beta::BetaResponseClockCallOutputParam, OpenAI::Models::Beta::BetaResponseCompactionItemParam, OpenAI::Models::Beta::BetaResponseInputItem::ImageGenerationCall, OpenAI::Models::Beta::BetaResponseCodeInterpreterToolCall, OpenAI::Models::Beta::BetaResponseInputItem::LocalShellCall, OpenAI::Models::Beta::BetaResponseInputItem::LocalShellCallOutput, OpenAI::Models::Beta::BetaResponseInputItem::ShellCall, OpenAI::Models::Beta::BetaResponseInputItem::ShellCallOutput, OpenAI::Models::Beta::BetaResponseInputItem::ApplyPatchCall, OpenAI::Models::Beta::BetaResponseInputItem::ApplyPatchCallOutput, OpenAI::Models::Beta::BetaResponseInputItem::McpListTools, OpenAI::Models::Beta::BetaResponseInputItem::McpApprovalRequest, OpenAI::Models::Beta::BetaResponseInputItem::McpApprovalResponse, OpenAI::Models::Beta::BetaResponseInputItem::McpCall, OpenAI::Models::Beta::BetaResponseCustomToolCallOutput, OpenAI::Models::Beta::BetaResponseCustomToolCall, OpenAI::Models::Beta::BetaResponseInputItem::CompactionTrigger, OpenAI::Models::Beta::BetaResponseInputItem::ItemReference, OpenAI::Models::Beta::BetaResponseInputItem::Program, OpenAI::Models::Beta::BetaResponseInputItem::ProgramOutput, OpenAI::Models::Beta::BetaResponseWebsocketUserMessage, OpenAI::Models::Beta::BetaResponseVideoMetadataCallInput, OpenAI::Models::Beta::BetaResponseVideoReadCallInput, OpenAI::Models::Beta::BetaResponseVideoMetadataCallOutputInput, OpenAI::Models::Beta::BetaResponseVideoReadCallOutputInput)]
      end
    end

    BetaResponseWebsocketInputItem = Beta::BetaResponseWebsocketInputItem
  end
end
