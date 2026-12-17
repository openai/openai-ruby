# frozen_string_literal: true

module OpenAI
  module Models
    module Responses
      # A tool that can be used to generate a response.
      module ToolDefinition
        extend OpenAI::Internal::Type::Union

        discriminator :type

        variant :function, -> { OpenAI::Responses::ToolDefinition::Function }

        # A tool that searches for relevant content from uploaded files. Learn more about the [file search tool](https://developers.openai.com/api/docs/guides/tools-file-search).
        variant :file_search, -> { OpenAI::Responses::FileSearchTool }

        # A tool that controls a virtual computer. Learn more about the [computer tool](https://developers.openai.com/api/docs/guides/tools-computer-use).
        variant :computer, -> { OpenAI::Responses::ComputerTool }

        # A tool that controls a virtual computer. Learn more about the [computer tool](https://developers.openai.com/api/docs/guides/tools-computer-use).
        variant :computer_use_preview, -> { OpenAI::Responses::ComputerUsePreviewTool }

        # Give the model access to additional tools via remote Model Context Protocol
        # (MCP) servers. [Learn more about MCP](https://developers.openai.com/api/docs/guides/tools-connectors-mcp).
        variant :mcp, -> { OpenAI::Responses::ToolDefinition::Mcp }

        # A tool that runs Python code to help generate a response to a prompt.
        variant :code_interpreter, -> { OpenAI::Responses::ToolDefinition::CodeInterpreter }

        variant :clock, -> { OpenAI::Responses::ClockTool }

        variant :programmatic_tool_calling, -> { OpenAI::Responses::ToolDefinition::ProgrammaticToolCalling }

        # A tool that generates images using the GPT image models.
        variant :image_generation, -> { OpenAI::Responses::ToolDefinition::ImageGeneration }

        # A tool that allows the model to execute shell commands.
        variant :shell, -> { OpenAI::Responses::FunctionShellTool }

        # A custom tool that processes input using a specified format. Learn more about   [custom tools](https://developers.openai.com/api/docs/guides/function-calling#custom-tools)
        variant :custom, -> { OpenAI::Responses::CustomTool }

        # Groups function/custom tools under a shared namespace.
        variant :namespace, -> { OpenAI::Responses::NamespaceTool }

        # Hosted or BYOT tool search configuration for deferred tools.
        variant :tool_search, -> { OpenAI::Responses::ToolSearchTool }

        # Allows the assistant to create, delete, or update files using unified diffs.
        variant :apply_patch, -> { OpenAI::Responses::ApplyPatchTool }

        # Reads metadata, frames, and audio from video references in user messages. Supply this tool once. Set `execution` on the tool and each new reference to the same value. With `server`, supply a Files API `file_id` on the reference. The service performs reads and includes calls and their outputs in the response. With `client`, supply a local `video_id` and fulfill the returned calls.
        # Hosted reads require unrestricted processing and cannot be combined with tools that require a client handoff. In the beta Responses API, hosted reads also cannot be combined with `multi_agent.enabled: true`. Both modes support response creation and compaction. Neither mode supports Conversations, signed assistant history, or input token counting. Background requests require `store: false` and inline history without `previous_response_id`.
        # For client reads with `store: true`, send the matching tool outputs with `previous_response_id` set to the response that requested them. With stateless HTTP, replay prior input and response items in order before appending the tool outputs. For hosted replay, include the original video reference and completed calls with their matching results in order. On a WebSocket connection, use `previous_response_id` on that same connection to continue an unstored response.
        # The combined inline image and audio data in `input`, including data URL prefixes and encoded bytes, must be less than 512 MiB per request.
        variant :video_read, -> { OpenAI::Responses::ResponseVideoReadTool }

        # Search the Internet for sources related to the prompt. Learn more about the
        # [web search tool](https://developers.openai.com/api/docs/guides/tools-web-search).
        variant -> { OpenAI::Responses::WebSearchTool }

        # This tool searches the web for relevant results to use in a response. Learn more about the [web search tool](https://developers.openai.com/api/docs/guides/tools-web-search).
        variant -> { OpenAI::Responses::WebSearchPreviewTool }

        class Function < OpenAI::Internal::Type::BaseModel
          # @!attribute name
          #
          #   @return [String]
          required :name, String

          # @!attribute type
          #
          #   @return [Symbol, :function]
          required :type, const: :function

          # @!attribute allowed_callers
          #   The tool invocation context(s).
          #
          #   @return [Array<Symbol, OpenAI::Models::Responses::ToolDefinition::Function::AllowedCaller>, nil]
          optional(
            :allowed_callers,
            -> {
              OpenAI::Internal::Type::ArrayOf[enum: OpenAI::Responses::ToolDefinition::Function::AllowedCaller]
            },
            nil?: true
          )

          # @!attribute async
          #   Whether the tool response can be returned asynchronously versus immediately
          #   returned on next response creation.
          #
          #   @return [Boolean, nil]
          optional :async, OpenAI::Internal::Type::Boolean

          # @!attribute defer_loading
          #   Whether this function should be deferred and discovered via tool search.
          #
          #   @return [Boolean, nil]
          optional :defer_loading, OpenAI::Internal::Type::Boolean

          # @!attribute description
          #
          #   @return [String, nil]
          optional :description, String, nil?: true

          # @!attribute output_schema
          #   A JSON Schema describing the JSON value encoded in string outputs for this
          #   function tool. This does not describe content-array outputs.
          #
          #   @return [Hash{Symbol=>Object}, nil]
          optional :output_schema, OpenAI::Internal::Type::HashOf[OpenAI::Internal::Type::Unknown], nil?: true

          # @!attribute parameters
          #
          #   @return [Object, nil]
          optional :parameters, OpenAI::Internal::Type::Unknown, nil?: true

          # @!attribute strict
          #   Whether to enforce strict parameter validation. If omitted, Responses attempts
          #   to use strict validation when the schema is compatible, and falls back to
          #   non-strict validation otherwise.
          #
          #   @return [Boolean, nil]
          optional :strict, OpenAI::Internal::Type::Boolean, nil?: true

          # @!method initialize(name:, allowed_callers: nil, async: nil, defer_loading: nil, description: nil, output_schema: nil, parameters: nil, strict: nil, type: :function)
          #   @param name [String]
          #
          #   @param allowed_callers [Array<Symbol, OpenAI::Models::Responses::ToolDefinition::Function::AllowedCaller>, nil]
          #     The tool invocation context(s).
          #
          #   @param async [Boolean]
          #     Whether the tool response can be returned asynchronously versus immediately
          #     returned on next response creation.
          #
          #   @param defer_loading [Boolean]
          #     Whether this function should be deferred and discovered via tool search.
          #
          #   @param description [String, nil]
          #
          #   @param output_schema [Hash{Symbol=>Object}, nil]
          #     A JSON Schema describing the JSON value encoded in string outputs for this
          #     function tool. This does not describe content-array outputs.
          #
          #   @param parameters [Object, nil]
          #
          #   @param strict [Boolean, nil]
          #     Whether to enforce strict parameter validation. If omitted, Responses attempts
          #     to use strict validation when the schema is compatible, and falls back to
          #     non-strict validation otherwise.
          #
          #   @param type [Symbol, :function]

          module AllowedCaller
            extend OpenAI::Internal::Type::Enum

            DIRECT = :direct
            PROGRAMMATIC = :programmatic

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        class Mcp < OpenAI::Internal::Type::BaseModel
          # @!attribute server_label
          #   A label for this MCP server, used to identify it in tool calls.
          #
          #   @return [String]
          required :server_label, String

          # @!attribute type
          #   The type of the MCP tool. Always `mcp`.
          #
          #   @return [Symbol, :mcp]
          required :type, const: :mcp

          # @!attribute allowed_callers
          #   The tool invocation context(s).
          #
          #   @return [Array<Symbol, OpenAI::Models::Responses::ToolDefinition::Mcp::AllowedCaller>, nil]
          optional(
            :allowed_callers,
            -> {
              OpenAI::Internal::Type::ArrayOf[enum: OpenAI::Responses::ToolDefinition::Mcp::AllowedCaller]
            },
            nil?: true
          )

          # @!attribute allowed_tools
          #   List of allowed tool names or a filter object.
          #
          #   @return [Array<String>, OpenAI::Models::Responses::ToolDefinition::Mcp::AllowedTools::McpToolFilter, nil]
          optional(
            :allowed_tools,
            union: -> {
              OpenAI::Responses::ToolDefinition::Mcp::AllowedTools
            },
            nil?: true
          )

          # @!attribute authorization
          #   An OAuth access token that can be used with a remote MCP server, either with a
          #   custom MCP server URL or a service connector. Your application must handle the
          #   OAuth authorization flow and provide the token here.
          #
          #   @return [String, nil]
          optional :authorization, String

          # @!attribute connector_id
          #   @deprecated
          #
          #   Identifier for service connectors, like those available in ChatGPT. One of
          #   `server_url`, `connector_id`, or `tunnel_id` must be provided. Learn more about
          #   service connectors
          #   [here](https://developers.openai.com/api/docs/guides/tools-connectors-mcp#connectors).
          #
          #   This field is deprecated for models released after September 1, 2026. Use
          #   `server_url` to connect to a remote MCP server, or `tunnel_id` to connect
          #   through a Secure MCP Tunnel.
          #
          #   Currently supported `connector_id` values are:
          #
          #   - Dropbox: `connector_dropbox`
          #   - Gmail: `connector_gmail`
          #   - Google Calendar: `connector_googlecalendar`
          #   - Google Drive: `connector_googledrive`
          #   - Microsoft Teams: `connector_microsoftteams`
          #   - Outlook Calendar: `connector_outlookcalendar`
          #   - Outlook Email: `connector_outlookemail`
          #   - SharePoint: `connector_sharepoint`
          #
          #   @return [Symbol, OpenAI::Models::Responses::ToolDefinition::Mcp::ConnectorID, nil]
          optional :connector_id, enum: -> { OpenAI::Responses::ToolDefinition::Mcp::ConnectorID }

          # @!attribute defer_loading
          #   Whether this MCP tool is deferred and discovered via tool search.
          #
          #   @return [Boolean, nil]
          optional :defer_loading, OpenAI::Internal::Type::Boolean

          # @!attribute headers
          #   Optional HTTP headers to send to the MCP server. Use for authentication or other
          #   purposes.
          #
          #   @return [Hash{Symbol=>String}, nil]
          optional :headers, OpenAI::Internal::Type::HashOf[String], nil?: true

          # @!attribute require_approval
          #   Specify which of the MCP server's tools require approval.
          #
          #   @return [OpenAI::Models::Responses::ToolDefinition::Mcp::RequireApproval::McpToolApprovalFilter, Symbol, OpenAI::Models::Responses::ToolDefinition::Mcp::RequireApproval::McpToolApprovalSetting, nil]
          optional(
            :require_approval,
            union: -> { OpenAI::Responses::ToolDefinition::Mcp::RequireApproval },
            nil?: true
          )

          # @!attribute server_description
          #   Optional description of the MCP server, used to provide more context.
          #
          #   @return [String, nil]
          optional :server_description, String

          # @!attribute server_url
          #   The URL for the MCP server. One of `server_url`, `connector_id`, or `tunnel_id`
          #   must be provided.
          #
          #   @return [String, nil]
          optional :server_url, String

          # @!attribute tunnel_id
          #   The Secure MCP Tunnel ID to use instead of a direct server URL. One of
          #   `server_url`, `connector_id`, or `tunnel_id` must be provided.
          #
          #   @return [String, nil]
          optional :tunnel_id, String

          # @!method initialize(server_label:, allowed_callers: nil, allowed_tools: nil, authorization: nil, connector_id: nil, defer_loading: nil, headers: nil, require_approval: nil, server_description: nil, server_url: nil, tunnel_id: nil, type: :mcp)
          #   Give the model access to additional tools via remote Model Context Protocol
          #   (MCP) servers.
          #   [Learn more about MCP](https://developers.openai.com/api/docs/guides/tools-connectors-mcp).
          #
          #   @param server_label [String]
          #     A label for this MCP server, used to identify it in tool calls.
          #
          #   @param allowed_callers [Array<Symbol, OpenAI::Models::Responses::ToolDefinition::Mcp::AllowedCaller>, nil]
          #     The tool invocation context(s).
          #
          #   @param allowed_tools [Array<String>, OpenAI::Models::Responses::ToolDefinition::Mcp::AllowedTools::McpToolFilter, nil]
          #     List of allowed tool names or a filter object.
          #
          #   @param authorization [String]
          #     An OAuth access token that can be used with a remote MCP server, either with a
          #     custom MCP server URL or a service connector. Your application must handle the
          #     OAuth authorization flow and provide the token here.
          #
          #   @param connector_id [Symbol, OpenAI::Models::Responses::ToolDefinition::Mcp::ConnectorID]
          #     Identifier for service connectors, like those available in ChatGPT. One of
          #     `server_url`, `connector_id`, or `tunnel_id` must be provided. Learn more about
          #     service connectors
          #     [here](https://developers.openai.com/api/docs/guides/tools-connectors-mcp#connectors).
          #
          #     This field is deprecated for models released after September 1, 2026. Use
          #     `server_url` to connect to a remote MCP server, or `tunnel_id` to connect
          #     through a Secure MCP Tunnel.
          #
          #     Currently supported `connector_id` values are:
          #
          #     - Dropbox: `connector_dropbox`
          #     - Gmail: `connector_gmail`
          #     - Google Calendar: `connector_googlecalendar`
          #     - Google Drive: `connector_googledrive`
          #     - Microsoft Teams: `connector_microsoftteams`
          #     - Outlook Calendar: `connector_outlookcalendar`
          #     - Outlook Email: `connector_outlookemail`
          #     - SharePoint: `connector_sharepoint`
          #
          #   @param defer_loading [Boolean]
          #     Whether this MCP tool is deferred and discovered via tool search.
          #
          #   @param headers [Hash{Symbol=>String}, nil]
          #     Optional HTTP headers to send to the MCP server. Use for authentication or other
          #     purposes.
          #
          #   @param require_approval [OpenAI::Models::Responses::ToolDefinition::Mcp::RequireApproval::McpToolApprovalFilter, Symbol, OpenAI::Models::Responses::ToolDefinition::Mcp::RequireApproval::McpToolApprovalSetting, nil]
          #     Specify which of the MCP server's tools require approval.
          #
          #   @param server_description [String]
          #     Optional description of the MCP server, used to provide more context.
          #
          #   @param server_url [String]
          #     The URL for the MCP server. One of `server_url`, `connector_id`, or `tunnel_id`
          #     must be provided.
          #
          #   @param tunnel_id [String]
          #     The Secure MCP Tunnel ID to use instead of a direct server URL. One of
          #     `server_url`, `connector_id`, or `tunnel_id` must be provided.
          #
          #   @param type [Symbol, :mcp]
          #     The type of the MCP tool. Always `mcp`.
          module AllowedCaller
            extend OpenAI::Internal::Type::Enum

            DIRECT = :direct
            PROGRAMMATIC = :programmatic

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # List of allowed tool names or a filter object.
          #
          # @see OpenAI::Models::Responses::ToolDefinition::Mcp#allowed_tools
          module AllowedTools
            extend OpenAI::Internal::Type::Union

            # A string array of allowed tool names
            variant -> { OpenAI::Models::Responses::ToolDefinition::Mcp::AllowedTools::StringArray }

            # A filter object to specify which tools are allowed.
            variant -> { OpenAI::Responses::ToolDefinition::Mcp::AllowedTools::McpToolFilter }

            class McpToolFilter < OpenAI::Internal::Type::BaseModel
              # @!attribute read_only
              #   Indicates whether or not a tool modifies data or is read-only. If an MCP server
              #   is
              #   [annotated with `readOnlyHint`](https://modelcontextprotocol.io/specification/2025-06-18/schema#toolannotations-readonlyhint),
              #   it will match this filter.
              #
              #   @return [Boolean, nil]
              optional :read_only, OpenAI::Internal::Type::Boolean

              # @!attribute tool_names
              #   List of allowed tool names.
              #
              #   @return [Array<String>, nil]
              optional :tool_names, OpenAI::Internal::Type::ArrayOf[String]

              # @!method initialize(read_only: nil, tool_names: nil)
              #   A filter object to specify which tools are allowed.
              #
              #   @param read_only [Boolean]
              #     Indicates whether or not a tool modifies data or is read-only. If an MCP server
              #     is
              #     [annotated with `readOnlyHint`](https://modelcontextprotocol.io/specification/2025-06-18/schema#toolannotations-readonlyhint),
              #     it will match this filter.
              #
              #   @param tool_names [Array<String>]
              #     List of allowed tool names.
            end

            # @!method self.variants
            #   @return [Array(Array<String>, OpenAI::Models::Responses::ToolDefinition::Mcp::AllowedTools::McpToolFilter)]

            # @type [OpenAI::Internal::Type::Converter]
            StringArray = OpenAI::Internal::Type::ArrayOf[String]
          end

          # @deprecated
          #
          # Identifier for service connectors, like those available in ChatGPT. One of
          # `server_url`, `connector_id`, or `tunnel_id` must be provided. Learn more about
          # service connectors
          # [here](https://developers.openai.com/api/docs/guides/tools-connectors-mcp#connectors).
          #
          # This field is deprecated for models released after September 1, 2026. Use
          # `server_url` to connect to a remote MCP server, or `tunnel_id` to connect
          # through a Secure MCP Tunnel.
          #
          # Currently supported `connector_id` values are:
          #
          # - Dropbox: `connector_dropbox`
          # - Gmail: `connector_gmail`
          # - Google Calendar: `connector_googlecalendar`
          # - Google Drive: `connector_googledrive`
          # - Microsoft Teams: `connector_microsoftteams`
          # - Outlook Calendar: `connector_outlookcalendar`
          # - Outlook Email: `connector_outlookemail`
          # - SharePoint: `connector_sharepoint`
          #
          # @see OpenAI::Models::Responses::ToolDefinition::Mcp#connector_id
          module ConnectorID
            extend OpenAI::Internal::Type::Enum

            CONNECTOR_DROPBOX = :connector_dropbox
            CONNECTOR_GMAIL = :connector_gmail
            CONNECTOR_GOOGLECALENDAR = :connector_googlecalendar
            CONNECTOR_GOOGLEDRIVE = :connector_googledrive
            CONNECTOR_MICROSOFTTEAMS = :connector_microsoftteams
            CONNECTOR_OUTLOOKCALENDAR = :connector_outlookcalendar
            CONNECTOR_OUTLOOKEMAIL = :connector_outlookemail
            CONNECTOR_SHAREPOINT = :connector_sharepoint

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # Specify which of the MCP server's tools require approval.
          #
          # @see OpenAI::Models::Responses::ToolDefinition::Mcp#require_approval
          module RequireApproval
            extend OpenAI::Internal::Type::Union

            # Specify which of the MCP server's tools require approval. Can be
            # `always`, `never`, or a filter object associated with tools
            # that require approval.
            variant -> { OpenAI::Responses::ToolDefinition::Mcp::RequireApproval::McpToolApprovalFilter }

            # Specify a single approval policy for all tools. One of `always` or
            # `never`. When set to `always`, all tools will require approval. When
            # set to `never`, all tools will not require approval.
            variant enum: -> { OpenAI::Responses::ToolDefinition::Mcp::RequireApproval::McpToolApprovalSetting }

            class McpToolApprovalFilter < OpenAI::Internal::Type::BaseModel
              # @!attribute always
              #   A filter object to specify which tools are allowed.
              #
              #   @return [OpenAI::Models::Responses::ToolDefinition::Mcp::RequireApproval::McpToolApprovalFilter::Always, nil]
              optional(
                :always,
                -> { OpenAI::Responses::ToolDefinition::Mcp::RequireApproval::McpToolApprovalFilter::Always }
              )

              # @!attribute never
              #   A filter object to specify which tools are allowed.
              #
              #   @return [OpenAI::Models::Responses::ToolDefinition::Mcp::RequireApproval::McpToolApprovalFilter::Never, nil]
              optional(
                :never,
                -> { OpenAI::Responses::ToolDefinition::Mcp::RequireApproval::McpToolApprovalFilter::Never }
              )

              # @!method initialize(always: nil, never: nil)
              #   Specify which of the MCP server's tools require approval. Can be `always`,
              #   `never`, or a filter object associated with tools that require approval.
              #
              #   @param always [OpenAI::Models::Responses::ToolDefinition::Mcp::RequireApproval::McpToolApprovalFilter::Always]
              #     A filter object to specify which tools are allowed.
              #
              #   @param never [OpenAI::Models::Responses::ToolDefinition::Mcp::RequireApproval::McpToolApprovalFilter::Never]
              #     A filter object to specify which tools are allowed.

              # @see OpenAI::Models::Responses::ToolDefinition::Mcp::RequireApproval::McpToolApprovalFilter#always
              class Always < OpenAI::Internal::Type::BaseModel
                # @!attribute read_only
                #   Indicates whether or not a tool modifies data or is read-only. If an MCP server
                #   is
                #   [annotated with `readOnlyHint`](https://modelcontextprotocol.io/specification/2025-06-18/schema#toolannotations-readonlyhint),
                #   it will match this filter.
                #
                #   @return [Boolean, nil]
                optional :read_only, OpenAI::Internal::Type::Boolean

                # @!attribute tool_names
                #   List of allowed tool names.
                #
                #   @return [Array<String>, nil]
                optional :tool_names, OpenAI::Internal::Type::ArrayOf[String]

                # @!method initialize(read_only: nil, tool_names: nil)
                #   A filter object to specify which tools are allowed.
                #
                #   @param read_only [Boolean]
                #     Indicates whether or not a tool modifies data or is read-only. If an MCP server
                #     is
                #     [annotated with `readOnlyHint`](https://modelcontextprotocol.io/specification/2025-06-18/schema#toolannotations-readonlyhint),
                #     it will match this filter.
                #
                #   @param tool_names [Array<String>]
                #     List of allowed tool names.
              end

              # @see OpenAI::Models::Responses::ToolDefinition::Mcp::RequireApproval::McpToolApprovalFilter#never
              class Never < OpenAI::Internal::Type::BaseModel
                # @!attribute read_only
                #   Indicates whether or not a tool modifies data or is read-only. If an MCP server
                #   is
                #   [annotated with `readOnlyHint`](https://modelcontextprotocol.io/specification/2025-06-18/schema#toolannotations-readonlyhint),
                #   it will match this filter.
                #
                #   @return [Boolean, nil]
                optional :read_only, OpenAI::Internal::Type::Boolean

                # @!attribute tool_names
                #   List of allowed tool names.
                #
                #   @return [Array<String>, nil]
                optional :tool_names, OpenAI::Internal::Type::ArrayOf[String]

                # @!method initialize(read_only: nil, tool_names: nil)
                #   A filter object to specify which tools are allowed.
                #
                #   @param read_only [Boolean]
                #     Indicates whether or not a tool modifies data or is read-only. If an MCP server
                #     is
                #     [annotated with `readOnlyHint`](https://modelcontextprotocol.io/specification/2025-06-18/schema#toolannotations-readonlyhint),
                #     it will match this filter.
                #
                #   @param tool_names [Array<String>]
                #     List of allowed tool names.
              end
            end

            # Specify a single approval policy for all tools. One of `always` or `never`. When
            # set to `always`, all tools will require approval. When set to `never`, all tools
            # will not require approval.
            module McpToolApprovalSetting
              extend OpenAI::Internal::Type::Enum

              ALWAYS = :always
              NEVER = :never

              # @!method self.values
              #   @return [Array<Symbol>]
            end

            # @!method self.variants
            #   @return [Array(OpenAI::Models::Responses::ToolDefinition::Mcp::RequireApproval::McpToolApprovalFilter, Symbol, OpenAI::Models::Responses::ToolDefinition::Mcp::RequireApproval::McpToolApprovalSetting)]
          end
        end

        class CodeInterpreter < OpenAI::Internal::Type::BaseModel
          # @!attribute container
          #   The code interpreter container. Can be a container ID or an object that
          #   specifies uploaded file IDs to make available to your code, along with an
          #   optional `memory_limit` setting.
          #
          #   @return [String, OpenAI::Models::Responses::ToolDefinition::CodeInterpreter::Container::CodeInterpreterToolAuto]
          required :container, union: -> { OpenAI::Responses::ToolDefinition::CodeInterpreter::Container }

          # @!attribute type
          #   The type of the code interpreter tool. Always `code_interpreter`.
          #
          #   @return [Symbol, :code_interpreter]
          required :type, const: :code_interpreter

          # @!attribute allowed_callers
          #   The tool invocation context(s).
          #
          #   @return [Array<Symbol, OpenAI::Models::Responses::ToolDefinition::CodeInterpreter::AllowedCaller>, nil]
          optional(
            :allowed_callers,
            -> {
              OpenAI::Internal::Type::ArrayOf[enum: OpenAI::Responses::ToolDefinition::CodeInterpreter::AllowedCaller]
            },
            nil?: true
          )

          # @!method initialize(container:, allowed_callers: nil, type: :code_interpreter)
          #   A tool that runs Python code to help generate a response to a prompt.
          #
          #   @param container [String, OpenAI::Models::Responses::ToolDefinition::CodeInterpreter::Container::CodeInterpreterToolAuto]
          #     The code interpreter container. Can be a container ID or an object that
          #     specifies uploaded file IDs to make available to your code, along with an
          #     optional `memory_limit` setting.
          #
          #   @param allowed_callers [Array<Symbol, OpenAI::Models::Responses::ToolDefinition::CodeInterpreter::AllowedCaller>, nil]
          #     The tool invocation context(s).
          #
          #   @param type [Symbol, :code_interpreter]
          #     The type of the code interpreter tool. Always `code_interpreter`.

          # The code interpreter container. Can be a container ID or an object that
          # specifies uploaded file IDs to make available to your code, along with an
          # optional `memory_limit` setting.
          #
          # @see OpenAI::Models::Responses::ToolDefinition::CodeInterpreter#container
          module Container
            extend OpenAI::Internal::Type::Union

            # The container ID.
            variant String

            # Configuration for a code interpreter container. Optionally specify the IDs of the files to run the code on.
            variant -> { OpenAI::Responses::ToolDefinition::CodeInterpreter::Container::CodeInterpreterToolAuto }

            class CodeInterpreterToolAuto < OpenAI::Internal::Type::BaseModel
              # @!attribute type
              #   Always `auto`.
              #
              #   @return [Symbol, :auto]
              required :type, const: :auto

              # @!attribute file_ids
              #   An optional list of uploaded files to make available to your code.
              #
              #   @return [Array<String>, nil]
              optional :file_ids, OpenAI::Internal::Type::ArrayOf[String]

              # @!attribute memory_limit
              #   The memory limit for the code interpreter container.
              #
              #   @return [Symbol, OpenAI::Models::Responses::ToolDefinition::CodeInterpreter::Container::CodeInterpreterToolAuto::MemoryLimit, nil]
              optional(
                :memory_limit,
                enum: -> {
                  OpenAI::Responses::ToolDefinition::CodeInterpreter::Container::CodeInterpreterToolAuto::MemoryLimit
                },
                nil?: true
              )

              # @!attribute network_policy
              #   Network access policy for the container.
              #
              #   @return [OpenAI::Models::Responses::ContainerNetworkPolicyDisabled, OpenAI::Models::Responses::ContainerNetworkPolicyAllowlist, nil]
              optional(
                :network_policy,
                union: -> {
                  OpenAI::Responses::ToolDefinition::CodeInterpreter::Container::CodeInterpreterToolAuto::NetworkPolicy
                }
              )

              # @!method initialize(file_ids: nil, memory_limit: nil, network_policy: nil, type: :auto)
              #   Configuration for a code interpreter container. Optionally specify the IDs of
              #   the files to run the code on.
              #
              #   @param file_ids [Array<String>]
              #     An optional list of uploaded files to make available to your code.
              #
              #   @param memory_limit [Symbol, OpenAI::Models::Responses::ToolDefinition::CodeInterpreter::Container::CodeInterpreterToolAuto::MemoryLimit, nil]
              #     The memory limit for the code interpreter container.
              #
              #   @param network_policy [OpenAI::Models::Responses::ContainerNetworkPolicyDisabled, OpenAI::Models::Responses::ContainerNetworkPolicyAllowlist]
              #     Network access policy for the container.
              #
              #   @param type [Symbol, :auto]
              #     Always `auto`.

              # The memory limit for the code interpreter container.
              #
              # @see OpenAI::Models::Responses::ToolDefinition::CodeInterpreter::Container::CodeInterpreterToolAuto#memory_limit
              module MemoryLimit
                extend OpenAI::Internal::Type::Enum

                MEMORY_LIMIT_1G = :"1g"
                MEMORY_LIMIT_4G = :"4g"
                MEMORY_LIMIT_16G = :"16g"
                MEMORY_LIMIT_64G = :"64g"

                # @!method self.values
                #   @return [Array<Symbol>]
              end

              # Network access policy for the container.
              #
              # @see OpenAI::Models::Responses::ToolDefinition::CodeInterpreter::Container::CodeInterpreterToolAuto#network_policy
              module NetworkPolicy
                extend OpenAI::Internal::Type::Union

                discriminator :type

                variant :disabled, -> { OpenAI::Responses::ContainerNetworkPolicyDisabled }

                variant :allowlist, -> { OpenAI::Responses::ContainerNetworkPolicyAllowlist }

                # @!method self.variants
                #   @return [Array(OpenAI::Models::Responses::ContainerNetworkPolicyDisabled, OpenAI::Models::Responses::ContainerNetworkPolicyAllowlist)]
              end
            end

            # @!method self.variants
            #   @return [Array(String, OpenAI::Models::Responses::ToolDefinition::CodeInterpreter::Container::CodeInterpreterToolAuto)]
          end

          module AllowedCaller
            extend OpenAI::Internal::Type::Enum

            DIRECT = :direct
            PROGRAMMATIC = :programmatic

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        class ProgrammaticToolCalling < OpenAI::Internal::Type::BaseModel
          # @!attribute type
          #   The type of the tool. Always `programmatic_tool_calling`.
          #
          #   @return [Symbol, :programmatic_tool_calling]
          required :type, const: :programmatic_tool_calling

          # @!method initialize(type: :programmatic_tool_calling)
          #   @param type [Symbol, :programmatic_tool_calling]
          #     The type of the tool. Always `programmatic_tool_calling`.
        end

        class ImageGeneration < OpenAI::Internal::Type::BaseModel
          # @!attribute type
          #   The type of the image generation tool. Always `image_generation`.
          #
          #   @return [Symbol, :image_generation]
          required :type, const: :image_generation

          # @!attribute action
          #   Whether to generate a new image or edit an existing image. Default: `auto`.
          #
          #   @return [Symbol, OpenAI::Models::Responses::ToolDefinition::ImageGeneration::Action, nil]
          optional :action, enum: -> { OpenAI::Responses::ToolDefinition::ImageGeneration::Action }

          # @!attribute background
          #   Allows to set transparency for the background of the generated image(s). Must be
          #   one of `transparent`, `opaque`, or `auto` (default value). When `auto` is used,
          #   the model will automatically determine the best background for the image.
          #
          #   `gpt-image-2.5-sunburst` and `gpt-image-2.5-flare`, including their `2026-09-08`
          #   snapshots, support `opaque` and `transparent` backgrounds. Transparent
          #   backgrounds are available for supported GPT Image models. For `gpt-image-2` and
          #   `gpt-image-2-2026-04-21`, this support is in preview. When using `transparent`,
          #   set the output format to `png` or `webp`.
          #
          #   @return [Symbol, OpenAI::Models::Responses::ToolDefinition::ImageGeneration::Background, nil]
          optional :background, enum: -> { OpenAI::Responses::ToolDefinition::ImageGeneration::Background }

          # @!attribute complexity
          #   Computation spent planning the image, independently of rendering quality.
          #   Overrides the outer response's `reasoning.effort` for image generation. When
          #   omitted, inherits a supported outer reasoning effort or uses the image model's
          #   configured default. For SVG output, controls the reference image, not the SVG
          #   author's reasoning.
          #
          #   @return [Symbol, OpenAI::Models::Responses::ToolDefinition::ImageGeneration::Complexity, nil]
          optional :complexity, enum: -> { OpenAI::Responses::ToolDefinition::ImageGeneration::Complexity }

          # @!attribute frame_count
          #   Number of GIF frames. Requires `output_format` to be `gif`. Default: 9.
          #
          #   @return [Integer, nil]
          optional :frame_count, Integer

          # @!attribute frame_duration_ms
          #   Duration of each GIF frame in milliseconds, rounded to 10 ms. Requires
          #   `output_format` to be `gif`. Default: 200.
          #
          #   @return [Integer, nil]
          optional :frame_duration_ms, Integer

          # @!attribute input_fidelity
          #   Legacy control for matching the style and features of input images. Omit this
          #   parameter for GPT Image 2 and later.
          #
          #   @return [Symbol, OpenAI::Models::Responses::ToolDefinition::ImageGeneration::InputFidelity, nil]
          optional(
            :input_fidelity,
            enum: -> { OpenAI::Responses::ToolDefinition::ImageGeneration::InputFidelity },
            nil?: true
          )

          # @!attribute input_image_mask
          #   Optional mask for inpainting. Contains `image_url` (string, optional) and
          #   `file_id` (string, optional).
          #
          #   @return [OpenAI::Models::Responses::ToolDefinition::ImageGeneration::InputImageMask, nil]
          optional :input_image_mask, -> { OpenAI::Responses::ToolDefinition::ImageGeneration::InputImageMask }

          # @!attribute model
          #   Use `gpt-image-2.6-flare` for quick iterations or `gpt-image-2.6-sunburst` for
          #   fine detail. The default is `gpt-image-2.6-sunburst`.
          #
          #   @return [String, Symbol, OpenAI::Models::Responses::ToolDefinition::ImageGeneration::Model, nil]
          optional :model, union: -> { OpenAI::Responses::ToolDefinition::ImageGeneration::Model }

          # @!attribute moderation
          #   Moderation level for the generated image. Default: `auto`.
          #
          #   @return [Symbol, OpenAI::Models::Responses::ToolDefinition::ImageGeneration::Moderation, nil]
          optional :moderation, enum: -> { OpenAI::Responses::ToolDefinition::ImageGeneration::Moderation }

          # @!attribute output_compression
          #   Compression level for the output image. Default: 100.
          #
          #   @return [Integer, nil]
          optional :output_compression, Integer

          # @!attribute output_format
          #   The output format of the generated image. One of `png`, `webp`, `jpeg`, `gif`,
          #   or `svg`. Default: `png`. GIF and SVG output require a model that supports the
          #   selected format. GIF output does not support partial image streaming
          #   (`partial_images` greater than `0`), `input_image_mask`, or custom
          #   `output_compression`. Responses lifecycle events can still be streamed for GIF
          #   output.
          #
          #   @return [Symbol, OpenAI::Models::Responses::ToolDefinition::ImageGeneration::OutputFormat, nil]
          optional :output_format, enum: -> { OpenAI::Responses::ToolDefinition::ImageGeneration::OutputFormat }

          # @!attribute partial_images
          #   Number of partial images to generate in streaming mode, from 0 (default value)
          #   to 3.
          #
          #   @return [Integer, nil]
          optional :partial_images, Integer

          # @!attribute quality
          #   Output quality defaults to `auto`. Choose `low`, `medium`, or `high`. GPT Image
          #   2.6 and 2.5 Sunburst and Flare also support `xhigh` and `max`.
          #
          #   @return [Symbol, OpenAI::Models::Responses::ToolDefinition::ImageGeneration::Quality, nil]
          optional :quality, enum: -> { OpenAI::Responses::ToolDefinition::ImageGeneration::Quality }

          # @!attribute size
          #   Use `auto` (default) or a standard size such as `1024x1024`, `1536x1024` or
          #   `1024x1536`. Sunburst and Flare also support custom `WIDTHxHEIGHT` sizes such as
          #   `1536x864`. The deprecated `gpt-image-2` and `gpt-image-2-2026-04-21` models
          #   support custom sizes until their scheduled shutdown on February 10, 2027. Both
          #   edges must be multiples of 16 and at most 3840 pixels. The aspect ratio must be
          #   between 1:3 and 3:1, with 655,360 to 8,294,400 pixels in total. For GPT Image
          #   2.5, resolutions above `2560x1440` are experimental.
          #
          #   @return [String, Symbol, OpenAI::Models::Responses::ToolDefinition::ImageGeneration::Size, nil]
          optional :size, union: -> { OpenAI::Responses::ToolDefinition::ImageGeneration::Size }

          # @!attribute svg
          #   SVG author model settings. Requires `output_format` to be `svg`. When SVG model
          #   selection is enabled, omitting this object uses the outer response model.
          #   Otherwise, the default SVG author is used and explicit model overrides are
          #   unavailable.
          #
          #   @return [OpenAI::Models::Responses::ToolDefinition::ImageGeneration::Svg, nil]
          optional :svg, -> { OpenAI::Responses::ToolDefinition::ImageGeneration::Svg }

          # @!method initialize(action: nil, background: nil, complexity: nil, frame_count: nil, frame_duration_ms: nil, input_fidelity: nil, input_image_mask: nil, model: nil, moderation: nil, output_compression: nil, output_format: nil, partial_images: nil, quality: nil, size: nil, svg: nil, type: :image_generation)
          #   A tool that generates images using the GPT image models.
          #
          #   @param action [Symbol, OpenAI::Models::Responses::ToolDefinition::ImageGeneration::Action]
          #     Whether to generate a new image or edit an existing image. Default: `auto`.
          #
          #   @param background [Symbol, OpenAI::Models::Responses::ToolDefinition::ImageGeneration::Background]
          #     Allows to set transparency for the background of the generated image(s). Must be
          #     one of `transparent`, `opaque`, or `auto` (default value). When `auto` is used,
          #     the model will automatically determine the best background for the image.
          #
          #     `gpt-image-2.5-sunburst` and `gpt-image-2.5-flare`, including their `2026-09-08`
          #     snapshots, support `opaque` and `transparent` backgrounds. Transparent
          #     backgrounds are available for supported GPT Image models. For `gpt-image-2` and
          #     `gpt-image-2-2026-04-21`, this support is in preview. When using `transparent`,
          #     set the output format to `png` or `webp`.
          #
          #   @param complexity [Symbol, OpenAI::Models::Responses::ToolDefinition::ImageGeneration::Complexity]
          #     Computation spent planning the image, independently of rendering quality.
          #     Overrides the outer response's `reasoning.effort` for image generation. When
          #     omitted, inherits a supported outer reasoning effort or uses the image model's
          #     configured default. For SVG output, controls the reference image, not the SVG
          #     author's reasoning.
          #
          #   @param frame_count [Integer]
          #     Number of GIF frames. Requires `output_format` to be `gif`. Default: 9.
          #
          #   @param frame_duration_ms [Integer]
          #     Duration of each GIF frame in milliseconds, rounded to 10 ms. Requires
          #     `output_format` to be `gif`. Default: 200.
          #
          #   @param input_fidelity [Symbol, OpenAI::Models::Responses::ToolDefinition::ImageGeneration::InputFidelity, nil]
          #     Legacy control for matching the style and features of input images. Omit this
          #     parameter for GPT Image 2 and later.
          #
          #   @param input_image_mask [OpenAI::Models::Responses::ToolDefinition::ImageGeneration::InputImageMask]
          #     Optional mask for inpainting. Contains `image_url` (string, optional) and
          #     `file_id` (string, optional).
          #
          #   @param model [String, Symbol, OpenAI::Models::Responses::ToolDefinition::ImageGeneration::Model]
          #     Use `gpt-image-2.6-flare` for quick iterations or `gpt-image-2.6-sunburst` for
          #     fine detail. The default is `gpt-image-2.6-sunburst`.
          #
          #   @param moderation [Symbol, OpenAI::Models::Responses::ToolDefinition::ImageGeneration::Moderation]
          #     Moderation level for the generated image. Default: `auto`.
          #
          #   @param output_compression [Integer]
          #     Compression level for the output image. Default: 100.
          #
          #   @param output_format [Symbol, OpenAI::Models::Responses::ToolDefinition::ImageGeneration::OutputFormat]
          #     The output format of the generated image. One of `png`, `webp`, `jpeg`, `gif`,
          #     or `svg`. Default: `png`. GIF and SVG output require a model that supports the
          #     selected format. GIF output does not support partial image streaming
          #     (`partial_images` greater than `0`), `input_image_mask`, or custom
          #     `output_compression`. Responses lifecycle events can still be streamed for GIF
          #     output.
          #
          #   @param partial_images [Integer]
          #     Number of partial images to generate in streaming mode, from 0 (default value)
          #     to 3.
          #
          #   @param quality [Symbol, OpenAI::Models::Responses::ToolDefinition::ImageGeneration::Quality]
          #     Output quality defaults to `auto`. Choose `low`, `medium`, or `high`. GPT Image
          #     2.6 and 2.5 Sunburst and Flare also support `xhigh` and `max`.
          #
          #   @param size [String, Symbol, OpenAI::Models::Responses::ToolDefinition::ImageGeneration::Size]
          #     Use `auto` (default) or a standard size such as `1024x1024`, `1536x1024` or
          #     `1024x1536`. Sunburst and Flare also support custom `WIDTHxHEIGHT` sizes such as
          #     `1536x864`. The deprecated `gpt-image-2` and `gpt-image-2-2026-04-21` models
          #     support custom sizes until their scheduled shutdown on February 10, 2027. Both
          #     edges must be multiples of 16 and at most 3840 pixels. The aspect ratio must be
          #     between 1:3 and 3:1, with 655,360 to 8,294,400 pixels in total. For GPT Image
          #     2.5, resolutions above `2560x1440` are experimental.
          #
          #   @param svg [OpenAI::Models::Responses::ToolDefinition::ImageGeneration::Svg]
          #     SVG author model settings. Requires `output_format` to be `svg`. When SVG model
          #     selection is enabled, omitting this object uses the outer response model.
          #     Otherwise, the default SVG author is used and explicit model overrides are
          #     unavailable.
          #
          #   @param type [Symbol, :image_generation]
          #     The type of the image generation tool. Always `image_generation`.

          # Whether to generate a new image or edit an existing image. Default: `auto`.
          #
          # @see OpenAI::Models::Responses::ToolDefinition::ImageGeneration#action
          module Action
            extend OpenAI::Internal::Type::Enum

            GENERATE = :generate
            EDIT = :edit
            AUTO = :auto

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # Allows to set transparency for the background of the generated image(s). Must be
          # one of `transparent`, `opaque`, or `auto` (default value). When `auto` is used,
          # the model will automatically determine the best background for the image.
          #
          # `gpt-image-2.5-sunburst` and `gpt-image-2.5-flare`, including their `2026-09-08`
          # snapshots, support `opaque` and `transparent` backgrounds. Transparent
          # backgrounds are available for supported GPT Image models. For `gpt-image-2` and
          # `gpt-image-2-2026-04-21`, this support is in preview. When using `transparent`,
          # set the output format to `png` or `webp`.
          #
          # @see OpenAI::Models::Responses::ToolDefinition::ImageGeneration#background
          module Background
            extend OpenAI::Internal::Type::Enum

            TRANSPARENT = :transparent
            OPAQUE = :opaque
            AUTO = :auto

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # Computation spent planning the image, independently of rendering quality.
          # Overrides the outer response's `reasoning.effort` for image generation. When
          # omitted, inherits a supported outer reasoning effort or uses the image model's
          # configured default. For SVG output, controls the reference image, not the SVG
          # author's reasoning.
          #
          # @see OpenAI::Models::Responses::ToolDefinition::ImageGeneration#complexity
          module Complexity
            extend OpenAI::Internal::Type::Enum

            LOW = :low
            MEDIUM = :medium
            HIGH = :high

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # Legacy control for matching the style and features of input images. Omit this
          # parameter for GPT Image 2 and later.
          #
          # @see OpenAI::Models::Responses::ToolDefinition::ImageGeneration#input_fidelity
          module InputFidelity
            extend OpenAI::Internal::Type::Enum

            HIGH = :high
            LOW = :low

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # @see OpenAI::Models::Responses::ToolDefinition::ImageGeneration#input_image_mask
          class InputImageMask < OpenAI::Internal::Type::BaseModel
            # @!attribute file_id
            #   File ID for the mask image.
            #
            #   @return [String, nil]
            optional :file_id, String

            # @!attribute image_url
            #   Base64-encoded mask image.
            #
            #   @return [String, nil]
            optional :image_url, String

            # @!method initialize(file_id: nil, image_url: nil)
            #   Optional mask for inpainting. Contains `image_url` (string, optional) and
            #   `file_id` (string, optional).
            #
            #   @param file_id [String]
            #     File ID for the mask image.
            #
            #   @param image_url [String]
            #     Base64-encoded mask image.
          end

          # Use `gpt-image-2.6-flare` for quick iterations or `gpt-image-2.6-sunburst` for
          # fine detail. The default is `gpt-image-2.6-sunburst`.
          #
          # @see OpenAI::Models::Responses::ToolDefinition::ImageGeneration#model
          module Model
            extend OpenAI::Internal::Type::Union

            variant String

            variant const: -> { OpenAI::Models::Responses::ToolDefinition::ImageGeneration::Model::GPT_IMAGE_1 }

            variant const: -> { OpenAI::Models::Responses::ToolDefinition::ImageGeneration::Model::GPT_IMAGE_1_MINI }

            variant const: -> { OpenAI::Models::Responses::ToolDefinition::ImageGeneration::Model::GPT_IMAGE_2 }

            variant(
              const: -> { OpenAI::Models::Responses::ToolDefinition::ImageGeneration::Model::GPT_IMAGE_2_2026_04_21 }
            )

            variant(
              const: -> { OpenAI::Models::Responses::ToolDefinition::ImageGeneration::Model::GPT_IMAGE_2_5_SUNBURST }
            )

            variant(
              const: -> {
                OpenAI::Models::Responses::ToolDefinition::ImageGeneration::Model::GPT_IMAGE_2_5_SUNBURST_2026_09_08
              }
            )

            variant(
              const: -> { OpenAI::Models::Responses::ToolDefinition::ImageGeneration::Model::GPT_IMAGE_2_5_FLARE }
            )

            variant(
              const: -> {
                OpenAI::Models::Responses::ToolDefinition::ImageGeneration::Model::GPT_IMAGE_2_5_FLARE_2026_09_08
              }
            )

            variant(
              const: -> { OpenAI::Models::Responses::ToolDefinition::ImageGeneration::Model::GPT_IMAGE_2_6_SUNBURST }
            )

            variant(
              const: -> { OpenAI::Models::Responses::ToolDefinition::ImageGeneration::Model::GPT_IMAGE_2_6_FLARE }
            )

            variant const: -> { OpenAI::Models::Responses::ToolDefinition::ImageGeneration::Model::GPT_IMAGE_1_5 }

            variant(
              const: -> { OpenAI::Models::Responses::ToolDefinition::ImageGeneration::Model::CHATGPT_IMAGE_LATEST }
            )

            # @!method self.variants
            #   @return [Array(String, Symbol)]

            define_sorbet_constant!(:Variants) do
              T.type_alias { T.any(String, OpenAI::Responses::ToolDefinition::ImageGeneration::Model::TaggedSymbol) }
            end

            # @!group

            # @deprecated GPT Image 1 was shut down on October 23, 2026. Use gpt-image-2.6-sunburst or
            # gpt-image-2.6-flare instead.
            GPT_IMAGE_1 = :"gpt-image-1"
            # @deprecated Announced shutdown date: 2026-12-01. See
            # https://developers.openai.com/api/docs/deprecations for details and recommended
            # replacements.
            GPT_IMAGE_1_MINI = :"gpt-image-1-mini"
            # @deprecated Announced shutdown date: 2027-02-10. See
            # https://developers.openai.com/api/docs/deprecations for details and recommended
            # replacements.
            GPT_IMAGE_2 = :"gpt-image-2"
            # @deprecated Announced shutdown date: 2027-02-10. See
            # https://developers.openai.com/api/docs/deprecations for details and recommended
            # replacements.
            GPT_IMAGE_2_2026_04_21 = :"gpt-image-2-2026-04-21"
            GPT_IMAGE_2_5_SUNBURST = :"gpt-image-2.5-sunburst"
            GPT_IMAGE_2_5_SUNBURST_2026_09_08 = :"gpt-image-2.5-sunburst-2026-09-08"
            GPT_IMAGE_2_5_FLARE = :"gpt-image-2.5-flare"
            GPT_IMAGE_2_5_FLARE_2026_09_08 = :"gpt-image-2.5-flare-2026-09-08"
            GPT_IMAGE_2_6_SUNBURST = :"gpt-image-2.6-sunburst"
            GPT_IMAGE_2_6_FLARE = :"gpt-image-2.6-flare"
            # @deprecated Announced shutdown date: 2026-12-01. See
            # https://developers.openai.com/api/docs/deprecations for details and recommended
            # replacements.
            GPT_IMAGE_1_5 = :"gpt-image-1.5"
            # @deprecated Announced shutdown date: 2026-12-01. See
            # https://developers.openai.com/api/docs/deprecations for details and recommended
            # replacements.
            CHATGPT_IMAGE_LATEST = :"chatgpt-image-latest"

            # @!endgroup
          end

          # Moderation level for the generated image. Default: `auto`.
          #
          # @see OpenAI::Models::Responses::ToolDefinition::ImageGeneration#moderation
          module Moderation
            extend OpenAI::Internal::Type::Enum

            AUTO = :auto
            LOW = :low

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # The output format of the generated image. One of `png`, `webp`, `jpeg`, `gif`,
          # or `svg`. Default: `png`. GIF and SVG output require a model that supports the
          # selected format. GIF output does not support partial image streaming
          # (`partial_images` greater than `0`), `input_image_mask`, or custom
          # `output_compression`. Responses lifecycle events can still be streamed for GIF
          # output.
          #
          # @see OpenAI::Models::Responses::ToolDefinition::ImageGeneration#output_format
          module OutputFormat
            extend OpenAI::Internal::Type::Enum

            PNG = :png
            WEBP = :webp
            JPEG = :jpeg
            GIF = :gif
            SVG = :svg

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # Output quality defaults to `auto`. Choose `low`, `medium`, or `high`. GPT Image
          # 2.6 and 2.5 Sunburst and Flare also support `xhigh` and `max`.
          #
          # @see OpenAI::Models::Responses::ToolDefinition::ImageGeneration#quality
          module Quality
            extend OpenAI::Internal::Type::Enum

            LOW = :low
            MEDIUM = :medium
            HIGH = :high
            XHIGH = :xhigh
            MAX = :max
            AUTO = :auto

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # Use `auto` (default) or a standard size such as `1024x1024`, `1536x1024` or
          # `1024x1536`. Sunburst and Flare also support custom `WIDTHxHEIGHT` sizes such as
          # `1536x864`. The deprecated `gpt-image-2` and `gpt-image-2-2026-04-21` models
          # support custom sizes until their scheduled shutdown on February 10, 2027. Both
          # edges must be multiples of 16 and at most 3840 pixels. The aspect ratio must be
          # between 1:3 and 3:1, with 655,360 to 8,294,400 pixels in total. For GPT Image
          # 2.5, resolutions above `2560x1440` are experimental.
          #
          # @see OpenAI::Models::Responses::ToolDefinition::ImageGeneration#size
          module Size
            extend OpenAI::Internal::Type::Union

            variant String

            variant const: -> { OpenAI::Models::Responses::ToolDefinition::ImageGeneration::Size::SIZE_1024X1024 }

            variant const: -> { OpenAI::Models::Responses::ToolDefinition::ImageGeneration::Size::SIZE_1024X1536 }

            variant const: -> { OpenAI::Models::Responses::ToolDefinition::ImageGeneration::Size::SIZE_1536X1024 }

            variant const: -> { OpenAI::Models::Responses::ToolDefinition::ImageGeneration::Size::AUTO }

            # @!method self.variants
            #   @return [Array(String, Symbol)]

            define_sorbet_constant!(:Variants) do
              T.type_alias { T.any(String, OpenAI::Responses::ToolDefinition::ImageGeneration::Size::TaggedSymbol) }
            end

            # @!group

            SIZE_1024X1024 = :"1024x1024"
            SIZE_1024X1536 = :"1024x1536"
            SIZE_1536X1024 = :"1536x1024"
            AUTO = :auto

            # @!endgroup
          end

          # @see OpenAI::Models::Responses::ToolDefinition::ImageGeneration#svg
          class Svg < OpenAI::Internal::Type::BaseModel
            # @!attribute model
            #
            #   @return [String, nil]
            optional :model, String

            # @!attribute reasoning
            #   Reasoning effort for SVG authoring. When omitted, uses the author model's
            #   default in both Images and Responses.
            #
            #   @return [OpenAI::Models::Responses::ToolDefinition::ImageGeneration::Svg::Reasoning, nil]
            optional(
              :reasoning,
              -> {
                OpenAI::Responses::ToolDefinition::ImageGeneration::Svg::Reasoning
              },
              nil?: true
            )

            # @!method initialize(model: nil, reasoning: nil)
            #   SVG author model settings. Requires `output_format` to be `svg`. When SVG model
            #   selection is enabled, omitting this object uses the outer response model.
            #   Otherwise, the default SVG author is used and explicit model overrides are
            #   unavailable.
            #
            #   @param model [String]
            #
            #   @param reasoning [OpenAI::Models::Responses::ToolDefinition::ImageGeneration::Svg::Reasoning, nil]
            #     Reasoning effort for SVG authoring. When omitted, uses the author model's
            #     default in both Images and Responses.

            # @see OpenAI::Models::Responses::ToolDefinition::ImageGeneration::Svg#reasoning
            class Reasoning < OpenAI::Internal::Type::BaseModel
              # @!attribute effort
              #   Controls how much effort the model should spend on reasoning for this request.
              #
              #   @return [Symbol, OpenAI::Models::Responses::ToolDefinition::ImageGeneration::Svg::Reasoning::Effort, nil]
              optional :effort, enum: -> { OpenAI::Responses::ToolDefinition::ImageGeneration::Svg::Reasoning::Effort }

              # @!method initialize(effort: nil)
              #   Reasoning effort for SVG authoring. When omitted, uses the author model's
              #   default in both Images and Responses.
              #
              #   @param effort [Symbol, OpenAI::Models::Responses::ToolDefinition::ImageGeneration::Svg::Reasoning::Effort]
              #     Controls how much effort the model should spend on reasoning for this request.

              # Controls how much effort the model should spend on reasoning for this request.
              #
              # @see OpenAI::Models::Responses::ToolDefinition::ImageGeneration::Svg::Reasoning#effort
              module Effort
                extend OpenAI::Internal::Type::Enum

                NONE = :none
                MINIMAL = :minimal
                LOW = :low
                MEDIUM = :medium
                HIGH = :high
                XHIGH = :xhigh
                MAX = :max

                # @!method self.values
                #   @return [Array<Symbol>]
              end
            end
          end
        end

        # @!method self.variants
        #   @return [Array(OpenAI::Models::Responses::ToolDefinition::Function, OpenAI::Models::Responses::FileSearchTool, OpenAI::Models::Responses::ComputerTool, OpenAI::Models::Responses::ComputerUsePreviewTool, OpenAI::Models::Responses::ToolDefinition::Mcp, OpenAI::Models::Responses::ToolDefinition::CodeInterpreter, OpenAI::Models::Responses::ClockTool, OpenAI::Models::Responses::ToolDefinition::ProgrammaticToolCalling, OpenAI::Models::Responses::ToolDefinition::ImageGeneration, OpenAI::Models::Responses::FunctionShellTool, OpenAI::Models::Responses::CustomTool, OpenAI::Models::Responses::NamespaceTool, OpenAI::Models::Responses::ToolSearchTool, OpenAI::Models::Responses::ApplyPatchTool, OpenAI::Models::Responses::ResponseVideoReadTool, OpenAI::Models::Responses::WebSearchTool, OpenAI::Models::Responses::WebSearchPreviewTool)]
      end
    end
  end
end
