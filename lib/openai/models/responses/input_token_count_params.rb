# frozen_string_literal: true

module OpenAI
  module Models
    module Responses
      # @see OpenAI::Resources::Responses::InputTokens#count
      class InputTokenCountParams < OpenAI::Internal::Type::BaseModel
        extend OpenAI::Internal::Type::RequestParameters::Converter
        include OpenAI::Internal::Type::RequestParameters

        # @!attribute access_programs
        #   Access-program settings to use when counting input tokens.
        #
        #   @return [OpenAI::Models::Responses::InputTokenCountParams::AccessPrograms, nil]
        optional :access_programs, -> { OpenAI::Responses::InputTokenCountParams::AccessPrograms }

        # @!attribute conversation
        #   The conversation that this response belongs to. Items from this conversation are
        #   prepended to `input_items` for this response request. Input items and output
        #   items from this response are automatically added to this conversation after this
        #   response completes.
        #
        #   @return [String, OpenAI::Models::Responses::ResponseConversationParam, nil]
        optional(
          :conversation,
          union: -> {
            OpenAI::Responses::InputTokenCountParams::Conversation
          },
          nil?: true
        )

        # @!attribute input
        #   The input items to count.
        #
        #   @return [String, Array<OpenAI::Models::Responses::EasyInputMessage, OpenAI::Models::Responses::ResponseInputItem::Message, OpenAI::Models::Responses::ResponseOutputMessage, OpenAI::Models::Responses::ResponseFileSearchToolCall, OpenAI::Models::Responses::ResponseComputerToolCall, OpenAI::Models::Responses::ResponseInputItem::ComputerCallOutput, OpenAI::Models::Responses::ResponseFunctionWebSearch, OpenAI::Models::Responses::ResponseFunctionToolCall, OpenAI::Models::Responses::ResponseInputItem::FunctionCallOutput, OpenAI::Models::Responses::ResponseInputItem::ToolSearchCall, OpenAI::Models::Responses::ResponseToolSearchOutputItemParam, OpenAI::Models::Responses::ResponseInputItem::AdditionalTools, OpenAI::Models::Responses::ResponseConfigurationUpdateItemParam, OpenAI::Models::Responses::ResponseReasoningItem, OpenAI::Models::Responses::ResponseReasoningDeadlineParam, OpenAI::Models::Responses::ResponseCurrentTimeReminderParam, OpenAI::Models::Responses::ResponseClockCallParam, OpenAI::Models::Responses::ResponseClockCallOutputParam, OpenAI::Models::Responses::ResponseCompactionItemParam, OpenAI::Models::Responses::ResponseInputItem::ImageGenerationCall, OpenAI::Models::Responses::ResponseCodeInterpreterToolCall, OpenAI::Models::Responses::ResponseInputItem::LocalShellCall, OpenAI::Models::Responses::ResponseInputItem::LocalShellCallOutput, OpenAI::Models::Responses::ResponseInputItem::ShellCall, OpenAI::Models::Responses::ResponseInputItem::ShellCallOutput, OpenAI::Models::Responses::ResponseInputItem::ApplyPatchCall, OpenAI::Models::Responses::ResponseInputItem::ApplyPatchCallOutput, OpenAI::Models::Responses::ResponseInputItem::McpListTools, OpenAI::Models::Responses::ResponseInputItem::McpApprovalRequest, OpenAI::Models::Responses::ResponseInputItem::McpApprovalResponse, OpenAI::Models::Responses::ResponseInputItem::McpCall, OpenAI::Models::Responses::ResponseCustomToolCallOutput, OpenAI::Models::Responses::ResponseCustomToolCall, OpenAI::Models::Responses::ResponseInputItem::CompactionTrigger, OpenAI::Models::Responses::ResponseInputItem::ItemReference, OpenAI::Models::Responses::ResponseInputItem::Program, OpenAI::Models::Responses::ResponseInputItem::ProgramOutput>, nil]
        optional :input, union: -> { OpenAI::Responses::InputTokenCountParams::Input }, nil?: true

        # @!attribute instructions
        #   A system (or developer) message inserted into the model's context. When used
        #   along with `previous_response_id`, the instructions from a previous response
        #   will not be carried over to the next response. This makes it simple to swap out
        #   system (or developer) messages in new responses.
        #
        #   @return [String, nil]
        optional :instructions, String, nil?: true

        # @!attribute model
        #   Use the same model ID as in your Responses request. OpenAI offers a wide range
        #   of models with different capabilities, performance characteristics, and price
        #   points. Refer to the
        #   [model guide](https://developers.openai.com/api/docs/models) to browse and
        #   compare available models.
        #
        #   @return [String, nil]
        optional :model, String, nil?: true

        # @!attribute parallel_tool_calls
        #   Whether to allow the model to run tool calls in parallel.
        #
        #   @return [Boolean, nil]
        optional :parallel_tool_calls, OpenAI::Internal::Type::Boolean, nil?: true

        # @!attribute personality
        #   A model-owned style preset to apply to this request. Omit this parameter to use
        #   the model's default style. Supported values may expand over time. Values must be
        #   at most 64 characters.
        #
        #   @return [String, Symbol, OpenAI::Models::Responses::InputTokenCountParams::Personality, nil]
        optional :personality, union: -> { OpenAI::Responses::InputTokenCountParams::Personality }

        # @!attribute previous_response_id
        #   The unique ID of the previous response to the model. Use this to create
        #   multi-turn conversations. Learn more about
        #   [conversation state](https://developers.openai.com/api/docs/guides/conversation-state).
        #   Cannot be used in conjunction with `conversation`.
        #
        #   @return [String, nil]
        optional :previous_response_id, String, nil?: true

        # @!attribute reasoning
        #   Configuration options for
        #   [reasoning models](https://developers.openai.com/api/docs/guides/reasoning).
        #
        #   @return [OpenAI::Models::Reasoning, nil]
        optional :reasoning, -> { OpenAI::Reasoning }, nil?: true

        # @!attribute text
        #   Configuration options for a text response from the model. Can be plain text or
        #   structured JSON data. Learn more:
        #
        #   - [Text inputs and outputs](https://developers.openai.com/api/docs/guides/text)
        #   - [Structured Outputs](https://developers.openai.com/api/docs/guides/structured-outputs)
        #
        #   @return [OpenAI::Models::Responses::InputTokenCountParams::Text, nil]
        optional :text, -> { OpenAI::Responses::InputTokenCountParams::Text }, nil?: true

        # @!attribute tool_choice
        #   Controls which tool the model should use, if any.
        #
        #   @return [Symbol, OpenAI::Models::Responses::ToolChoiceOptions, OpenAI::Models::Responses::ToolChoiceAllowed, OpenAI::Models::Responses::ToolChoiceTypes, OpenAI::Models::Responses::ToolChoiceFunction, OpenAI::Models::Responses::ToolChoiceMcp, OpenAI::Models::Responses::ToolChoiceCustom, OpenAI::Models::Responses::InputTokenCountParams::ToolChoice::SpecificProgrammaticToolCallingParam, OpenAI::Models::Responses::ToolChoiceApplyPatch, OpenAI::Models::Responses::ToolChoiceShell, nil]
        optional :tool_choice, union: -> { OpenAI::Responses::InputTokenCountParams::ToolChoice }, nil?: true

        # @!attribute tools
        #   An array of tools the model may call while generating a response. You can
        #   specify which tool to use by setting the `tool_choice` parameter.
        #
        #   @return [Array<OpenAI::Models::Responses::FunctionTool, OpenAI::Models::Responses::FileSearchTool, OpenAI::Models::Responses::ComputerTool, OpenAI::Models::Responses::ComputerUsePreviewTool, OpenAI::Models::Responses::Tool::Mcp, OpenAI::Models::Responses::Tool::CodeInterpreter, OpenAI::Models::Responses::ClockTool, OpenAI::Models::Responses::Tool::ProgrammaticToolCalling, OpenAI::Models::Responses::Tool::ImageGeneration, OpenAI::Models::Responses::Tool::LocalShell, OpenAI::Models::Responses::FunctionShellTool, OpenAI::Models::Responses::CustomTool, OpenAI::Models::Responses::NamespaceTool, OpenAI::Models::Responses::ToolSearchTool, OpenAI::Models::Responses::ApplyPatchTool, OpenAI::Models::Responses::WebSearchTool, OpenAI::Models::Responses::WebSearchPreviewTool>, nil]
        optional(
          :tools,
          -> { OpenAI::Internal::Type::ArrayOf[union: OpenAI::Responses::ResponseContextTool] },
          nil?: true
        )

        # @!attribute truncation
        #   @deprecated
        #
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
        #   @return [Symbol, OpenAI::Models::Responses::InputTokenCountParams::Truncation, nil]
        optional :truncation, enum: -> { OpenAI::Responses::InputTokenCountParams::Truncation }

        # @!method initialize(access_programs: nil, conversation: nil, input: nil, instructions: nil, model: nil, parallel_tool_calls: nil, personality: nil, previous_response_id: nil, reasoning: nil, text: nil, tool_choice: nil, tools: nil, truncation: nil, request_options: {})
        #   @param access_programs [OpenAI::Models::Responses::InputTokenCountParams::AccessPrograms]
        #     Access-program settings to use when counting input tokens.
        #
        #   @param conversation [String, OpenAI::Models::Responses::ResponseConversationParam, nil]
        #     The conversation that this response belongs to. Items from this conversation are
        #     prepended to `input_items` for this response request. Input items and output
        #     items from this response are automatically added to this conversation after this
        #     response completes.
        #
        #   @param input [String, Array<OpenAI::Models::Responses::EasyInputMessage, OpenAI::Models::Responses::ResponseInputItem::Message, OpenAI::Models::Responses::ResponseOutputMessage, OpenAI::Models::Responses::ResponseFileSearchToolCall, OpenAI::Models::Responses::ResponseComputerToolCall, OpenAI::Models::Responses::ResponseInputItem::ComputerCallOutput, OpenAI::Models::Responses::ResponseFunctionWebSearch, OpenAI::Models::Responses::ResponseFunctionToolCall, OpenAI::Models::Responses::ResponseInputItem::FunctionCallOutput, OpenAI::Models::Responses::ResponseInputItem::ToolSearchCall, OpenAI::Models::Responses::ResponseToolSearchOutputItemParam, OpenAI::Models::Responses::ResponseInputItem::AdditionalTools, OpenAI::Models::Responses::ResponseConfigurationUpdateItemParam, OpenAI::Models::Responses::ResponseReasoningItem, OpenAI::Models::Responses::ResponseReasoningDeadlineParam, OpenAI::Models::Responses::ResponseCurrentTimeReminderParam, OpenAI::Models::Responses::ResponseClockCallParam, OpenAI::Models::Responses::ResponseClockCallOutputParam, OpenAI::Models::Responses::ResponseCompactionItemParam, OpenAI::Models::Responses::ResponseInputItem::ImageGenerationCall, OpenAI::Models::Responses::ResponseCodeInterpreterToolCall, OpenAI::Models::Responses::ResponseInputItem::LocalShellCall, OpenAI::Models::Responses::ResponseInputItem::LocalShellCallOutput, OpenAI::Models::Responses::ResponseInputItem::ShellCall, OpenAI::Models::Responses::ResponseInputItem::ShellCallOutput, OpenAI::Models::Responses::ResponseInputItem::ApplyPatchCall, OpenAI::Models::Responses::ResponseInputItem::ApplyPatchCallOutput, OpenAI::Models::Responses::ResponseInputItem::McpListTools, OpenAI::Models::Responses::ResponseInputItem::McpApprovalRequest, OpenAI::Models::Responses::ResponseInputItem::McpApprovalResponse, OpenAI::Models::Responses::ResponseInputItem::McpCall, OpenAI::Models::Responses::ResponseCustomToolCallOutput, OpenAI::Models::Responses::ResponseCustomToolCall, OpenAI::Models::Responses::ResponseInputItem::CompactionTrigger, OpenAI::Models::Responses::ResponseInputItem::ItemReference, OpenAI::Models::Responses::ResponseInputItem::Program, OpenAI::Models::Responses::ResponseInputItem::ProgramOutput>, nil]
        #     The input items to count.
        #
        #   @param instructions [String, nil]
        #     A system (or developer) message inserted into the model's context. When used
        #     along with `previous_response_id`, the instructions from a previous response
        #     will not be carried over to the next response. This makes it simple to swap out
        #     system (or developer) messages in new responses.
        #
        #   @param model [String, nil]
        #     Use the same model ID as in your Responses request. OpenAI offers a wide range
        #     of models with different capabilities, performance characteristics, and price
        #     points. Refer to the
        #     [model guide](https://developers.openai.com/api/docs/models) to browse and
        #     compare available models.
        #
        #   @param parallel_tool_calls [Boolean, nil]
        #     Whether to allow the model to run tool calls in parallel.
        #
        #   @param personality [String, Symbol, OpenAI::Models::Responses::InputTokenCountParams::Personality]
        #     A model-owned style preset to apply to this request. Omit this parameter to use
        #     the model's default style. Supported values may expand over time. Values must be
        #     at most 64 characters.
        #
        #   @param previous_response_id [String, nil]
        #     The unique ID of the previous response to the model. Use this to create
        #     multi-turn conversations. Learn more about
        #     [conversation state](https://developers.openai.com/api/docs/guides/conversation-state).
        #     Cannot be used in conjunction with `conversation`.
        #
        #   @param reasoning [OpenAI::Models::Reasoning, nil]
        #     Configuration options for
        #     [reasoning models](https://developers.openai.com/api/docs/guides/reasoning).
        #
        #   @param text [OpenAI::Models::Responses::InputTokenCountParams::Text, nil]
        #     Configuration options for a text response from the model. Can be plain text or
        #     structured JSON data. Learn more:
        #
        #     - [Text inputs and outputs](https://developers.openai.com/api/docs/guides/text)
        #     - [Structured Outputs](https://developers.openai.com/api/docs/guides/structured-outputs)
        #
        #   @param tool_choice [Symbol, OpenAI::Models::Responses::ToolChoiceOptions, OpenAI::Models::Responses::ToolChoiceAllowed, OpenAI::Models::Responses::ToolChoiceTypes, OpenAI::Models::Responses::ToolChoiceFunction, OpenAI::Models::Responses::ToolChoiceMcp, OpenAI::Models::Responses::ToolChoiceCustom, OpenAI::Models::Responses::InputTokenCountParams::ToolChoice::SpecificProgrammaticToolCallingParam, OpenAI::Models::Responses::ToolChoiceApplyPatch, OpenAI::Models::Responses::ToolChoiceShell, nil]
        #     Controls which tool the model should use, if any.
        #
        #   @param tools [Array<OpenAI::Models::Responses::FunctionTool, OpenAI::Models::Responses::FileSearchTool, OpenAI::Models::Responses::ComputerTool, OpenAI::Models::Responses::ComputerUsePreviewTool, OpenAI::Models::Responses::Tool::Mcp, OpenAI::Models::Responses::Tool::CodeInterpreter, OpenAI::Models::Responses::ClockTool, OpenAI::Models::Responses::Tool::ProgrammaticToolCalling, OpenAI::Models::Responses::Tool::ImageGeneration, OpenAI::Models::Responses::Tool::LocalShell, OpenAI::Models::Responses::FunctionShellTool, OpenAI::Models::Responses::CustomTool, OpenAI::Models::Responses::NamespaceTool, OpenAI::Models::Responses::ToolSearchTool, OpenAI::Models::Responses::ApplyPatchTool, OpenAI::Models::Responses::WebSearchTool, OpenAI::Models::Responses::WebSearchPreviewTool>, nil]
        #     An array of tools the model may call while generating a response. You can
        #     specify which tool to use by setting the `tool_choice` parameter.
        #
        #   @param truncation [Symbol, OpenAI::Models::Responses::InputTokenCountParams::Truncation]
        #     The truncation strategy to use for the model response.
        #
        #     - `auto`: If the input to this Response exceeds the model's context window size,
        #       the model will truncate the response to fit the context window by dropping
        #       items from the beginning of the conversation. On some models, trimming can
        #       begin earlier because the API subtracts the model's maximum output allowance
        #       from its input limit before counting tokens.
        #     - `disabled` (default): If the input size will exceed the context window size
        #       for a model, the request will fail with a 400 error.
        #
        #   @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}]

        class AccessPrograms < OpenAI::Internal::Type::BaseModel
          # @!attribute cyber
          #   The Cyber mode to use when counting input tokens. Use the same mode as your
          #   generation request. Supported values are `standard`, `daybreak_blue`, and
          #   `daybreak_red`. If omitted, counting uses Standard and does not automatically
          #   select a Daybreak mode from the model or workspace access. Selecting a mode for
          #   counting does not authorize generation or grant access to that mode. A
          #   generation request independently applies its model and access requirements.
          #
          #   @return [Symbol, OpenAI::Models::Responses::InputTokenCountParams::AccessPrograms::Cyber, nil]
          optional :cyber, enum: -> { OpenAI::Responses::InputTokenCountParams::AccessPrograms::Cyber }

          # @!method initialize(cyber: nil)
          #   Access-program settings to use when counting input tokens.
          #
          #   @param cyber [Symbol, OpenAI::Models::Responses::InputTokenCountParams::AccessPrograms::Cyber]
          #     The Cyber mode to use when counting input tokens. Use the same mode as your
          #     generation request. Supported values are `standard`, `daybreak_blue`, and
          #     `daybreak_red`. If omitted, counting uses Standard and does not automatically
          #     select a Daybreak mode from the model or workspace access. Selecting a mode for
          #     counting does not authorize generation or grant access to that mode. A
          #     generation request independently applies its model and access requirements.

          # The Cyber mode to use when counting input tokens. Use the same mode as your
          # generation request. Supported values are `standard`, `daybreak_blue`, and
          # `daybreak_red`. If omitted, counting uses Standard and does not automatically
          # select a Daybreak mode from the model or workspace access. Selecting a mode for
          # counting does not authorize generation or grant access to that mode. A
          # generation request independently applies its model and access requirements.
          #
          # @see OpenAI::Models::Responses::InputTokenCountParams::AccessPrograms#cyber
          module Cyber
            extend OpenAI::Internal::Type::Enum

            STANDARD = :standard
            DAYBREAK_BLUE = :daybreak_blue
            DAYBREAK_RED = :daybreak_red

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        # The conversation that this response belongs to. Items from this conversation are
        # prepended to `input_items` for this response request. Input items and output
        # items from this response are automatically added to this conversation after this
        # response completes.
        module Conversation
          extend OpenAI::Internal::Type::Union

          # The unique ID of the conversation.
          variant String

          # The conversation that this response belongs to.
          variant -> { OpenAI::Responses::ResponseConversationParam }

          # @!method self.variants
          #   @return [Array(String, OpenAI::Models::Responses::ResponseConversationParam)]
        end

        # The input items to count.
        module Input
          extend OpenAI::Internal::Type::Union

          # A text input to the model, equivalent to a text input with the `user` role.
          variant String

          # A list of one or many input items to the model, containing different content types.
          variant -> { OpenAI::Models::Responses::InputTokenCountParams::Input::ResponseInputItemArray }

          # @!method self.variants
          #   @return [Array(String, Array<OpenAI::Models::Responses::EasyInputMessage, OpenAI::Models::Responses::ResponseInputItem::Message, OpenAI::Models::Responses::ResponseOutputMessage, OpenAI::Models::Responses::ResponseFileSearchToolCall, OpenAI::Models::Responses::ResponseComputerToolCall, OpenAI::Models::Responses::ResponseInputItem::ComputerCallOutput, OpenAI::Models::Responses::ResponseFunctionWebSearch, OpenAI::Models::Responses::ResponseFunctionToolCall, OpenAI::Models::Responses::ResponseInputItem::FunctionCallOutput, OpenAI::Models::Responses::ResponseInputItem::ToolSearchCall, OpenAI::Models::Responses::ResponseToolSearchOutputItemParam, OpenAI::Models::Responses::ResponseInputItem::AdditionalTools, OpenAI::Models::Responses::ResponseConfigurationUpdateItemParam, OpenAI::Models::Responses::ResponseReasoningItem, OpenAI::Models::Responses::ResponseReasoningDeadlineParam, OpenAI::Models::Responses::ResponseCurrentTimeReminderParam, OpenAI::Models::Responses::ResponseClockCallParam, OpenAI::Models::Responses::ResponseClockCallOutputParam, OpenAI::Models::Responses::ResponseCompactionItemParam, OpenAI::Models::Responses::ResponseInputItem::ImageGenerationCall, OpenAI::Models::Responses::ResponseCodeInterpreterToolCall, OpenAI::Models::Responses::ResponseInputItem::LocalShellCall, OpenAI::Models::Responses::ResponseInputItem::LocalShellCallOutput, OpenAI::Models::Responses::ResponseInputItem::ShellCall, OpenAI::Models::Responses::ResponseInputItem::ShellCallOutput, OpenAI::Models::Responses::ResponseInputItem::ApplyPatchCall, OpenAI::Models::Responses::ResponseInputItem::ApplyPatchCallOutput, OpenAI::Models::Responses::ResponseInputItem::McpListTools, OpenAI::Models::Responses::ResponseInputItem::McpApprovalRequest, OpenAI::Models::Responses::ResponseInputItem::McpApprovalResponse, OpenAI::Models::Responses::ResponseInputItem::McpCall, OpenAI::Models::Responses::ResponseCustomToolCallOutput, OpenAI::Models::Responses::ResponseCustomToolCall, OpenAI::Models::Responses::ResponseInputItem::CompactionTrigger, OpenAI::Models::Responses::ResponseInputItem::ItemReference, OpenAI::Models::Responses::ResponseInputItem::Program, OpenAI::Models::Responses::ResponseInputItem::ProgramOutput>)]

          # @type [OpenAI::Internal::Type::Converter]
          ResponseInputItemArray = OpenAI::Internal::Type::ArrayOf[union: -> { OpenAI::Responses::ResponseInputItem }]
        end

        # A model-owned style preset to apply to this request. Omit this parameter to use
        # the model's default style. Supported values may expand over time. Values must be
        # at most 64 characters.
        module Personality
          extend OpenAI::Internal::Type::Union

          variant String

          variant const: -> { OpenAI::Models::Responses::InputTokenCountParams::Personality::FRIENDLY }

          variant const: -> { OpenAI::Models::Responses::InputTokenCountParams::Personality::PRAGMATIC }

          # @!method self.variants
          #   @return [Array(String, Symbol)]

          define_sorbet_constant!(:Variants) do
            T.type_alias { T.any(String, OpenAI::Responses::InputTokenCountParams::Personality::TaggedSymbol) }
          end

          # @!group

          FRIENDLY = :friendly
          PRAGMATIC = :pragmatic

          # @!endgroup
        end

        class Text < OpenAI::Internal::Type::BaseModel
          # @!attribute format_
          #   An object specifying the format that the model must output.
          #
          #   Configuring `{ "type": "json_schema" }` enables Structured Outputs, which
          #   ensures the model will match your supplied JSON schema. Learn more in the
          #   [Structured Outputs guide](https://developers.openai.com/api/docs/guides/structured-outputs).
          #
          #   The default format is `{ "type": "text" }` with no additional options.
          #
          #   Setting to `{ "type": "json_object" }` enables the older JSON mode, which
          #   ensures the message the model generates is valid JSON. Using `json_schema` is
          #   preferred for models that support it.
          #
          #   @return [OpenAI::Models::ResponseFormatText, OpenAI::Models::Responses::ResponseFormatTextJSONSchemaConfig, OpenAI::Models::ResponseFormatJSONObject, nil]
          optional :format_, union: -> { OpenAI::Responses::ResponseFormatTextConfig }, api_name: :format

          # @!attribute verbosity
          #   Constrains the verbosity of the model's response. Lower values will result in
          #   more concise responses, while higher values will result in more verbose
          #   responses. Currently supported values are `low`, `medium`, and `high`. The
          #   default is `medium`.
          #
          #   @return [Symbol, OpenAI::Models::Responses::InputTokenCountParams::Text::Verbosity, nil]
          optional(
            :verbosity,
            enum: -> {
              OpenAI::Responses::InputTokenCountParams::Text::Verbosity
            },
            nil?: true
          )

          # @!method initialize(format_: nil, verbosity: nil)
          #   Configuration options for a text response from the model. Can be plain text or
          #   structured JSON data. Learn more:
          #
          #   - [Text inputs and outputs](https://developers.openai.com/api/docs/guides/text)
          #   - [Structured Outputs](https://developers.openai.com/api/docs/guides/structured-outputs)
          #
          #   @param format_ [OpenAI::Models::ResponseFormatText, OpenAI::Models::Responses::ResponseFormatTextJSONSchemaConfig, OpenAI::Models::ResponseFormatJSONObject]
          #     An object specifying the format that the model must output.
          #
          #     Configuring `{ "type": "json_schema" }` enables Structured Outputs, which
          #     ensures the model will match your supplied JSON schema. Learn more in the
          #     [Structured Outputs guide](https://developers.openai.com/api/docs/guides/structured-outputs).
          #
          #     The default format is `{ "type": "text" }` with no additional options.
          #
          #     Setting to `{ "type": "json_object" }` enables the older JSON mode, which
          #     ensures the message the model generates is valid JSON. Using `json_schema` is
          #     preferred for models that support it.
          #
          #   @param verbosity [Symbol, OpenAI::Models::Responses::InputTokenCountParams::Text::Verbosity, nil]
          #     Constrains the verbosity of the model's response. Lower values will result in
          #     more concise responses, while higher values will result in more verbose
          #     responses. Currently supported values are `low`, `medium`, and `high`. The
          #     default is `medium`.

          # Constrains the verbosity of the model's response. Lower values will result in
          # more concise responses, while higher values will result in more verbose
          # responses. Currently supported values are `low`, `medium`, and `high`. The
          # default is `medium`.
          #
          # @see OpenAI::Models::Responses::InputTokenCountParams::Text#verbosity
          module Verbosity
            extend OpenAI::Internal::Type::Enum

            LOW = :low
            MEDIUM = :medium
            HIGH = :high

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        # Controls which tool the model should use, if any.
        module ToolChoice
          extend OpenAI::Internal::Type::Union

          # Controls which (if any) tool is called by the model.
          #
          # `none` means the model will not call any tool and instead generates a message.
          #
          # `auto` means the model can pick between generating a message or calling one or
          # more tools.
          #
          # `required` means the model must call one or more tools.
          variant enum: -> { OpenAI::Responses::ToolChoiceOptions }

          # Constrains the tools available to the model to a pre-defined set.
          variant -> { OpenAI::Responses::ToolChoiceAllowed }

          # Indicates that the model should use a built-in tool to generate a response.
          # [Learn more about built-in tools](https://developers.openai.com/api/docs/guides/tools).
          variant -> { OpenAI::Responses::ToolChoiceTypes }

          # Use this option to force the model to call a specific function.
          variant -> { OpenAI::Responses::ToolChoiceFunction }

          # Use this option to force the model to call a specific tool on a remote MCP server.
          variant -> { OpenAI::Responses::ToolChoiceMcp }

          # Use this option to force the model to call a specific custom tool.
          variant -> { OpenAI::Responses::ToolChoiceCustom }

          variant -> { OpenAI::Responses::InputTokenCountParams::ToolChoice::SpecificProgrammaticToolCallingParam }

          # Forces the model to call the apply_patch tool when executing a tool call.
          variant -> { OpenAI::Responses::ToolChoiceApplyPatch }

          # Forces the model to call the shell tool when a tool call is required.
          variant -> { OpenAI::Responses::ToolChoiceShell }

          class SpecificProgrammaticToolCallingParam < OpenAI::Internal::Type::BaseModel
            # @!attribute type
            #   The tool to call. Always `programmatic_tool_calling`.
            #
            #   @return [Symbol, :programmatic_tool_calling]
            required :type, const: :programmatic_tool_calling

            # @!method initialize(type: :programmatic_tool_calling)
            #   @param type [Symbol, :programmatic_tool_calling]
            #     The tool to call. Always `programmatic_tool_calling`.
          end

          # @!method self.variants
          #   @return [Array(Symbol, OpenAI::Models::Responses::ToolChoiceOptions, OpenAI::Models::Responses::ToolChoiceAllowed, OpenAI::Models::Responses::ToolChoiceTypes, OpenAI::Models::Responses::ToolChoiceFunction, OpenAI::Models::Responses::ToolChoiceMcp, OpenAI::Models::Responses::ToolChoiceCustom, OpenAI::Models::Responses::InputTokenCountParams::ToolChoice::SpecificProgrammaticToolCallingParam, OpenAI::Models::Responses::ToolChoiceApplyPatch, OpenAI::Models::Responses::ToolChoiceShell)]
        end

        # @deprecated
        #
        # The truncation strategy to use for the model response.
        #
        # - `auto`: If the input to this Response exceeds the model's context window size,
        #   the model will truncate the response to fit the context window by dropping
        #   items from the beginning of the conversation. On some models, trimming can
        #   begin earlier because the API subtracts the model's maximum output allowance
        #   from its input limit before counting tokens.
        # - `disabled` (default): If the input size will exceed the context window size
        #   for a model, the request will fail with a 400 error.
        module Truncation
          extend OpenAI::Internal::Type::Enum

          AUTO = :auto
          DISABLED = :disabled

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end
    end
  end
end
