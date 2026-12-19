# frozen_string_literal: true

module OpenAI
  module Resources
    class Responses
      # Create and manage model responses.
      class InputTokens
        # Returns input token counts of the request.
        #
        # Returns an object with `object` set to `response.input_tokens` and an
        # `input_tokens` count.
        #
        # @overload count(access_programs: nil, conversation: nil, input: nil, instructions: nil, model: nil, parallel_tool_calls: nil, personality: nil, previous_response_id: nil, reasoning: nil, text: nil, tool_choice: nil, tools: nil, truncation: nil, request_options: {})
        #
        # @param access_programs [OpenAI::Models::Responses::InputTokenCountParams::AccessPrograms]
        #   Access-program settings to use when counting input tokens.
        #
        # @param conversation [String, OpenAI::Models::Responses::ResponseConversationParam, nil]
        #   The conversation that this response belongs to. Items from this conversation are
        #   prepended to `input_items` for this response request. Input items and output
        #   items from this response are automatically added to this conversation after this
        #   response completes.
        #
        # @param input [String, Array<OpenAI::Models::Responses::EasyInputMessage, OpenAI::Models::Responses::ResponseInputItem::Message, OpenAI::Models::Responses::ResponseOutputMessage, OpenAI::Models::Responses::ResponseFileSearchToolCall, OpenAI::Models::Responses::ResponseComputerToolCall, OpenAI::Models::Responses::ResponseInputItem::ComputerCallOutput, OpenAI::Models::Responses::ResponseFunctionWebSearch, OpenAI::Models::Responses::ResponseFunctionToolCall, OpenAI::Models::Responses::ResponseInputItem::FunctionCallOutput, OpenAI::Models::Responses::ResponseInputItem::ToolSearchCall, OpenAI::Models::Responses::ResponseToolSearchOutputItemParam, OpenAI::Models::Responses::ResponseInputItem::AdditionalTools, OpenAI::Models::Responses::ResponseConfigurationUpdateItemParam, OpenAI::Models::Responses::ResponseReasoningItem, OpenAI::Models::Responses::ResponseReasoningDeadlineParam, OpenAI::Models::Responses::ResponseCurrentTimeReminderParam, OpenAI::Models::Responses::ResponseClockCallParam, OpenAI::Models::Responses::ResponseClockCallOutputParam, OpenAI::Models::Responses::ResponseCompactionItemParam, OpenAI::Models::Responses::ResponseInputItem::ImageGenerationCall, OpenAI::Models::Responses::ResponseCodeInterpreterToolCall, OpenAI::Models::Responses::ResponseInputItem::LocalShellCall, OpenAI::Models::Responses::ResponseInputItem::LocalShellCallOutput, OpenAI::Models::Responses::ResponseInputItem::ShellCall, OpenAI::Models::Responses::ResponseInputItem::ShellCallOutput, OpenAI::Models::Responses::ResponseInputItem::ApplyPatchCall, OpenAI::Models::Responses::ResponseInputItem::ApplyPatchCallOutput, OpenAI::Models::Responses::ResponseInputItem::McpListTools, OpenAI::Models::Responses::ResponseInputItem::McpApprovalRequest, OpenAI::Models::Responses::ResponseInputItem::McpApprovalResponse, OpenAI::Models::Responses::ResponseInputItem::McpCall, OpenAI::Models::Responses::ResponseCustomToolCallOutput, OpenAI::Models::Responses::ResponseCustomToolCall, OpenAI::Models::Responses::ResponseInputItem::CompactionTrigger, OpenAI::Models::Responses::ResponseInputItem::ItemReference, OpenAI::Models::Responses::ResponseInputItem::Program, OpenAI::Models::Responses::ResponseInputItem::ProgramOutput>, nil]
        #   The input items to count.
        #
        # @param instructions [String, nil]
        #   A system (or developer) message inserted into the model's context. When used
        #   along with `previous_response_id`, the instructions from a previous response
        #   will not be carried over to the next response. This makes it simple to swap out
        #   system (or developer) messages in new responses.
        #
        # @param model [String, nil]
        #   Use the same model ID as in your Responses request. OpenAI offers a wide range
        #   of models with different capabilities, performance characteristics, and price
        #   points. Refer to the
        #   [model guide](https://developers.openai.com/api/docs/models) to browse and
        #   compare available models.
        #
        # @param parallel_tool_calls [Boolean, nil]
        #   Whether to allow the model to run tool calls in parallel.
        #
        # @param personality [String, Symbol, OpenAI::Models::Responses::InputTokenCountParams::Personality]
        #   A model-owned style preset to apply to this request. Omit this parameter to use
        #   the model's default style. Supported values may expand over time. Values must be
        #   at most 64 characters.
        #
        # @param previous_response_id [String, nil]
        #   The unique ID of the previous response to the model. Use this to create
        #   multi-turn conversations. Learn more about
        #   [conversation state](https://developers.openai.com/api/docs/guides/conversation-state).
        #   Cannot be used in conjunction with `conversation`.
        #
        # @param reasoning [OpenAI::Models::Reasoning, nil]
        #   Configuration options for
        #   [reasoning models](https://developers.openai.com/api/docs/guides/reasoning).
        #
        # @param text [OpenAI::Models::Responses::InputTokenCountParams::Text, nil]
        #   Configuration options for a text response from the model. Can be plain text or
        #   structured JSON data. Learn more:
        #
        #   - [Text inputs and outputs](https://developers.openai.com/api/docs/guides/text)
        #   - [Structured Outputs](https://developers.openai.com/api/docs/guides/structured-outputs)
        #
        # @param tool_choice [Symbol, OpenAI::Models::Responses::ToolChoiceOptions, OpenAI::Models::Responses::ToolChoiceAllowed, OpenAI::Models::Responses::ToolChoiceTypes, OpenAI::Models::Responses::ToolChoiceFunction, OpenAI::Models::Responses::ToolChoiceMcp, OpenAI::Models::Responses::ToolChoiceCustom, OpenAI::Models::Responses::InputTokenCountParams::ToolChoice::SpecificProgrammaticToolCallingParam, OpenAI::Models::Responses::ToolChoiceApplyPatch, OpenAI::Models::Responses::ToolChoiceShell, nil]
        #   Controls which tool the model should use, if any.
        #
        # @param tools [Array<OpenAI::Models::Responses::FunctionTool, OpenAI::Models::Responses::FileSearchTool, OpenAI::Models::Responses::ComputerTool, OpenAI::Models::Responses::ComputerUsePreviewTool, OpenAI::Models::Responses::Tool::Mcp, OpenAI::Models::Responses::Tool::CodeInterpreter, OpenAI::Models::Responses::ClockTool, OpenAI::Models::Responses::Tool::ProgrammaticToolCalling, OpenAI::Models::Responses::Tool::ImageGeneration, OpenAI::Models::Responses::Tool::LocalShell, OpenAI::Models::Responses::FunctionShellTool, OpenAI::Models::Responses::CustomTool, OpenAI::Models::Responses::NamespaceTool, OpenAI::Models::Responses::ToolSearchTool, OpenAI::Models::Responses::ApplyPatchTool, OpenAI::Models::Responses::WebSearchTool, OpenAI::Models::Responses::WebSearchPreviewTool>, nil]
        #   An array of tools the model may call while generating a response. You can
        #   specify which tool to use by setting the `tool_choice` parameter.
        #
        # @param truncation [Symbol, OpenAI::Models::Responses::InputTokenCountParams::Truncation]
        #   The truncation strategy to use for the model response.
        #
        #   - `auto`: If the input to this Response exceeds the model's context window size,
        #     the model will truncate the response to fit the context window by dropping
        #     items from the beginning of the conversation. On some models, trimming can
        #     begin earlier because the API subtracts the model's maximum output allowance
        #     from its input limit before counting tokens.
        #   - `disabled` (default): If the input size will exceed the context window size
        #     for a model, the request will fail with a 400 error.
        #
        # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [OpenAI::Models::Responses::InputTokenCountResponse]
        #
        # @see OpenAI::Models::Responses::InputTokenCountParams
        def count(params = {})
          parsed, options = OpenAI::Responses::InputTokenCountParams.dump_request(params)
          @client.request(
            method: :post,
            path: "responses/input_tokens",
            body: parsed,
            model: OpenAI::Models::Responses::InputTokenCountResponse,
            security: {bearer_auth: true},
            options: options
          )
        end

        # @api private
        #
        # @param client [OpenAI::Client]
        def initialize(client:)
          @client = client
        end
      end
    end
  end
end
