# typed: strong

module OpenAI
  module Models

    module Responses

      # A tool that can be used to generate a response.
      module ToolDefinition
        extend OpenAI::Internal::Type::Union

        Variants = T.type_alias do
          T.any(
            OpenAI::Responses::ToolDefinition::Function,
            OpenAI::Responses::FileSearchTool,
            OpenAI::Responses::ComputerTool,
            OpenAI::Responses::ComputerUsePreviewTool,
            OpenAI::Responses::ToolDefinition::Mcp,
            OpenAI::Responses::ToolDefinition::CodeInterpreter,
            OpenAI::Responses::ClockTool,
            OpenAI::Responses::ToolDefinition::ProgrammaticToolCalling,
            OpenAI::Responses::ToolDefinition::ImageGeneration,
            OpenAI::Responses::FunctionShellTool,
            OpenAI::Responses::CustomTool,
            OpenAI::Responses::NamespaceTool,
            OpenAI::Responses::ToolSearchTool,
            OpenAI::Responses::ApplyPatchTool,
            OpenAI::Responses::ResponseVideoReadTool,
            OpenAI::Responses::WebSearchTool,
            OpenAI::Responses::WebSearchPreviewTool
          )
        end

        class Function < OpenAI::Internal::Type::BaseModel
          OrHash = T.type_alias do
            T.any(
              OpenAI::Responses::ToolDefinition::Function,
              OpenAI::Internal::AnyHash
            )
          end

          sig { returns(String) }
          attr_accessor :name

          sig { returns(Symbol) }
          attr_accessor :type

          # The tool invocation context(s).
          sig { returns(T.nilable(T::Array[OpenAI::Responses::ToolDefinition::Function::AllowedCaller::OrSymbol])) }
          attr_accessor :allowed_callers

          # Whether the tool response can be returned asynchronously versus immediately
          # returned on next response creation.
          sig { returns(T.nilable(T::Boolean)) }
          attr_reader :async

          sig { params(async: T::Boolean).void }
          attr_writer :async

          # Whether this function should be deferred and discovered via tool search.
          sig { returns(T.nilable(T::Boolean)) }
          attr_reader :defer_loading

          sig { params(defer_loading: T::Boolean).void }
          attr_writer :defer_loading

          sig { returns(T.nilable(String)) }
          attr_accessor :description

          # A JSON Schema describing the JSON value encoded in string outputs for this
          # function tool. This does not describe content-array outputs.
          sig { returns(T.nilable(T::Hash[Symbol, T.anything])) }
          attr_accessor :output_schema

          sig { returns(T.nilable(T.anything)) }
          attr_accessor :parameters

          # Whether to enforce strict parameter validation. If omitted, Responses attempts
          # to use strict validation when the schema is compatible, and falls back to
          # non-strict validation otherwise.
          sig { returns(T.nilable(T::Boolean)) }
          attr_accessor :strict

          sig do
            params(

              name: String,

              allowed_callers: T.nilable(T::Array[OpenAI::Responses::ToolDefinition::Function::AllowedCaller::OrSymbol]),

              async: T::Boolean,

              defer_loading: T::Boolean,

              description: T.nilable(String),

              output_schema: T.nilable(T::Hash[Symbol, T.anything]),

              parameters: T.nilable(T.anything),

              strict: T.nilable(T::Boolean),

              type: Symbol
            )
              .returns(T.attached_class)
          end
          def self.new(

            name:,

            # The tool invocation context(s).
            allowed_callers: nil,

            # Whether the tool response can be returned asynchronously versus immediately
            # returned on next response creation.
            async: nil,

            # Whether this function should be deferred and discovered via tool search.
            defer_loading: nil,

            description: nil,

            # A JSON Schema describing the JSON value encoded in string outputs for this
            # function tool. This does not describe content-array outputs.
            output_schema: nil,

            parameters: nil,

            # Whether to enforce strict parameter validation. If omitted, Responses attempts
            # to use strict validation when the schema is compatible, and falls back to
            # non-strict validation otherwise.
            strict: nil,

            type: :function
          )
          end

          sig do
            override.returns(
              {
                name: String,
                type: Symbol,
                allowed_callers: T.nilable(
                  T::Array[OpenAI::Responses::ToolDefinition::Function::AllowedCaller::OrSymbol]
                ),
                async: T::Boolean,
                defer_loading: T::Boolean,
                description: T.nilable(String),
                output_schema: T.nilable(T::Hash[Symbol, T.anything]),
                parameters: T.nilable(T.anything),
                strict: T.nilable(T::Boolean)
              }
            )
          end
          def to_hash
          end

          module AllowedCaller
            extend OpenAI::Internal::Type::Enum

            TaggedSymbol = T.type_alias { T.all(Symbol, OpenAI::Responses::ToolDefinition::Function::AllowedCaller) }
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            DIRECT = T.let(:direct, OpenAI::Responses::ToolDefinition::Function::AllowedCaller::TaggedSymbol)
            PROGRAMMATIC = T.let(
              :programmatic,
              OpenAI::Responses::ToolDefinition::Function::AllowedCaller::TaggedSymbol
            )

            sig {
              override.returns(T::Array[OpenAI::Responses::ToolDefinition::Function::AllowedCaller::TaggedSymbol])
            }
            def self.values
            end
          end
        end

        class Mcp < OpenAI::Internal::Type::BaseModel
          OrHash = T.type_alias do
            T.any(
              OpenAI::Responses::ToolDefinition::Mcp,
              OpenAI::Internal::AnyHash
            )
          end

          # A label for this MCP server, used to identify it in tool calls.
          sig { returns(String) }
          attr_accessor :server_label

          # The type of the MCP tool. Always `mcp`.
          sig { returns(Symbol) }
          attr_accessor :type

          # The tool invocation context(s).
          sig { returns(T.nilable(T::Array[OpenAI::Responses::ToolDefinition::Mcp::AllowedCaller::OrSymbol])) }
          attr_accessor :allowed_callers

          # List of allowed tool names or a filter object.
          sig {
            returns(
              T.nilable(T.any(T::Array[String], OpenAI::Responses::ToolDefinition::Mcp::AllowedTools::McpToolFilter))
            )
          }
          attr_accessor :allowed_tools

          # An OAuth access token that can be used with a remote MCP server, either with a
          # custom MCP server URL or a service connector. Your application must handle the
          # OAuth authorization flow and provide the token here.
          sig { returns(T.nilable(String)) }
          attr_reader :authorization

          sig { params(authorization: String).void }
          attr_writer :authorization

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
          sig { returns(T.nilable(OpenAI::Responses::ToolDefinition::Mcp::ConnectorID::OrSymbol)) }
          attr_reader :connector_id

          sig { params(connector_id: OpenAI::Responses::ToolDefinition::Mcp::ConnectorID::OrSymbol).void }
          attr_writer :connector_id

          # Whether this MCP tool is deferred and discovered via tool search.
          sig { returns(T.nilable(T::Boolean)) }
          attr_reader :defer_loading

          sig { params(defer_loading: T::Boolean).void }
          attr_writer :defer_loading

          # Optional HTTP headers to send to the MCP server. Use for authentication or other
          # purposes.
          sig { returns(T.nilable(T::Hash[Symbol, String])) }
          attr_accessor :headers

          # Specify which of the MCP server's tools require approval.
          sig {
            returns(
              T.nilable(
                T.any(
                  OpenAI::Responses::ToolDefinition::Mcp::RequireApproval::McpToolApprovalFilter,
                  OpenAI::Responses::ToolDefinition::Mcp::RequireApproval::McpToolApprovalSetting::OrSymbol
                )
              )
            )
          }
          attr_accessor :require_approval

          # Optional description of the MCP server, used to provide more context.
          sig { returns(T.nilable(String)) }
          attr_reader :server_description

          sig { params(server_description: String).void }
          attr_writer :server_description

          # The URL for the MCP server. One of `server_url`, `connector_id`, or `tunnel_id`
          # must be provided.
          sig { returns(T.nilable(String)) }
          attr_reader :server_url

          sig { params(server_url: String).void }
          attr_writer :server_url

          # The Secure MCP Tunnel ID to use instead of a direct server URL. One of
          # `server_url`, `connector_id`, or `tunnel_id` must be provided.
          sig { returns(T.nilable(String)) }
          attr_reader :tunnel_id

          sig { params(tunnel_id: String).void }
          attr_writer :tunnel_id

          # Give the model access to additional tools via remote Model Context Protocol
          # (MCP) servers.
          # [Learn more about MCP](https://developers.openai.com/api/docs/guides/tools-connectors-mcp).
          sig do
            params(

              server_label: String,

              allowed_callers: T.nilable(T::Array[OpenAI::Responses::ToolDefinition::Mcp::AllowedCaller::OrSymbol]),

              allowed_tools: T.nilable(
                T.any(T::Array[String], OpenAI::Responses::ToolDefinition::Mcp::AllowedTools::McpToolFilter::OrHash)
              ),

              authorization: String,

              connector_id: OpenAI::Responses::ToolDefinition::Mcp::ConnectorID::OrSymbol,

              defer_loading: T::Boolean,

              headers: T.nilable(T::Hash[Symbol, String]),

              require_approval: T.nilable(
                T.any(
                  OpenAI::Responses::ToolDefinition::Mcp::RequireApproval::McpToolApprovalFilter::OrHash,
                  OpenAI::Responses::ToolDefinition::Mcp::RequireApproval::McpToolApprovalSetting::OrSymbol
                )
              ),

              server_description: String,

              server_url: String,

              tunnel_id: String,

              type: Symbol
            )
              .returns(T.attached_class)
          end
          def self.new(

            # A label for this MCP server, used to identify it in tool calls.
            server_label:,

            # The tool invocation context(s).
            allowed_callers: nil,

            # List of allowed tool names or a filter object.
            allowed_tools: nil,

            # An OAuth access token that can be used with a remote MCP server, either with a
            # custom MCP server URL or a service connector. Your application must handle the
            # OAuth authorization flow and provide the token here.
            authorization: nil,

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
            connector_id: nil,

            # Whether this MCP tool is deferred and discovered via tool search.
            defer_loading: nil,

            # Optional HTTP headers to send to the MCP server. Use for authentication or other
            # purposes.
            headers: nil,

            # Specify which of the MCP server's tools require approval.
            require_approval: nil,

            # Optional description of the MCP server, used to provide more context.
            server_description: nil,

            # The URL for the MCP server. One of `server_url`, `connector_id`, or `tunnel_id`
            # must be provided.
            server_url: nil,

            # The Secure MCP Tunnel ID to use instead of a direct server URL. One of
            # `server_url`, `connector_id`, or `tunnel_id` must be provided.
            tunnel_id: nil,

            # The type of the MCP tool. Always `mcp`.

            type: :mcp
          )
          end

          sig do
            override.returns(
              {
                server_label: String,
                type: Symbol,
                allowed_callers: T.nilable(T::Array[OpenAI::Responses::ToolDefinition::Mcp::AllowedCaller::OrSymbol]),
                allowed_tools: T.nilable(
                  T.any(T::Array[String], OpenAI::Responses::ToolDefinition::Mcp::AllowedTools::McpToolFilter)
                ),
                authorization: String,
                connector_id: OpenAI::Responses::ToolDefinition::Mcp::ConnectorID::OrSymbol,
                defer_loading: T::Boolean,
                headers: T.nilable(T::Hash[Symbol, String]),
                require_approval: T.nilable(
                  T.any(
                    OpenAI::Responses::ToolDefinition::Mcp::RequireApproval::McpToolApprovalFilter,
                    OpenAI::Responses::ToolDefinition::Mcp::RequireApproval::McpToolApprovalSetting::OrSymbol
                  )
                ),
                server_description: String,
                server_url: String,
                tunnel_id: String
              }
            )
          end
          def to_hash
          end

          module AllowedCaller
            extend OpenAI::Internal::Type::Enum

            TaggedSymbol = T.type_alias { T.all(Symbol, OpenAI::Responses::ToolDefinition::Mcp::AllowedCaller) }
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            DIRECT = T.let(:direct, OpenAI::Responses::ToolDefinition::Mcp::AllowedCaller::TaggedSymbol)
            PROGRAMMATIC = T.let(:programmatic, OpenAI::Responses::ToolDefinition::Mcp::AllowedCaller::TaggedSymbol)

            sig { override.returns(T::Array[OpenAI::Responses::ToolDefinition::Mcp::AllowedCaller::TaggedSymbol]) }
            def self.values
            end
          end

          # List of allowed tool names or a filter object.
          module AllowedTools
            extend OpenAI::Internal::Type::Union

            Variants = T.type_alias {
              T.any(T::Array[String], OpenAI::Responses::ToolDefinition::Mcp::AllowedTools::McpToolFilter)
            }

            class McpToolFilter < OpenAI::Internal::Type::BaseModel
              OrHash = T.type_alias do
                T.any(
                  OpenAI::Responses::ToolDefinition::Mcp::AllowedTools::McpToolFilter,
                  OpenAI::Internal::AnyHash
                )
              end

              # Indicates whether or not a tool modifies data or is read-only. If an MCP server
              # is
              # [annotated with `readOnlyHint`](https://modelcontextprotocol.io/specification/2025-06-18/schema#toolannotations-readonlyhint),
              # it will match this filter.
              sig { returns(T.nilable(T::Boolean)) }
              attr_reader :read_only

              sig { params(read_only: T::Boolean).void }
              attr_writer :read_only

              # List of allowed tool names.
              sig { returns(T.nilable(T::Array[String])) }
              attr_reader :tool_names

              sig { params(tool_names: T::Array[String]).void }
              attr_writer :tool_names

              # A filter object to specify which tools are allowed.
              sig do
                params(

                  read_only: T::Boolean,

                  tool_names: T::Array[String]
                )
                  .returns(T.attached_class)
              end
              def self.new(

                # Indicates whether or not a tool modifies data or is read-only. If an MCP server
                # is
                # [annotated with `readOnlyHint`](https://modelcontextprotocol.io/specification/2025-06-18/schema#toolannotations-readonlyhint),
                # it will match this filter.
                read_only: nil,

                # List of allowed tool names.

                tool_names: nil
              )
              end

              sig do
                override.returns(
                  {read_only: T::Boolean, tool_names: T::Array[String]}
                )
              end
              def to_hash
              end

            end

            sig { override.returns(T::Array[OpenAI::Responses::ToolDefinition::Mcp::AllowedTools::Variants]) }
            def self.variants
            end

            StringArray = T.let(
              OpenAI::Internal::Type::ArrayOf[String],
              OpenAI::Internal::Type::Converter
            )

          end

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
          module ConnectorID
            extend OpenAI::Internal::Type::Enum

            TaggedSymbol = T.type_alias { T.all(Symbol, OpenAI::Responses::ToolDefinition::Mcp::ConnectorID) }
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            CONNECTOR_DROPBOX = T.let(
              :connector_dropbox,
              OpenAI::Responses::ToolDefinition::Mcp::ConnectorID::TaggedSymbol
            )
            CONNECTOR_GMAIL = T.let(:connector_gmail, OpenAI::Responses::ToolDefinition::Mcp::ConnectorID::TaggedSymbol)
            CONNECTOR_GOOGLECALENDAR = T.let(
              :connector_googlecalendar,
              OpenAI::Responses::ToolDefinition::Mcp::ConnectorID::TaggedSymbol
            )
            CONNECTOR_GOOGLEDRIVE = T.let(
              :connector_googledrive,
              OpenAI::Responses::ToolDefinition::Mcp::ConnectorID::TaggedSymbol
            )
            CONNECTOR_MICROSOFTTEAMS = T.let(
              :connector_microsoftteams,
              OpenAI::Responses::ToolDefinition::Mcp::ConnectorID::TaggedSymbol
            )
            CONNECTOR_OUTLOOKCALENDAR = T.let(
              :connector_outlookcalendar,
              OpenAI::Responses::ToolDefinition::Mcp::ConnectorID::TaggedSymbol
            )
            CONNECTOR_OUTLOOKEMAIL = T.let(
              :connector_outlookemail,
              OpenAI::Responses::ToolDefinition::Mcp::ConnectorID::TaggedSymbol
            )
            CONNECTOR_SHAREPOINT = T.let(
              :connector_sharepoint,
              OpenAI::Responses::ToolDefinition::Mcp::ConnectorID::TaggedSymbol
            )

            sig { override.returns(T::Array[OpenAI::Responses::ToolDefinition::Mcp::ConnectorID::TaggedSymbol]) }
            def self.values
            end
          end

          # Specify which of the MCP server's tools require approval.
          module RequireApproval
            extend OpenAI::Internal::Type::Union

            Variants = T.type_alias {
              T.any(
                OpenAI::Responses::ToolDefinition::Mcp::RequireApproval::McpToolApprovalFilter,
                OpenAI::Responses::ToolDefinition::Mcp::RequireApproval::McpToolApprovalSetting::TaggedSymbol
              )
            }

            class McpToolApprovalFilter < OpenAI::Internal::Type::BaseModel
              OrHash = T.type_alias do
                T.any(
                  OpenAI::Responses::ToolDefinition::Mcp::RequireApproval::McpToolApprovalFilter,
                  OpenAI::Internal::AnyHash
                )
              end

              # A filter object to specify which tools are allowed.
              sig {
                returns(
                  T.nilable(OpenAI::Responses::ToolDefinition::Mcp::RequireApproval::McpToolApprovalFilter::Always)
                )
              }
              attr_reader :always

              sig {
                params(
                  always: OpenAI::Responses::ToolDefinition::Mcp::RequireApproval::McpToolApprovalFilter::Always::OrHash
                )
                  .void
              }
              attr_writer :always

              # A filter object to specify which tools are allowed.
              sig {
                returns(
                  T.nilable(OpenAI::Responses::ToolDefinition::Mcp::RequireApproval::McpToolApprovalFilter::Never)
                )
              }
              attr_reader :never

              sig {
                params(
                  never: OpenAI::Responses::ToolDefinition::Mcp::RequireApproval::McpToolApprovalFilter::Never::OrHash
                )
                  .void
              }
              attr_writer :never

              # Specify which of the MCP server's tools require approval. Can be `always`,
              # `never`, or a filter object associated with tools that require approval.
              sig do
                params(

                  always: OpenAI::Responses::ToolDefinition::Mcp::RequireApproval::McpToolApprovalFilter::Always::OrHash,

                  never: OpenAI::Responses::ToolDefinition::Mcp::RequireApproval::McpToolApprovalFilter::Never::OrHash
                )
                  .returns(T.attached_class)
              end
              def self.new(

                # A filter object to specify which tools are allowed.
                always: nil,

                # A filter object to specify which tools are allowed.

                never: nil
              )
              end

              sig do
                override.returns(
                  {
                    always: OpenAI::Responses::ToolDefinition::Mcp::RequireApproval::McpToolApprovalFilter::Always,
                    never: OpenAI::Responses::ToolDefinition::Mcp::RequireApproval::McpToolApprovalFilter::Never
                  }
                )
              end
              def to_hash
              end

              class Always < OpenAI::Internal::Type::BaseModel
                OrHash = T.type_alias do
                  T.any(
                    OpenAI::Responses::ToolDefinition::Mcp::RequireApproval::McpToolApprovalFilter::Always,
                    OpenAI::Internal::AnyHash
                  )
                end

                # Indicates whether or not a tool modifies data or is read-only. If an MCP server
                # is
                # [annotated with `readOnlyHint`](https://modelcontextprotocol.io/specification/2025-06-18/schema#toolannotations-readonlyhint),
                # it will match this filter.
                sig { returns(T.nilable(T::Boolean)) }
                attr_reader :read_only

                sig { params(read_only: T::Boolean).void }
                attr_writer :read_only

                # List of allowed tool names.
                sig { returns(T.nilable(T::Array[String])) }
                attr_reader :tool_names

                sig { params(tool_names: T::Array[String]).void }
                attr_writer :tool_names

                # A filter object to specify which tools are allowed.
                sig do
                  params(

                    read_only: T::Boolean,

                    tool_names: T::Array[String]
                  )
                    .returns(T.attached_class)
                end
                def self.new(

                  # Indicates whether or not a tool modifies data or is read-only. If an MCP server
                  # is
                  # [annotated with `readOnlyHint`](https://modelcontextprotocol.io/specification/2025-06-18/schema#toolannotations-readonlyhint),
                  # it will match this filter.
                  read_only: nil,

                  # List of allowed tool names.

                  tool_names: nil
                )
                end

                sig do
                  override.returns(
                    {read_only: T::Boolean, tool_names: T::Array[String]}
                  )
                end
                def to_hash
                end

              end

              class Never < OpenAI::Internal::Type::BaseModel
                OrHash = T.type_alias do
                  T.any(
                    OpenAI::Responses::ToolDefinition::Mcp::RequireApproval::McpToolApprovalFilter::Never,
                    OpenAI::Internal::AnyHash
                  )
                end

                # Indicates whether or not a tool modifies data or is read-only. If an MCP server
                # is
                # [annotated with `readOnlyHint`](https://modelcontextprotocol.io/specification/2025-06-18/schema#toolannotations-readonlyhint),
                # it will match this filter.
                sig { returns(T.nilable(T::Boolean)) }
                attr_reader :read_only

                sig { params(read_only: T::Boolean).void }
                attr_writer :read_only

                # List of allowed tool names.
                sig { returns(T.nilable(T::Array[String])) }
                attr_reader :tool_names

                sig { params(tool_names: T::Array[String]).void }
                attr_writer :tool_names

                # A filter object to specify which tools are allowed.
                sig do
                  params(

                    read_only: T::Boolean,

                    tool_names: T::Array[String]
                  )
                    .returns(T.attached_class)
                end
                def self.new(

                  # Indicates whether or not a tool modifies data or is read-only. If an MCP server
                  # is
                  # [annotated with `readOnlyHint`](https://modelcontextprotocol.io/specification/2025-06-18/schema#toolannotations-readonlyhint),
                  # it will match this filter.
                  read_only: nil,

                  # List of allowed tool names.

                  tool_names: nil
                )
                end

                sig do
                  override.returns(
                    {read_only: T::Boolean, tool_names: T::Array[String]}
                  )
                end
                def to_hash
                end

              end
            end

            # Specify a single approval policy for all tools. One of `always` or `never`. When
            # set to `always`, all tools will require approval. When set to `never`, all tools
            # will not require approval.
            module McpToolApprovalSetting
              extend OpenAI::Internal::Type::Enum

              TaggedSymbol = T.type_alias {
                T.all(Symbol, OpenAI::Responses::ToolDefinition::Mcp::RequireApproval::McpToolApprovalSetting)
              }
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              ALWAYS = T.let(
                :always,
                OpenAI::Responses::ToolDefinition::Mcp::RequireApproval::McpToolApprovalSetting::TaggedSymbol
              )
              NEVER = T.let(
                :never,
                OpenAI::Responses::ToolDefinition::Mcp::RequireApproval::McpToolApprovalSetting::TaggedSymbol
              )

              sig {
                override.returns(
                  T::Array[
                    OpenAI::Responses::ToolDefinition::Mcp::RequireApproval::McpToolApprovalSetting::TaggedSymbol
                  ]
                )
              }
              def self.values
              end
            end

            sig { override.returns(T::Array[OpenAI::Responses::ToolDefinition::Mcp::RequireApproval::Variants]) }
            def self.variants
            end

          end
        end

        class CodeInterpreter < OpenAI::Internal::Type::BaseModel
          OrHash = T.type_alias do
            T.any(
              OpenAI::Responses::ToolDefinition::CodeInterpreter,
              OpenAI::Internal::AnyHash
            )
          end

          # The code interpreter container. Can be a container ID or an object that
          # specifies uploaded file IDs to make available to your code, along with an
          # optional `memory_limit` setting.
          sig {
            returns(
              T.any(String, OpenAI::Responses::ToolDefinition::CodeInterpreter::Container::CodeInterpreterToolAuto)
            )
          }
          attr_accessor :container

          # The type of the code interpreter tool. Always `code_interpreter`.
          sig { returns(Symbol) }
          attr_accessor :type

          # The tool invocation context(s).
          sig {
            returns(T.nilable(T::Array[OpenAI::Responses::ToolDefinition::CodeInterpreter::AllowedCaller::OrSymbol]))
          }
          attr_accessor :allowed_callers

          # A tool that runs Python code to help generate a response to a prompt.
          sig do
            params(

              container: T.any(
                String,
                OpenAI::Responses::ToolDefinition::CodeInterpreter::Container::CodeInterpreterToolAuto::OrHash
              ),

              allowed_callers: T.nilable(
                T::Array[OpenAI::Responses::ToolDefinition::CodeInterpreter::AllowedCaller::OrSymbol]
              ),

              type: Symbol
            )
              .returns(T.attached_class)
          end
          def self.new(

            # The code interpreter container. Can be a container ID or an object that
            # specifies uploaded file IDs to make available to your code, along with an
            # optional `memory_limit` setting.
            container:,

            # The tool invocation context(s).
            allowed_callers: nil,

            # The type of the code interpreter tool. Always `code_interpreter`.

            type: :code_interpreter
          )
          end

          sig do
            override.returns(
              {
                container: T.any(
                  String,
                  OpenAI::Responses::ToolDefinition::CodeInterpreter::Container::CodeInterpreterToolAuto
                ),
                type: Symbol,
                allowed_callers: T.nilable(
                  T::Array[OpenAI::Responses::ToolDefinition::CodeInterpreter::AllowedCaller::OrSymbol]
                )
              }
            )
          end
          def to_hash
          end

          # The code interpreter container. Can be a container ID or an object that
          # specifies uploaded file IDs to make available to your code, along with an
          # optional `memory_limit` setting.
          module Container
            extend OpenAI::Internal::Type::Union

            Variants = T.type_alias {
              T.any(String, OpenAI::Responses::ToolDefinition::CodeInterpreter::Container::CodeInterpreterToolAuto)
            }

            class CodeInterpreterToolAuto < OpenAI::Internal::Type::BaseModel
              OrHash = T.type_alias do
                T.any(
                  OpenAI::Responses::ToolDefinition::CodeInterpreter::Container::CodeInterpreterToolAuto,
                  OpenAI::Internal::AnyHash
                )
              end

              # Always `auto`.
              sig { returns(Symbol) }
              attr_accessor :type

              # An optional list of uploaded files to make available to your code.
              sig { returns(T.nilable(T::Array[String])) }
              attr_reader :file_ids

              sig { params(file_ids: T::Array[String]).void }
              attr_writer :file_ids

              # The memory limit for the code interpreter container.
              sig {
                returns(
                  T.nilable(
                    OpenAI::Responses::ToolDefinition::CodeInterpreter::Container::CodeInterpreterToolAuto::MemoryLimit::OrSymbol
                  )
                )
              }
              attr_accessor :memory_limit

              # Network access policy for the container.
              sig {
                returns(
                  T.nilable(
                    T.any(
                      OpenAI::Responses::ContainerNetworkPolicyDisabled,
                      OpenAI::Responses::ContainerNetworkPolicyAllowlist
                    )
                  )
                )
              }
              attr_reader :network_policy

              sig {
                params(
                  network_policy: T.any(
                    OpenAI::Responses::ContainerNetworkPolicyDisabled::OrHash,
                    OpenAI::Responses::ContainerNetworkPolicyAllowlist::OrHash
                  )
                )
                  .void
              }
              attr_writer :network_policy

              # Configuration for a code interpreter container. Optionally specify the IDs of
              # the files to run the code on.
              sig do
                params(

                  file_ids: T::Array[String],

                  memory_limit: T.nilable(
                    OpenAI::Responses::ToolDefinition::CodeInterpreter::Container::CodeInterpreterToolAuto::MemoryLimit::OrSymbol
                  ),

                  network_policy: T.any(
                    OpenAI::Responses::ContainerNetworkPolicyDisabled::OrHash,
                    OpenAI::Responses::ContainerNetworkPolicyAllowlist::OrHash
                  ),

                  type: Symbol
                )
                  .returns(T.attached_class)
              end
              def self.new(

                # An optional list of uploaded files to make available to your code.
                file_ids: nil,

                # The memory limit for the code interpreter container.
                memory_limit: nil,

                # Network access policy for the container.
                network_policy: nil,

                # Always `auto`.

                type: :auto
              )
              end

              sig do
                override.returns(
                  {
                    type: Symbol,
                    file_ids: T::Array[String],
                    memory_limit: T.nilable(
                      OpenAI::Responses::ToolDefinition::CodeInterpreter::Container::CodeInterpreterToolAuto::MemoryLimit::OrSymbol
                    ),
                    network_policy: T.any(
                      OpenAI::Responses::ContainerNetworkPolicyDisabled,
                      OpenAI::Responses::ContainerNetworkPolicyAllowlist
                    )
                  }
                )
              end
              def to_hash
              end

              # The memory limit for the code interpreter container.
              module MemoryLimit
                extend OpenAI::Internal::Type::Enum

                TaggedSymbol = T.type_alias {
                  T.all(
                    Symbol,
                    OpenAI::Responses::ToolDefinition::CodeInterpreter::Container::CodeInterpreterToolAuto::MemoryLimit
                  )
                }
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                MEMORY_LIMIT_1G = T.let(
                  :"1g",
                  OpenAI::Responses::ToolDefinition::CodeInterpreter::Container::CodeInterpreterToolAuto::MemoryLimit::TaggedSymbol
                )
                MEMORY_LIMIT_4G = T.let(
                  :"4g",
                  OpenAI::Responses::ToolDefinition::CodeInterpreter::Container::CodeInterpreterToolAuto::MemoryLimit::TaggedSymbol
                )
                MEMORY_LIMIT_16G = T.let(
                  :"16g",
                  OpenAI::Responses::ToolDefinition::CodeInterpreter::Container::CodeInterpreterToolAuto::MemoryLimit::TaggedSymbol
                )
                MEMORY_LIMIT_64G = T.let(
                  :"64g",
                  OpenAI::Responses::ToolDefinition::CodeInterpreter::Container::CodeInterpreterToolAuto::MemoryLimit::TaggedSymbol
                )

                sig {
                  override.returns(
                    T::Array[
                      OpenAI::Responses::ToolDefinition::CodeInterpreter::Container::CodeInterpreterToolAuto::MemoryLimit::TaggedSymbol
                    ]
                  )
                }
                def self.values
                end
              end

              # Network access policy for the container.
              module NetworkPolicy
                extend OpenAI::Internal::Type::Union

                Variants = T.type_alias {
                  T.any(
                    OpenAI::Responses::ContainerNetworkPolicyDisabled,
                    OpenAI::Responses::ContainerNetworkPolicyAllowlist
                  )
                }

                sig {
                  override.returns(
                    T::Array[
                      OpenAI::Responses::ToolDefinition::CodeInterpreter::Container::CodeInterpreterToolAuto::NetworkPolicy::Variants
                    ]
                  )
                }
                def self.variants
                end

              end
            end

            sig { override.returns(T::Array[OpenAI::Responses::ToolDefinition::CodeInterpreter::Container::Variants]) }
            def self.variants
            end

          end

          module AllowedCaller
            extend OpenAI::Internal::Type::Enum

            TaggedSymbol = T.type_alias {
              T.all(Symbol, OpenAI::Responses::ToolDefinition::CodeInterpreter::AllowedCaller)
            }
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            DIRECT = T.let(:direct, OpenAI::Responses::ToolDefinition::CodeInterpreter::AllowedCaller::TaggedSymbol)
            PROGRAMMATIC = T.let(
              :programmatic,
              OpenAI::Responses::ToolDefinition::CodeInterpreter::AllowedCaller::TaggedSymbol
            )

            sig {
              override.returns(
                T::Array[OpenAI::Responses::ToolDefinition::CodeInterpreter::AllowedCaller::TaggedSymbol]
              )
            }
            def self.values
            end
          end
        end

        class ProgrammaticToolCalling < OpenAI::Internal::Type::BaseModel
          OrHash = T.type_alias do
            T.any(
              OpenAI::Responses::ToolDefinition::ProgrammaticToolCalling,
              OpenAI::Internal::AnyHash
            )
          end

          # The type of the tool. Always `programmatic_tool_calling`.
          sig { returns(Symbol) }
          attr_accessor :type

          sig do
            params(

              type: Symbol
            )
              .returns(T.attached_class)
          end
          def self.new(

            # The type of the tool. Always `programmatic_tool_calling`.

            type: :programmatic_tool_calling
          )
          end

          sig do
            override.returns(
              {type: Symbol}
            )
          end
          def to_hash
          end

        end

        class ImageGeneration < OpenAI::Internal::Type::BaseModel
          OrHash = T.type_alias do
            T.any(
              OpenAI::Responses::ToolDefinition::ImageGeneration,
              OpenAI::Internal::AnyHash
            )
          end

          # The type of the image generation tool. Always `image_generation`.
          sig { returns(Symbol) }
          attr_accessor :type

          # Whether to generate a new image or edit an existing image. Default: `auto`.
          sig { returns(T.nilable(OpenAI::Responses::ToolDefinition::ImageGeneration::Action::OrSymbol)) }
          attr_reader :action

          sig { params(action: OpenAI::Responses::ToolDefinition::ImageGeneration::Action::OrSymbol).void }
          attr_writer :action

          # Allows to set transparency for the background of the generated image(s). Must be
          # one of `transparent`, `opaque`, or `auto` (default value). When `auto` is used,
          # the model will automatically determine the best background for the image.
          #
          # `gpt-image-2.5-sunburst` and `gpt-image-2.5-flare`, including their `2026-09-08`
          # snapshots, support `opaque` and `transparent` backgrounds. Transparent
          # backgrounds are available for supported GPT Image models. For `gpt-image-2` and
          # `gpt-image-2-2026-04-21`, this support is in preview. When using `transparent`,
          # set the output format to `png` or `webp`.
          sig { returns(T.nilable(OpenAI::Responses::ToolDefinition::ImageGeneration::Background::OrSymbol)) }
          attr_reader :background

          sig { params(background: OpenAI::Responses::ToolDefinition::ImageGeneration::Background::OrSymbol).void }
          attr_writer :background

          # Computation spent planning the image, independently of rendering quality.
          # Overrides the outer response's `reasoning.effort` for image generation. When
          # omitted, inherits a supported outer reasoning effort or uses the image model's
          # configured default. For SVG output, controls the reference image, not the SVG
          # author's reasoning.
          sig { returns(T.nilable(OpenAI::Responses::ToolDefinition::ImageGeneration::Complexity::OrSymbol)) }
          attr_reader :complexity

          sig { params(complexity: OpenAI::Responses::ToolDefinition::ImageGeneration::Complexity::OrSymbol).void }
          attr_writer :complexity

          # Number of GIF frames. Requires `output_format` to be `gif`. Default: 9.
          sig { returns(T.nilable(Integer)) }
          attr_reader :frame_count

          sig { params(frame_count: Integer).void }
          attr_writer :frame_count

          # Duration of each GIF frame in milliseconds, rounded to 10 ms. Requires
          # `output_format` to be `gif`. Default: 200.
          sig { returns(T.nilable(Integer)) }
          attr_reader :frame_duration_ms

          sig { params(frame_duration_ms: Integer).void }
          attr_writer :frame_duration_ms

          # Legacy control for matching the style and features of input images. Omit this
          # parameter for GPT Image 2 and later.
          sig { returns(T.nilable(OpenAI::Responses::ToolDefinition::ImageGeneration::InputFidelity::OrSymbol)) }
          attr_accessor :input_fidelity

          # Optional mask for inpainting. Contains `image_url` (string, optional) and
          # `file_id` (string, optional).
          sig { returns(T.nilable(OpenAI::Responses::ToolDefinition::ImageGeneration::InputImageMask)) }
          attr_reader :input_image_mask

          sig {
            params(input_image_mask: OpenAI::Responses::ToolDefinition::ImageGeneration::InputImageMask::OrHash).void
          }
          attr_writer :input_image_mask

          # Use `gpt-image-2.6-flare` for quick iterations or `gpt-image-2.6-sunburst` for
          # fine detail. The default is `gpt-image-2.6-sunburst`.
          sig {
            returns(T.nilable(T.any(String, OpenAI::Responses::ToolDefinition::ImageGeneration::Model::OrSymbol)))
          }
          attr_reader :model

          sig {
            params(model: T.any(String, OpenAI::Responses::ToolDefinition::ImageGeneration::Model::OrSymbol)).void
          }
          attr_writer :model

          # Moderation level for the generated image. Default: `auto`.
          sig { returns(T.nilable(OpenAI::Responses::ToolDefinition::ImageGeneration::Moderation::OrSymbol)) }
          attr_reader :moderation

          sig { params(moderation: OpenAI::Responses::ToolDefinition::ImageGeneration::Moderation::OrSymbol).void }
          attr_writer :moderation

          # Compression level for the output image. Default: 100.
          sig { returns(T.nilable(Integer)) }
          attr_reader :output_compression

          sig { params(output_compression: Integer).void }
          attr_writer :output_compression

          # The output format of the generated image. One of `png`, `webp`, `jpeg`, `gif`,
          # or `svg`. Default: `png`. GIF and SVG output require a model that supports the
          # selected format. GIF output does not support partial image streaming
          # (`partial_images` greater than `0`), `input_image_mask`, or custom
          # `output_compression`. Responses lifecycle events can still be streamed for GIF
          # output.
          sig { returns(T.nilable(OpenAI::Responses::ToolDefinition::ImageGeneration::OutputFormat::OrSymbol)) }
          attr_reader :output_format

          sig {
            params(output_format: OpenAI::Responses::ToolDefinition::ImageGeneration::OutputFormat::OrSymbol).void
          }
          attr_writer :output_format

          # Number of partial images to generate in streaming mode, from 0 (default value)
          # to 3.
          sig { returns(T.nilable(Integer)) }
          attr_reader :partial_images

          sig { params(partial_images: Integer).void }
          attr_writer :partial_images

          # Output quality defaults to `auto`. Choose `low`, `medium`, or `high`. GPT Image
          # 2.6 and 2.5 Sunburst and Flare also support `xhigh` and `max`.
          sig { returns(T.nilable(OpenAI::Responses::ToolDefinition::ImageGeneration::Quality::OrSymbol)) }
          attr_reader :quality

          sig { params(quality: OpenAI::Responses::ToolDefinition::ImageGeneration::Quality::OrSymbol).void }
          attr_writer :quality

          # Use `auto` (default) or a standard size such as `1024x1024`, `1536x1024` or
          # `1024x1536`. Sunburst and Flare also support custom `WIDTHxHEIGHT` sizes such as
          # `1536x864`. The deprecated `gpt-image-2` and `gpt-image-2-2026-04-21` models
          # support custom sizes until their scheduled shutdown on February 10, 2027. Both
          # edges must be multiples of 16 and at most 3840 pixels. The aspect ratio must be
          # between 1:3 and 3:1, with 655,360 to 8,294,400 pixels in total. For GPT Image
          # 2.5, resolutions above `2560x1440` are experimental.
          sig { returns(T.nilable(T.any(String, OpenAI::Responses::ToolDefinition::ImageGeneration::Size::OrSymbol))) }
          attr_reader :size

          sig { params(size: T.any(String, OpenAI::Responses::ToolDefinition::ImageGeneration::Size::OrSymbol)).void }
          attr_writer :size

          # SVG author model settings. Requires `output_format` to be `svg`. When SVG model
          # selection is enabled, omitting this object uses the outer response model.
          # Otherwise, the default SVG author is used and explicit model overrides are
          # unavailable.
          sig { returns(T.nilable(OpenAI::Responses::ToolDefinition::ImageGeneration::Svg)) }
          attr_reader :svg

          sig { params(svg: OpenAI::Responses::ToolDefinition::ImageGeneration::Svg::OrHash).void }
          attr_writer :svg

          # A tool that generates images using the GPT image models.
          sig do
            params(

              action: OpenAI::Responses::ToolDefinition::ImageGeneration::Action::OrSymbol,

              background: OpenAI::Responses::ToolDefinition::ImageGeneration::Background::OrSymbol,

              complexity: OpenAI::Responses::ToolDefinition::ImageGeneration::Complexity::OrSymbol,

              frame_count: Integer,

              frame_duration_ms: Integer,

              input_fidelity: T.nilable(OpenAI::Responses::ToolDefinition::ImageGeneration::InputFidelity::OrSymbol),

              input_image_mask: OpenAI::Responses::ToolDefinition::ImageGeneration::InputImageMask::OrHash,

              model: T.any(String, OpenAI::Responses::ToolDefinition::ImageGeneration::Model::OrSymbol),

              moderation: OpenAI::Responses::ToolDefinition::ImageGeneration::Moderation::OrSymbol,

              output_compression: Integer,

              output_format: OpenAI::Responses::ToolDefinition::ImageGeneration::OutputFormat::OrSymbol,

              partial_images: Integer,

              quality: OpenAI::Responses::ToolDefinition::ImageGeneration::Quality::OrSymbol,

              size: T.any(String, OpenAI::Responses::ToolDefinition::ImageGeneration::Size::OrSymbol),

              svg: OpenAI::Responses::ToolDefinition::ImageGeneration::Svg::OrHash,

              type: Symbol
            )
              .returns(T.attached_class)
          end
          def self.new(

            # Whether to generate a new image or edit an existing image. Default: `auto`.
            action: nil,

            # Allows to set transparency for the background of the generated image(s). Must be
            # one of `transparent`, `opaque`, or `auto` (default value). When `auto` is used,
            # the model will automatically determine the best background for the image.
            #
            # `gpt-image-2.5-sunburst` and `gpt-image-2.5-flare`, including their `2026-09-08`
            # snapshots, support `opaque` and `transparent` backgrounds. Transparent
            # backgrounds are available for supported GPT Image models. For `gpt-image-2` and
            # `gpt-image-2-2026-04-21`, this support is in preview. When using `transparent`,
            # set the output format to `png` or `webp`.
            background: nil,

            # Computation spent planning the image, independently of rendering quality.
            # Overrides the outer response's `reasoning.effort` for image generation. When
            # omitted, inherits a supported outer reasoning effort or uses the image model's
            # configured default. For SVG output, controls the reference image, not the SVG
            # author's reasoning.
            complexity: nil,

            # Number of GIF frames. Requires `output_format` to be `gif`. Default: 9.
            frame_count: nil,

            # Duration of each GIF frame in milliseconds, rounded to 10 ms. Requires
            # `output_format` to be `gif`. Default: 200.
            frame_duration_ms: nil,

            # Legacy control for matching the style and features of input images. Omit this
            # parameter for GPT Image 2 and later.
            input_fidelity: nil,

            # Optional mask for inpainting. Contains `image_url` (string, optional) and
            # `file_id` (string, optional).
            input_image_mask: nil,

            # Use `gpt-image-2.6-flare` for quick iterations or `gpt-image-2.6-sunburst` for
            # fine detail. The default is `gpt-image-2.6-sunburst`.
            model: nil,

            # Moderation level for the generated image. Default: `auto`.
            moderation: nil,

            # Compression level for the output image. Default: 100.
            output_compression: nil,

            # The output format of the generated image. One of `png`, `webp`, `jpeg`, `gif`,
            # or `svg`. Default: `png`. GIF and SVG output require a model that supports the
            # selected format. GIF output does not support partial image streaming
            # (`partial_images` greater than `0`), `input_image_mask`, or custom
            # `output_compression`. Responses lifecycle events can still be streamed for GIF
            # output.
            output_format: nil,

            # Number of partial images to generate in streaming mode, from 0 (default value)
            # to 3.
            partial_images: nil,

            # Output quality defaults to `auto`. Choose `low`, `medium`, or `high`. GPT Image
            # 2.6 and 2.5 Sunburst and Flare also support `xhigh` and `max`.
            quality: nil,

            # Use `auto` (default) or a standard size such as `1024x1024`, `1536x1024` or
            # `1024x1536`. Sunburst and Flare also support custom `WIDTHxHEIGHT` sizes such as
            # `1536x864`. The deprecated `gpt-image-2` and `gpt-image-2-2026-04-21` models
            # support custom sizes until their scheduled shutdown on February 10, 2027. Both
            # edges must be multiples of 16 and at most 3840 pixels. The aspect ratio must be
            # between 1:3 and 3:1, with 655,360 to 8,294,400 pixels in total. For GPT Image
            # 2.5, resolutions above `2560x1440` are experimental.
            size: nil,

            # SVG author model settings. Requires `output_format` to be `svg`. When SVG model
            # selection is enabled, omitting this object uses the outer response model.
            # Otherwise, the default SVG author is used and explicit model overrides are
            # unavailable.
            svg: nil,

            # The type of the image generation tool. Always `image_generation`.

            type: :image_generation
          )
          end

          sig do
            override.returns(
              {
                type: Symbol,
                action: OpenAI::Responses::ToolDefinition::ImageGeneration::Action::OrSymbol,
                background: OpenAI::Responses::ToolDefinition::ImageGeneration::Background::OrSymbol,
                complexity: OpenAI::Responses::ToolDefinition::ImageGeneration::Complexity::OrSymbol,
                frame_count: Integer,
                frame_duration_ms: Integer,
                input_fidelity: T.nilable(OpenAI::Responses::ToolDefinition::ImageGeneration::InputFidelity::OrSymbol),
                input_image_mask: OpenAI::Responses::ToolDefinition::ImageGeneration::InputImageMask,
                model: T.any(String, OpenAI::Responses::ToolDefinition::ImageGeneration::Model::OrSymbol),
                moderation: OpenAI::Responses::ToolDefinition::ImageGeneration::Moderation::OrSymbol,
                output_compression: Integer,
                output_format: OpenAI::Responses::ToolDefinition::ImageGeneration::OutputFormat::OrSymbol,
                partial_images: Integer,
                quality: OpenAI::Responses::ToolDefinition::ImageGeneration::Quality::OrSymbol,
                size: T.any(String, OpenAI::Responses::ToolDefinition::ImageGeneration::Size::OrSymbol),
                svg: OpenAI::Responses::ToolDefinition::ImageGeneration::Svg
              }
            )
          end
          def to_hash
          end

          # Whether to generate a new image or edit an existing image. Default: `auto`.
          module Action
            extend OpenAI::Internal::Type::Enum

            TaggedSymbol = T.type_alias { T.all(Symbol, OpenAI::Responses::ToolDefinition::ImageGeneration::Action) }
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            GENERATE = T.let(:generate, OpenAI::Responses::ToolDefinition::ImageGeneration::Action::TaggedSymbol)
            EDIT = T.let(:edit, OpenAI::Responses::ToolDefinition::ImageGeneration::Action::TaggedSymbol)
            AUTO = T.let(:auto, OpenAI::Responses::ToolDefinition::ImageGeneration::Action::TaggedSymbol)

            sig {
              override.returns(T::Array[OpenAI::Responses::ToolDefinition::ImageGeneration::Action::TaggedSymbol])
            }
            def self.values
            end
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
          module Background
            extend OpenAI::Internal::Type::Enum

            TaggedSymbol = T.type_alias {
              T.all(Symbol, OpenAI::Responses::ToolDefinition::ImageGeneration::Background)
            }
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            TRANSPARENT = T.let(
              :transparent,
              OpenAI::Responses::ToolDefinition::ImageGeneration::Background::TaggedSymbol
            )
            OPAQUE = T.let(:opaque, OpenAI::Responses::ToolDefinition::ImageGeneration::Background::TaggedSymbol)
            AUTO = T.let(:auto, OpenAI::Responses::ToolDefinition::ImageGeneration::Background::TaggedSymbol)

            sig {
              override.returns(T::Array[OpenAI::Responses::ToolDefinition::ImageGeneration::Background::TaggedSymbol])
            }
            def self.values
            end
          end

          # Computation spent planning the image, independently of rendering quality.
          # Overrides the outer response's `reasoning.effort` for image generation. When
          # omitted, inherits a supported outer reasoning effort or uses the image model's
          # configured default. For SVG output, controls the reference image, not the SVG
          # author's reasoning.
          module Complexity
            extend OpenAI::Internal::Type::Enum

            TaggedSymbol = T.type_alias {
              T.all(Symbol, OpenAI::Responses::ToolDefinition::ImageGeneration::Complexity)
            }
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            LOW = T.let(:low, OpenAI::Responses::ToolDefinition::ImageGeneration::Complexity::TaggedSymbol)
            MEDIUM = T.let(:medium, OpenAI::Responses::ToolDefinition::ImageGeneration::Complexity::TaggedSymbol)
            HIGH = T.let(:high, OpenAI::Responses::ToolDefinition::ImageGeneration::Complexity::TaggedSymbol)

            sig {
              override.returns(T::Array[OpenAI::Responses::ToolDefinition::ImageGeneration::Complexity::TaggedSymbol])
            }
            def self.values
            end
          end

          # Legacy control for matching the style and features of input images. Omit this
          # parameter for GPT Image 2 and later.
          module InputFidelity
            extend OpenAI::Internal::Type::Enum

            TaggedSymbol = T.type_alias {
              T.all(Symbol, OpenAI::Responses::ToolDefinition::ImageGeneration::InputFidelity)
            }
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            HIGH = T.let(:high, OpenAI::Responses::ToolDefinition::ImageGeneration::InputFidelity::TaggedSymbol)
            LOW = T.let(:low, OpenAI::Responses::ToolDefinition::ImageGeneration::InputFidelity::TaggedSymbol)

            sig {
              override.returns(
                T::Array[OpenAI::Responses::ToolDefinition::ImageGeneration::InputFidelity::TaggedSymbol]
              )
            }
            def self.values
            end
          end

          class InputImageMask < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Responses::ToolDefinition::ImageGeneration::InputImageMask,
                OpenAI::Internal::AnyHash
              )
            end

            # File ID for the mask image.
            sig { returns(T.nilable(String)) }
            attr_reader :file_id

            sig { params(file_id: String).void }
            attr_writer :file_id

            # Base64-encoded mask image.
            sig { returns(T.nilable(String)) }
            attr_reader :image_url

            sig { params(image_url: String).void }
            attr_writer :image_url

            # Optional mask for inpainting. Contains `image_url` (string, optional) and
            # `file_id` (string, optional).
            sig do
              params(

                file_id: String,

                image_url: String
              )
                .returns(T.attached_class)
            end
            def self.new(

              # File ID for the mask image.
              file_id: nil,

              # Base64-encoded mask image.

              image_url: nil
            )
            end

            sig do
              override.returns(
                {file_id: String, image_url: String}
              )
            end
            def to_hash
            end

          end

          # Use `gpt-image-2.6-flare` for quick iterations or `gpt-image-2.6-sunburst` for
          # fine detail. The default is `gpt-image-2.6-sunburst`.
          module Model
            extend OpenAI::Internal::Type::Union

            Variants = T.type_alias {
              T.any(String, OpenAI::Responses::ToolDefinition::ImageGeneration::Model::TaggedSymbol)
            }

            sig { override.returns(T::Array[OpenAI::Responses::ToolDefinition::ImageGeneration::Model::Variants]) }
            def self.variants
            end

            TaggedSymbol = T.type_alias do
              T.all(Symbol, OpenAI::Responses::ToolDefinition::ImageGeneration::Model)
            end

            OrSymbol = T.type_alias { T.any(Symbol, String) }

            GPT_IMAGE_1 = T.let(:"gpt-image-1", OpenAI::Responses::ToolDefinition::ImageGeneration::Model::TaggedSymbol)
            GPT_IMAGE_1_MINI = T.let(
              :"gpt-image-1-mini",
              OpenAI::Responses::ToolDefinition::ImageGeneration::Model::TaggedSymbol
            )
            GPT_IMAGE_2 = T.let(:"gpt-image-2", OpenAI::Responses::ToolDefinition::ImageGeneration::Model::TaggedSymbol)
            GPT_IMAGE_2_2026_04_21 = T.let(
              :"gpt-image-2-2026-04-21",
              OpenAI::Responses::ToolDefinition::ImageGeneration::Model::TaggedSymbol
            )
            GPT_IMAGE_2_5_SUNBURST = T.let(
              :"gpt-image-2.5-sunburst",
              OpenAI::Responses::ToolDefinition::ImageGeneration::Model::TaggedSymbol
            )
            GPT_IMAGE_2_5_SUNBURST_2026_09_08 = T.let(
              :"gpt-image-2.5-sunburst-2026-09-08",
              OpenAI::Responses::ToolDefinition::ImageGeneration::Model::TaggedSymbol
            )
            GPT_IMAGE_2_5_FLARE = T.let(
              :"gpt-image-2.5-flare",
              OpenAI::Responses::ToolDefinition::ImageGeneration::Model::TaggedSymbol
            )
            GPT_IMAGE_2_5_FLARE_2026_09_08 = T.let(
              :"gpt-image-2.5-flare-2026-09-08",
              OpenAI::Responses::ToolDefinition::ImageGeneration::Model::TaggedSymbol
            )
            GPT_IMAGE_2_6_SUNBURST = T.let(
              :"gpt-image-2.6-sunburst",
              OpenAI::Responses::ToolDefinition::ImageGeneration::Model::TaggedSymbol
            )
            GPT_IMAGE_2_6_FLARE = T.let(
              :"gpt-image-2.6-flare",
              OpenAI::Responses::ToolDefinition::ImageGeneration::Model::TaggedSymbol
            )
            GPT_IMAGE_1_5 = T.let(
              :"gpt-image-1.5",
              OpenAI::Responses::ToolDefinition::ImageGeneration::Model::TaggedSymbol
            )
            CHATGPT_IMAGE_LATEST = T.let(
              :"chatgpt-image-latest",
              OpenAI::Responses::ToolDefinition::ImageGeneration::Model::TaggedSymbol
            )

          end

          # Moderation level for the generated image. Default: `auto`.
          module Moderation
            extend OpenAI::Internal::Type::Enum

            TaggedSymbol = T.type_alias {
              T.all(Symbol, OpenAI::Responses::ToolDefinition::ImageGeneration::Moderation)
            }
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            AUTO = T.let(:auto, OpenAI::Responses::ToolDefinition::ImageGeneration::Moderation::TaggedSymbol)
            LOW = T.let(:low, OpenAI::Responses::ToolDefinition::ImageGeneration::Moderation::TaggedSymbol)

            sig {
              override.returns(T::Array[OpenAI::Responses::ToolDefinition::ImageGeneration::Moderation::TaggedSymbol])
            }
            def self.values
            end
          end

          # The output format of the generated image. One of `png`, `webp`, `jpeg`, `gif`,
          # or `svg`. Default: `png`. GIF and SVG output require a model that supports the
          # selected format. GIF output does not support partial image streaming
          # (`partial_images` greater than `0`), `input_image_mask`, or custom
          # `output_compression`. Responses lifecycle events can still be streamed for GIF
          # output.
          module OutputFormat
            extend OpenAI::Internal::Type::Enum

            TaggedSymbol = T.type_alias {
              T.all(Symbol, OpenAI::Responses::ToolDefinition::ImageGeneration::OutputFormat)
            }
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            PNG = T.let(:png, OpenAI::Responses::ToolDefinition::ImageGeneration::OutputFormat::TaggedSymbol)
            WEBP = T.let(:webp, OpenAI::Responses::ToolDefinition::ImageGeneration::OutputFormat::TaggedSymbol)
            JPEG = T.let(:jpeg, OpenAI::Responses::ToolDefinition::ImageGeneration::OutputFormat::TaggedSymbol)
            GIF = T.let(:gif, OpenAI::Responses::ToolDefinition::ImageGeneration::OutputFormat::TaggedSymbol)
            SVG = T.let(:svg, OpenAI::Responses::ToolDefinition::ImageGeneration::OutputFormat::TaggedSymbol)

            sig {
              override.returns(T::Array[OpenAI::Responses::ToolDefinition::ImageGeneration::OutputFormat::TaggedSymbol])
            }
            def self.values
            end
          end

          # Output quality defaults to `auto`. Choose `low`, `medium`, or `high`. GPT Image
          # 2.6 and 2.5 Sunburst and Flare also support `xhigh` and `max`.
          module Quality
            extend OpenAI::Internal::Type::Enum

            TaggedSymbol = T.type_alias { T.all(Symbol, OpenAI::Responses::ToolDefinition::ImageGeneration::Quality) }
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            LOW = T.let(:low, OpenAI::Responses::ToolDefinition::ImageGeneration::Quality::TaggedSymbol)
            MEDIUM = T.let(:medium, OpenAI::Responses::ToolDefinition::ImageGeneration::Quality::TaggedSymbol)
            HIGH = T.let(:high, OpenAI::Responses::ToolDefinition::ImageGeneration::Quality::TaggedSymbol)
            XHIGH = T.let(:xhigh, OpenAI::Responses::ToolDefinition::ImageGeneration::Quality::TaggedSymbol)
            MAX = T.let(:max, OpenAI::Responses::ToolDefinition::ImageGeneration::Quality::TaggedSymbol)
            AUTO = T.let(:auto, OpenAI::Responses::ToolDefinition::ImageGeneration::Quality::TaggedSymbol)

            sig {
              override.returns(T::Array[OpenAI::Responses::ToolDefinition::ImageGeneration::Quality::TaggedSymbol])
            }
            def self.values
            end
          end

          # Use `auto` (default) or a standard size such as `1024x1024`, `1536x1024` or
          # `1024x1536`. Sunburst and Flare also support custom `WIDTHxHEIGHT` sizes such as
          # `1536x864`. The deprecated `gpt-image-2` and `gpt-image-2-2026-04-21` models
          # support custom sizes until their scheduled shutdown on February 10, 2027. Both
          # edges must be multiples of 16 and at most 3840 pixels. The aspect ratio must be
          # between 1:3 and 3:1, with 655,360 to 8,294,400 pixels in total. For GPT Image
          # 2.5, resolutions above `2560x1440` are experimental.
          module Size
            extend OpenAI::Internal::Type::Union

            Variants = T.type_alias {
              T.any(String, OpenAI::Responses::ToolDefinition::ImageGeneration::Size::TaggedSymbol)
            }

            sig { override.returns(T::Array[OpenAI::Responses::ToolDefinition::ImageGeneration::Size::Variants]) }
            def self.variants
            end

            TaggedSymbol = T.type_alias do
              T.all(Symbol, OpenAI::Responses::ToolDefinition::ImageGeneration::Size)
            end

            OrSymbol = T.type_alias { T.any(Symbol, String) }

            SIZE_1024X1024 = T.let(:"1024x1024", OpenAI::Responses::ToolDefinition::ImageGeneration::Size::TaggedSymbol)
            SIZE_1024X1536 = T.let(:"1024x1536", OpenAI::Responses::ToolDefinition::ImageGeneration::Size::TaggedSymbol)
            SIZE_1536X1024 = T.let(:"1536x1024", OpenAI::Responses::ToolDefinition::ImageGeneration::Size::TaggedSymbol)
            AUTO = T.let(:auto, OpenAI::Responses::ToolDefinition::ImageGeneration::Size::TaggedSymbol)

          end

          class Svg < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Responses::ToolDefinition::ImageGeneration::Svg,
                OpenAI::Internal::AnyHash
              )
            end

            sig { returns(T.nilable(String)) }
            attr_reader :model

            sig { params(model: String).void }
            attr_writer :model

            # Reasoning effort for SVG authoring. When omitted, uses the author model's
            # default in both Images and Responses.
            sig { returns(T.nilable(OpenAI::Responses::ToolDefinition::ImageGeneration::Svg::Reasoning)) }
            attr_reader :reasoning

            sig {
              params(reasoning: T.nilable(OpenAI::Responses::ToolDefinition::ImageGeneration::Svg::Reasoning::OrHash))
                .void
            }
            attr_writer :reasoning

            # SVG author model settings. Requires `output_format` to be `svg`. When SVG model
            # selection is enabled, omitting this object uses the outer response model.
            # Otherwise, the default SVG author is used and explicit model overrides are
            # unavailable.
            sig do
              params(

                model: String,

                reasoning: T.nilable(OpenAI::Responses::ToolDefinition::ImageGeneration::Svg::Reasoning::OrHash)
              )
                .returns(T.attached_class)
            end
            def self.new(

              model: nil,

              # Reasoning effort for SVG authoring. When omitted, uses the author model's
              # default in both Images and Responses.

              reasoning: nil
            )
            end

            sig do
              override.returns(
                {
                  model: String,
                  reasoning: T.nilable(OpenAI::Responses::ToolDefinition::ImageGeneration::Svg::Reasoning)
                }
              )
            end
            def to_hash
            end

            class Reasoning < OpenAI::Internal::Type::BaseModel
              OrHash = T.type_alias do
                T.any(
                  OpenAI::Responses::ToolDefinition::ImageGeneration::Svg::Reasoning,
                  OpenAI::Internal::AnyHash
                )
              end

              # Controls how much effort the model should spend on reasoning for this request.
              sig {
                returns(T.nilable(OpenAI::Responses::ToolDefinition::ImageGeneration::Svg::Reasoning::Effort::OrSymbol))
              }
              attr_reader :effort

              sig {
                params(effort: OpenAI::Responses::ToolDefinition::ImageGeneration::Svg::Reasoning::Effort::OrSymbol)
                  .void
              }
              attr_writer :effort

              # Reasoning effort for SVG authoring. When omitted, uses the author model's
              # default in both Images and Responses.
              sig do
                params(

                  effort: OpenAI::Responses::ToolDefinition::ImageGeneration::Svg::Reasoning::Effort::OrSymbol
                )
                  .returns(T.attached_class)
              end
              def self.new(

                # Controls how much effort the model should spend on reasoning for this request.

                effort: nil
              )
              end

              sig do
                override.returns(
                  {effort: OpenAI::Responses::ToolDefinition::ImageGeneration::Svg::Reasoning::Effort::OrSymbol}
                )
              end
              def to_hash
              end

              # Controls how much effort the model should spend on reasoning for this request.
              module Effort
                extend OpenAI::Internal::Type::Enum

                TaggedSymbol = T.type_alias {
                  T.all(Symbol, OpenAI::Responses::ToolDefinition::ImageGeneration::Svg::Reasoning::Effort)
                }
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                NONE = T.let(
                  :none,
                  OpenAI::Responses::ToolDefinition::ImageGeneration::Svg::Reasoning::Effort::TaggedSymbol
                )
                MINIMAL = T.let(
                  :minimal,
                  OpenAI::Responses::ToolDefinition::ImageGeneration::Svg::Reasoning::Effort::TaggedSymbol
                )
                LOW = T.let(
                  :low,
                  OpenAI::Responses::ToolDefinition::ImageGeneration::Svg::Reasoning::Effort::TaggedSymbol
                )
                MEDIUM = T.let(
                  :medium,
                  OpenAI::Responses::ToolDefinition::ImageGeneration::Svg::Reasoning::Effort::TaggedSymbol
                )
                HIGH = T.let(
                  :high,
                  OpenAI::Responses::ToolDefinition::ImageGeneration::Svg::Reasoning::Effort::TaggedSymbol
                )
                XHIGH = T.let(
                  :xhigh,
                  OpenAI::Responses::ToolDefinition::ImageGeneration::Svg::Reasoning::Effort::TaggedSymbol
                )
                MAX = T.let(
                  :max,
                  OpenAI::Responses::ToolDefinition::ImageGeneration::Svg::Reasoning::Effort::TaggedSymbol
                )

                sig {
                  override.returns(
                    T::Array[OpenAI::Responses::ToolDefinition::ImageGeneration::Svg::Reasoning::Effort::TaggedSymbol]
                  )
                }
                def self.values
                end
              end
            end
          end
        end

        sig { override.returns(T::Array[OpenAI::Responses::ToolDefinition::Variants]) }
        def self.variants
        end

      end

    end

  end
end
