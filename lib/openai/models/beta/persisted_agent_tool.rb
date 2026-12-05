# frozen_string_literal: true

module OpenAI
  module Models
    module Beta
      # A credential-free tool available to a reusable agent.
      module PersistedAgentTool
        extend OpenAI::Internal::Type::Union

        discriminator :type

        # A function defined by the application.
        variant :function, -> { OpenAI::Beta::PersistedAgentTool::Function }

        # Discovers deferred function tools and loads them into the model context.
        variant :tool_search, -> { OpenAI::Beta::PersistedAgentTool::ToolSearch }

        # Enables calling tools from model-generated code.
        variant :programmatic_tool_calling, -> { OpenAI::Beta::PersistedAgentTool::ProgrammaticToolCalling }

        # Tools provided by a remote MCP server without stored credentials.
        variant :mcp, -> { OpenAI::Beta::PersistedAgentTool::Mcp }

        # Web search.
        variant :web_search, -> { OpenAI::Beta::PersistedAgentTool::WebSearch }

        # Browser use in an OpenAI-hosted session.
        variant :computer_use, -> { OpenAI::Beta::PersistedAgentTool::ComputerUse }

        # Lets the agent manage its own scheduled wakeups.
        variant :automations, -> { OpenAI::Beta::PersistedAgentTool::Automations }

        # Enables notes in a project-owned memory store.
        variant :memory, -> { OpenAI::Beta::PersistedAgentTool::Memory }

        # Search, list, and read indexed session history.
        variant :history, -> { OpenAI::Beta::PersistedAgentTool::History }

        class Function < OpenAI::Internal::Type::BaseModel
          # @!attribute defer_loading
          #   Whether the function is deferred and discovered through tool search.
          #
          #   @return [Boolean]
          required :defer_loading, OpenAI::Internal::Type::Boolean

          # @!attribute description
          #   A description of what the function does.
          #
          #   @return [String]
          required :description, String

          # @!attribute name
          #   The name of the function.
          #
          #   @return [String]
          required :name, String

          # @!attribute parameters
          #   A JSON Schema object describing the function's arguments.
          #
          #   @return [Hash{Symbol=>Object}]
          required :parameters, OpenAI::Internal::Type::HashOf[OpenAI::Internal::Type::Unknown]

          # @!attribute type
          #   The type of the object. Always `function`.
          #
          #   @return [Symbol, :function]
          required :type, const: :function

          # @!attribute async
          #   Whether the agent continues without waiting for the function result.
          #
          #   @return [Boolean, nil]
          optional :async, OpenAI::Internal::Type::Boolean

          # @!method initialize(defer_loading:, description:, name:, parameters:, async: nil, type: :function)
          #   A function defined by the application.
          #
          #   @param defer_loading [Boolean]
          #     Whether the function is deferred and discovered through tool search.
          #
          #   @param description [String]
          #     A description of what the function does.
          #
          #   @param name [String]
          #     The name of the function.
          #
          #   @param parameters [Hash{Symbol=>Object}]
          #     A JSON Schema object describing the function's arguments.
          #
          #   @param async [Boolean]
          #     Whether the agent continues without waiting for the function result.
          #
          #   @param type [Symbol, :function]
          #     The type of the object. Always `function`.
        end

        class ToolSearch < OpenAI::Internal::Type::BaseModel
          # @!attribute type
          #   The type of the object. Always `tool_search`.
          #
          #   @return [Symbol, :tool_search]
          required :type, const: :tool_search

          # @!method initialize(type: :tool_search)
          #   Discovers deferred function tools and loads them into the model context.
          #
          #   @param type [Symbol, :tool_search]
          #     The type of the object. Always `tool_search`.
        end

        class ProgrammaticToolCalling < OpenAI::Internal::Type::BaseModel
          # @!attribute enabled
          #   Whether tools can be called from model-generated code.
          #
          #   @return [Boolean]
          required :enabled, OpenAI::Internal::Type::Boolean

          # @!attribute type
          #   The type of the object. Always `programmatic_tool_calling`.
          #
          #   @return [Symbol, :programmatic_tool_calling]
          required :type, const: :programmatic_tool_calling

          # @!method initialize(enabled:, type: :programmatic_tool_calling)
          #   Enables calling tools from model-generated code.
          #
          #   @param enabled [Boolean]
          #     Whether tools can be called from model-generated code.
          #
          #   @param type [Symbol, :programmatic_tool_calling]
          #     The type of the object. Always `programmatic_tool_calling`.
        end

        class Mcp < OpenAI::Internal::Type::BaseModel
          # @!attribute allowed_tools
          #   The MCP tools the agent may call, or null when all server tools are allowed.
          #
          #   @return [Array<String>, nil]
          required :allowed_tools, OpenAI::Internal::Type::ArrayOf[String], nil?: true

          # @!attribute connection_origin
          #   Where outbound MCP HTTP connections originate.
          #
          #   @return [Symbol, OpenAI::Models::Beta::PersistedAgentTool::Mcp::ConnectionOrigin]
          required :connection_origin, enum: -> { OpenAI::Beta::PersistedAgentTool::Mcp::ConnectionOrigin }

          # @!attribute credential_id
          #   The vault credential selected for this MCP server, if any.
          #
          #   @return [String, nil]
          required :credential_id, String, nil?: true

          # @!attribute request_metadata
          #   Metadata included with requests to this MCP server.
          #
          #   @return [Hash{Symbol=>Object}]
          required :request_metadata, OpenAI::Internal::Type::HashOf[OpenAI::Internal::Type::Unknown]

          # @!attribute required
          #   Whether this MCP server must initialize before the first turn.
          #
          #   @return [Boolean]
          required :required, OpenAI::Internal::Type::Boolean

          # @!attribute server_label
          #   A label used to identify the MCP server in tool calls.
          #
          #   @return [String]
          required :server_label, String

          # @!attribute transport
          #   The credential-free transport used to connect to the MCP server.
          #
          #   @return [OpenAI::Models::Beta::PersistedMcpTransport::HTTP, OpenAI::Models::Beta::PersistedMcpTransport::Stdio]
          required :transport, union: -> { OpenAI::Beta::PersistedMcpTransport }

          # @!attribute type
          #   The type of the object. Always `mcp`.
          #
          #   @return [Symbol, :mcp]
          required :type, const: :mcp

          # @!method initialize(allowed_tools:, connection_origin:, credential_id:, request_metadata:, required:, server_label:, transport:, type: :mcp)
          #   Tools provided by a remote MCP server without stored credentials.
          #
          #   @param allowed_tools [Array<String>, nil]
          #     The MCP tools the agent may call, or null when all server tools are allowed.
          #
          #   @param connection_origin [Symbol, OpenAI::Models::Beta::PersistedAgentTool::Mcp::ConnectionOrigin]
          #     Where outbound MCP HTTP connections originate.
          #
          #   @param credential_id [String, nil]
          #     The vault credential selected for this MCP server, if any.
          #
          #   @param request_metadata [Hash{Symbol=>Object}]
          #     Metadata included with requests to this MCP server.
          #
          #   @param required [Boolean]
          #     Whether this MCP server must initialize before the first turn.
          #
          #   @param server_label [String]
          #     A label used to identify the MCP server in tool calls.
          #
          #   @param transport [OpenAI::Models::Beta::PersistedMcpTransport::HTTP, OpenAI::Models::Beta::PersistedMcpTransport::Stdio]
          #     The credential-free transport used to connect to the MCP server.
          #
          #   @param type [Symbol, :mcp]
          #     The type of the object. Always `mcp`.

          # Where outbound MCP HTTP connections originate.
          #
          # @see OpenAI::Models::Beta::PersistedAgentTool::Mcp#connection_origin
          module ConnectionOrigin
            extend OpenAI::Internal::Type::Enum

            SERVICE = :service
            ENVIRONMENT = :environment

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        class WebSearch < OpenAI::Internal::Type::BaseModel
          # @!attribute allowed_domains
          #   Allowed search domains, or `null` when the search is unrestricted.
          #
          #   @return [Array<String>, nil]
          required :allowed_domains, OpenAI::Internal::Type::ArrayOf[String], nil?: true

          # @!attribute context_size
          #   The amount of search context made available to the model. Defaults to `medium`.
          #
          #   @return [Symbol, OpenAI::Models::Beta::PersistedAgentTool::WebSearch::ContextSize]
          required :context_size, enum: -> { OpenAI::Beta::PersistedAgentTool::WebSearch::ContextSize }

          # @!attribute location
          #   Approximate location used to localize search results, if provided.
          #
          #   @return [OpenAI::Models::Beta::PersistedAgentTool::WebSearch::Location, nil]
          required :location, -> { OpenAI::Beta::PersistedAgentTool::WebSearch::Location }, nil?: true

          # @!attribute mode
          #   The source used for web search results.
          #
          #   @return [Symbol, OpenAI::Models::Beta::PersistedAgentTool::WebSearch::Mode]
          required :mode, enum: -> { OpenAI::Beta::PersistedAgentTool::WebSearch::Mode }

          # @!attribute type
          #   The type of the object. Always `web_search`.
          #
          #   @return [Symbol, :web_search]
          required :type, const: :web_search

          # @!method initialize(allowed_domains:, context_size:, location:, mode:, type: :web_search)
          #   Web search.
          #
          #   @param allowed_domains [Array<String>, nil]
          #     Allowed search domains, or `null` when the search is unrestricted.
          #
          #   @param context_size [Symbol, OpenAI::Models::Beta::PersistedAgentTool::WebSearch::ContextSize]
          #     The amount of search context made available to the model. Defaults to `medium`.
          #
          #   @param location [OpenAI::Models::Beta::PersistedAgentTool::WebSearch::Location, nil]
          #     Approximate location used to localize search results, if provided.
          #
          #   @param mode [Symbol, OpenAI::Models::Beta::PersistedAgentTool::WebSearch::Mode]
          #     The source used for web search results.
          #
          #   @param type [Symbol, :web_search]
          #     The type of the object. Always `web_search`.

          # The amount of search context made available to the model. Defaults to `medium`.
          #
          # @see OpenAI::Models::Beta::PersistedAgentTool::WebSearch#context_size
          module ContextSize
            extend OpenAI::Internal::Type::Enum

            LOW = :low
            MEDIUM = :medium
            HIGH = :high

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # @see OpenAI::Models::Beta::PersistedAgentTool::WebSearch#location
          class Location < OpenAI::Internal::Type::BaseModel
            # @!attribute city
            #   The city name.
            #
            #   @return [String, nil]
            required :city, String, nil?: true

            # @!attribute country
            #   The two-letter ISO country code, such as `US`.
            #
            #   @return [String, nil]
            required :country, String, nil?: true

            # @!attribute region
            #   The region or state name.
            #
            #   @return [String, nil]
            required :region, String, nil?: true

            # @!attribute timezone
            #   The IANA timezone, such as `America/Los_Angeles`.
            #
            #   @return [String, nil]
            required :timezone, String, nil?: true

            # @!method initialize(city:, country:, region:, timezone:)
            #   Approximate location used to localize search results, if provided.
            #
            #   @param city [String, nil]
            #     The city name.
            #
            #   @param country [String, nil]
            #     The two-letter ISO country code, such as `US`.
            #
            #   @param region [String, nil]
            #     The region or state name.
            #
            #   @param timezone [String, nil]
            #     The IANA timezone, such as `America/Los_Angeles`.
          end

          # The source used for web search results.
          #
          # @see OpenAI::Models::Beta::PersistedAgentTool::WebSearch#mode
          module Mode
            extend OpenAI::Internal::Type::Enum

            DISABLED = :disabled
            CACHED = :cached
            LIVE = :live

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        class ComputerUse < OpenAI::Internal::Type::BaseModel
          # @!attribute include_screenshots
          #   Whether computer tool outputs include screenshots.
          #
          #   @return [Boolean]
          required :include_screenshots, OpenAI::Internal::Type::Boolean

          # @!attribute type
          #   The type of the object. Always `computer_use`.
          #
          #   @return [Symbol, :computer_use]
          required :type, const: :computer_use

          # @!method initialize(include_screenshots:, type: :computer_use)
          #   Browser use in an OpenAI-hosted session.
          #
          #   @param include_screenshots [Boolean]
          #     Whether computer tool outputs include screenshots.
          #
          #   @param type [Symbol, :computer_use]
          #     The type of the object. Always `computer_use`.
        end

        class Automations < OpenAI::Internal::Type::BaseModel
          # @!attribute type
          #   The type of the object. Always `automations`.
          #
          #   @return [Symbol, :automations]
          required :type, const: :automations

          # @!method initialize(type: :automations)
          #   Lets the agent manage its own scheduled wakeups.
          #
          #   @param type [Symbol, :automations]
          #     The type of the object. Always `automations`.
        end

        class Memory < OpenAI::Internal::Type::BaseModel
          # @!attribute instructions
          #   Additional instructions for this memory store.
          #
          #   @return [String, nil]
          required :instructions, String, nil?: true

          # @!attribute store_id
          #   Share an existing store in this project, or omit to create a store for the
          #   session.
          #
          #   @return [String, nil]
          required :store_id, String, nil?: true

          # @!attribute type
          #   The type of the object. Always `memory`.
          #
          #   @return [Symbol, :memory]
          required :type, const: :memory

          # @!attribute memory_store_id
          #   @deprecated
          #
          #   Deprecated response alias for `store_id`.
          #
          #   @return [String, nil]
          optional :memory_store_id, String, nil?: true

          # @!method initialize(instructions:, store_id:, memory_store_id: nil, type: :memory)
          #   Enables notes in a project-owned memory store.
          #
          #   @param instructions [String, nil]
          #     Additional instructions for this memory store.
          #
          #   @param store_id [String, nil]
          #     Share an existing store in this project, or omit to create a store for the
          #     session.
          #
          #   @param memory_store_id [String, nil]
          #     Deprecated response alias for `store_id`.
          #
          #   @param type [Symbol, :memory]
          #     The type of the object. Always `memory`.
        end

        class History < OpenAI::Internal::Type::BaseModel
          # @!attribute store_id
          #
          #   @return [String, nil]
          required :store_id, String, nil?: true

          # @!attribute type
          #   The type of the object. Always `history`.
          #
          #   @return [Symbol, :history]
          required :type, const: :history

          # @!method initialize(store_id:, type: :history)
          #   Search, list, and read indexed session history.
          #
          #   @param store_id [String, nil]
          #
          #   @param type [Symbol, :history]
          #     The type of the object. Always `history`.
        end

        # @!method self.variants
        #   @return [Array(OpenAI::Models::Beta::PersistedAgentTool::Function, OpenAI::Models::Beta::PersistedAgentTool::ToolSearch, OpenAI::Models::Beta::PersistedAgentTool::ProgrammaticToolCalling, OpenAI::Models::Beta::PersistedAgentTool::Mcp, OpenAI::Models::Beta::PersistedAgentTool::WebSearch, OpenAI::Models::Beta::PersistedAgentTool::ComputerUse, OpenAI::Models::Beta::PersistedAgentTool::Automations, OpenAI::Models::Beta::PersistedAgentTool::Memory, OpenAI::Models::Beta::PersistedAgentTool::History)]
      end
    end
  end
end
