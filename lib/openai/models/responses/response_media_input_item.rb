# frozen_string_literal: true

module OpenAI
  module Models
    module Responses
      # An input item for response creation or compaction, including user media, tool
      # audio, and replay of client or hosted video reads.
      module ResponseMediaInputItem
        extend OpenAI::Internal::Type::Union

        # A user message containing text, images, files, audio, or video references.
        # Each `input_audio` part requires exactly one source, either a base64 data
        # URL in `audio_url` or an uploaded file ID in `file_id`.
        variant -> { OpenAI::Responses::ResponseMediaUserMessage }

        variant -> { OpenAI::Responses::ResponseInputItem }

        # A request to return the source video's metadata.
        variant -> { OpenAI::Responses::ResponseVideoMetadataCallInput }

        # A request to read an interval of video. Only completed calls can be replayed.
        variant -> { OpenAI::Responses::ResponseVideoReadCallInput }

        # Source video metadata or a diagnostic from a server metadata call.
        variant -> { OpenAI::Responses::ResponseVideoMetadataCallOutputInput }

        # Media or a diagnostic supplied in response to a video read call.
        variant -> { OpenAI::Responses::ResponseVideoReadCallOutputInput }

        # @!method self.variants
        #   @return [Array(OpenAI::Models::Responses::ResponseMediaUserMessage, OpenAI::Models::Responses::EasyInputMessage, OpenAI::Models::Responses::ResponseInputItem::Message, OpenAI::Models::Responses::ResponseOutputMessage, OpenAI::Models::Responses::ResponseFileSearchToolCall, OpenAI::Models::Responses::ResponseComputerToolCall, OpenAI::Models::Responses::ResponseInputItem::ComputerCallOutput, OpenAI::Models::Responses::ResponseFunctionWebSearch, OpenAI::Models::Responses::ResponseFunctionToolCall, OpenAI::Models::Responses::ResponseInputItem::FunctionCallOutput, OpenAI::Models::Responses::ResponseInputItem::ToolSearchCall, OpenAI::Models::Responses::ResponseToolSearchOutputItemParam, OpenAI::Models::Responses::ResponseInputItem::AdditionalTools, OpenAI::Models::Responses::ResponseConfigurationUpdateItemParam, OpenAI::Models::Responses::ResponseReasoningItem, OpenAI::Models::Responses::ResponseReasoningDeadlineParam, OpenAI::Models::Responses::ResponseCurrentTimeReminderParam, OpenAI::Models::Responses::ResponseClockCallParam, OpenAI::Models::Responses::ResponseClockCallOutputParam, OpenAI::Models::Responses::ResponseCompactionItemParam, OpenAI::Models::Responses::ResponseInputItem::ImageGenerationCall, OpenAI::Models::Responses::ResponseCodeInterpreterToolCall, OpenAI::Models::Responses::ResponseInputItem::LocalShellCall, OpenAI::Models::Responses::ResponseInputItem::LocalShellCallOutput, OpenAI::Models::Responses::ResponseInputItem::ShellCall, OpenAI::Models::Responses::ResponseInputItem::ShellCallOutput, OpenAI::Models::Responses::ResponseInputItem::ApplyPatchCall, OpenAI::Models::Responses::ResponseInputItem::ApplyPatchCallOutput, OpenAI::Models::Responses::ResponseInputItem::McpListTools, OpenAI::Models::Responses::ResponseInputItem::McpApprovalRequest, OpenAI::Models::Responses::ResponseInputItem::McpApprovalResponse, OpenAI::Models::Responses::ResponseInputItem::McpCall, OpenAI::Models::Responses::ResponseCustomToolCallOutput, OpenAI::Models::Responses::ResponseCustomToolCall, OpenAI::Models::Responses::ResponseInputItem::CompactionTrigger, OpenAI::Models::Responses::ResponseInputItem::ItemReference, OpenAI::Models::Responses::ResponseInputItem::Program, OpenAI::Models::Responses::ResponseInputItem::ProgramOutput, OpenAI::Models::Responses::ResponseVideoMetadataCallInput, OpenAI::Models::Responses::ResponseVideoReadCallInput, OpenAI::Models::Responses::ResponseVideoMetadataCallOutputInput, OpenAI::Models::Responses::ResponseVideoReadCallOutputInput)]
      end
    end
  end
end
