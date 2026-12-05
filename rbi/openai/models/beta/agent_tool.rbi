# typed: strong

module OpenAI
  module Models

    module Beta

      # A tool available to the agent.
      module AgentTool
        extend OpenAI::Internal::Type::Union

        Variants = T.type_alias do
          T.any(
            OpenAI::Beta::AgentTool::Function,
            OpenAI::Beta::AgentTool::ProgrammaticToolCalling,
            OpenAI::Beta::AgentTool::Mcp,
            OpenAI::Beta::AgentTool::WebSearch,
            OpenAI::Beta::AgentTool::ComputerUse,
            OpenAI::Beta::AgentTool::Automations,
            OpenAI::Beta::AgentTool::Memory,
            OpenAI::Beta::AgentTool::History
          )
        end

        class Function < OpenAI::Internal::Type::BaseModel
          OrHash = T.type_alias do
            T.any(
              OpenAI::Beta::AgentTool::Function,
              OpenAI::Internal::AnyHash
            )
          end

          # Whether the function is deferred and discovered through tool search.
          sig { returns(T::Boolean) }
          attr_accessor :defer_loading

          # A description of what the function does.
          sig { returns(String) }
          attr_accessor :description

          # The name of the function.
          sig { returns(String) }
          attr_accessor :name

          # A JSON Schema object describing the function's arguments.
          sig { returns(T::Hash[Symbol, T.anything]) }
          attr_accessor :parameters

          # The type of the object. Always `function`.
          sig { returns(Symbol) }
          attr_accessor :type

          # Whether the agent continues without waiting for the function result.
          sig { returns(T.nilable(T::Boolean)) }
          attr_reader :async

          sig { params(async: T::Boolean).void }
          attr_writer :async

          # A function defined by the application.
          sig do
            params(

              defer_loading: T::Boolean,

              description: String,

              name: String,

              parameters: T::Hash[Symbol, T.anything],

              async: T::Boolean,

              type: Symbol
            )
              .returns(T.attached_class)
          end
          def self.new(

            # Whether the function is deferred and discovered through tool search.
            defer_loading:,

            # A description of what the function does.
            description:,

            # The name of the function.
            name:,

            # A JSON Schema object describing the function's arguments.
            parameters:,

            # Whether the agent continues without waiting for the function result.
            async: nil,

            # The type of the object. Always `function`.

            type: :function
          )
          end

          sig do
            override.returns(
              {
                defer_loading: T::Boolean,
                description: String,
                name: String,
                parameters: T::Hash[Symbol, T.anything],
                type: Symbol,
                async: T::Boolean
              }
            )
          end
          def to_hash
          end

        end

        class ProgrammaticToolCalling < OpenAI::Internal::Type::BaseModel
          OrHash = T.type_alias do
            T.any(
              OpenAI::Beta::AgentTool::ProgrammaticToolCalling,
              OpenAI::Internal::AnyHash
            )
          end

          # Whether tools can be called from model-generated code.
          sig { returns(T::Boolean) }
          attr_accessor :enabled

          # The type of the object. Always `programmatic_tool_calling`.
          sig { returns(Symbol) }
          attr_accessor :type

          # Enables calling tools from model-generated code.
          sig do
            params(

              enabled: T::Boolean,

              type: Symbol
            )
              .returns(T.attached_class)
          end
          def self.new(

            # Whether tools can be called from model-generated code.
            enabled:,

            # The type of the object. Always `programmatic_tool_calling`.

            type: :programmatic_tool_calling
          )
          end

          sig do
            override.returns(
              {enabled: T::Boolean, type: Symbol}
            )
          end
          def to_hash
          end

        end

        class Mcp < OpenAI::Internal::Type::BaseModel
          OrHash = T.type_alias do
            T.any(
              OpenAI::Beta::AgentTool::Mcp,
              OpenAI::Internal::AnyHash
            )
          end

          # The MCP tools the agent may call.
          sig { returns(T.nilable(T::Array[String])) }
          attr_accessor :allowed_tools

          # Where outbound MCP HTTP connections originate.
          sig { returns(OpenAI::Beta::AgentTool::Mcp::ConnectionOrigin::TaggedSymbol) }
          attr_accessor :connection_origin

          # The attached vault credential selected for this MCP server, if any. Optional
          # when exactly one attached credential matches the server URL.
          sig { returns(T.nilable(String)) }
          attr_accessor :credential_id

          # Metadata included with requests to this MCP server.
          sig { returns(T::Hash[Symbol, T.anything]) }
          attr_accessor :request_metadata

          # Whether this MCP server must initialize before the first turn.
          sig { returns(T::Boolean) }
          attr_accessor :required

          # A label used to identify the MCP server in tool calls.
          sig { returns(String) }
          attr_accessor :server_label

          # The transport used to connect to the MCP server.
          sig { returns(OpenAI::Beta::McpTransport::Variants) }
          attr_accessor :transport

          # The type of the object. Always `mcp`.
          sig { returns(Symbol) }
          attr_accessor :type

          # Tools provided by a remote MCP server.
          sig do
            params(

              allowed_tools: T.nilable(T::Array[String]),

              connection_origin: OpenAI::Beta::AgentTool::Mcp::ConnectionOrigin::OrSymbol,

              credential_id: T.nilable(String),

              request_metadata: T::Hash[Symbol, T.anything],

              required: T::Boolean,

              server_label: String,

              transport: T.any(OpenAI::Beta::McpTransport::HTTP::OrHash, OpenAI::Beta::McpTransport::Stdio::OrHash),

              type: Symbol
            )
              .returns(T.attached_class)
          end
          def self.new(

            # The MCP tools the agent may call.
            allowed_tools:,

            # Where outbound MCP HTTP connections originate.
            connection_origin:,

            # The attached vault credential selected for this MCP server, if any. Optional
            # when exactly one attached credential matches the server URL.
            credential_id:,

            # Metadata included with requests to this MCP server.
            request_metadata:,

            # Whether this MCP server must initialize before the first turn.
            required:,

            # A label used to identify the MCP server in tool calls.
            server_label:,

            # The transport used to connect to the MCP server.
            transport:,

            # The type of the object. Always `mcp`.

            type: :mcp
          )
          end

          sig do
            override.returns(
              {
                allowed_tools: T.nilable(T::Array[String]),
                connection_origin: OpenAI::Beta::AgentTool::Mcp::ConnectionOrigin::TaggedSymbol,
                credential_id: T.nilable(String),
                request_metadata: T::Hash[Symbol, T.anything],
                required: T::Boolean,
                server_label: String,
                transport: OpenAI::Beta::McpTransport::Variants,
                type: Symbol
              }
            )
          end
          def to_hash
          end

          # Where outbound MCP HTTP connections originate.
          module ConnectionOrigin
            extend OpenAI::Internal::Type::Enum

            TaggedSymbol = T.type_alias { T.all(Symbol, OpenAI::Beta::AgentTool::Mcp::ConnectionOrigin) }
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            SERVICE = T.let(:service, OpenAI::Beta::AgentTool::Mcp::ConnectionOrigin::TaggedSymbol)
            ENVIRONMENT = T.let(:environment, OpenAI::Beta::AgentTool::Mcp::ConnectionOrigin::TaggedSymbol)

            sig { override.returns(T::Array[OpenAI::Beta::AgentTool::Mcp::ConnectionOrigin::TaggedSymbol]) }
            def self.values
            end
          end
        end

        class WebSearch < OpenAI::Internal::Type::BaseModel
          OrHash = T.type_alias do
            T.any(
              OpenAI::Beta::AgentTool::WebSearch,
              OpenAI::Internal::AnyHash
            )
          end

          # Allowed search domains, or `null` when the search is unrestricted.
          sig { returns(T.nilable(T::Array[String])) }
          attr_accessor :allowed_domains

          # The amount of search context made available to the model. Defaults to `medium`.
          sig { returns(OpenAI::Beta::AgentTool::WebSearch::ContextSize::TaggedSymbol) }
          attr_accessor :context_size

          # Approximate location used to localize search results, if provided.
          sig { returns(T.nilable(OpenAI::Beta::AgentTool::WebSearch::Location)) }
          attr_reader :location

          sig { params(location: T.nilable(OpenAI::Beta::AgentTool::WebSearch::Location::OrHash)).void }
          attr_writer :location

          # The source used for web search results.
          sig { returns(OpenAI::Beta::AgentTool::WebSearch::Mode::TaggedSymbol) }
          attr_accessor :mode

          # The type of the object. Always `web_search`.
          sig { returns(Symbol) }
          attr_accessor :type

          # Web search.
          sig do
            params(

              allowed_domains: T.nilable(T::Array[String]),

              context_size: OpenAI::Beta::AgentTool::WebSearch::ContextSize::OrSymbol,

              location: T.nilable(OpenAI::Beta::AgentTool::WebSearch::Location::OrHash),

              mode: OpenAI::Beta::AgentTool::WebSearch::Mode::OrSymbol,

              type: Symbol
            )
              .returns(T.attached_class)
          end
          def self.new(

            # Allowed search domains, or `null` when the search is unrestricted.
            allowed_domains:,

            # The amount of search context made available to the model. Defaults to `medium`.
            context_size:,

            # Approximate location used to localize search results, if provided.
            location:,

            # The source used for web search results.
            mode:,

            # The type of the object. Always `web_search`.

            type: :web_search
          )
          end

          sig do
            override.returns(
              {
                allowed_domains: T.nilable(T::Array[String]),
                context_size: OpenAI::Beta::AgentTool::WebSearch::ContextSize::TaggedSymbol,
                location: T.nilable(OpenAI::Beta::AgentTool::WebSearch::Location),
                mode: OpenAI::Beta::AgentTool::WebSearch::Mode::TaggedSymbol,
                type: Symbol
              }
            )
          end
          def to_hash
          end

          # The amount of search context made available to the model. Defaults to `medium`.
          module ContextSize
            extend OpenAI::Internal::Type::Enum

            TaggedSymbol = T.type_alias { T.all(Symbol, OpenAI::Beta::AgentTool::WebSearch::ContextSize) }
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            LOW = T.let(:low, OpenAI::Beta::AgentTool::WebSearch::ContextSize::TaggedSymbol)
            MEDIUM = T.let(:medium, OpenAI::Beta::AgentTool::WebSearch::ContextSize::TaggedSymbol)
            HIGH = T.let(:high, OpenAI::Beta::AgentTool::WebSearch::ContextSize::TaggedSymbol)

            sig { override.returns(T::Array[OpenAI::Beta::AgentTool::WebSearch::ContextSize::TaggedSymbol]) }
            def self.values
            end
          end

          class Location < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Beta::AgentTool::WebSearch::Location,
                OpenAI::Internal::AnyHash
              )
            end

            # The city name.
            sig { returns(T.nilable(String)) }
            attr_accessor :city

            # The two-letter ISO country code, such as `US`.
            sig { returns(T.nilable(String)) }
            attr_accessor :country

            # The region or state name.
            sig { returns(T.nilable(String)) }
            attr_accessor :region

            # The IANA timezone, such as `America/Los_Angeles`.
            sig { returns(T.nilable(String)) }
            attr_accessor :timezone

            # Approximate location used to localize search results, if provided.
            sig do
              params(

                city: T.nilable(String),

                country: T.nilable(String),

                region: T.nilable(String),

                timezone: T.nilable(String)
              )
                .returns(T.attached_class)
            end
            def self.new(

              # The city name.
              city:,

              # The two-letter ISO country code, such as `US`.
              country:,

              # The region or state name.
              region:,

              # The IANA timezone, such as `America/Los_Angeles`.

              timezone:
            )
            end

            sig do
              override.returns(
                {
                  city: T.nilable(String),
                  country: T.nilable(String),
                  region: T.nilable(String),
                  timezone: T.nilable(String)
                }
              )
            end
            def to_hash
            end

          end

          # The source used for web search results.
          module Mode
            extend OpenAI::Internal::Type::Enum

            TaggedSymbol = T.type_alias { T.all(Symbol, OpenAI::Beta::AgentTool::WebSearch::Mode) }
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            DISABLED = T.let(:disabled, OpenAI::Beta::AgentTool::WebSearch::Mode::TaggedSymbol)
            CACHED = T.let(:cached, OpenAI::Beta::AgentTool::WebSearch::Mode::TaggedSymbol)
            LIVE = T.let(:live, OpenAI::Beta::AgentTool::WebSearch::Mode::TaggedSymbol)

            sig { override.returns(T::Array[OpenAI::Beta::AgentTool::WebSearch::Mode::TaggedSymbol]) }
            def self.values
            end
          end
        end

        class ComputerUse < OpenAI::Internal::Type::BaseModel
          OrHash = T.type_alias do
            T.any(
              OpenAI::Beta::AgentTool::ComputerUse,
              OpenAI::Internal::AnyHash
            )
          end

          # Whether computer tool outputs include screenshots.
          sig { returns(T::Boolean) }
          attr_accessor :include_screenshots

          # The type of the object. Always `computer_use`.
          sig { returns(Symbol) }
          attr_accessor :type

          # Browser use in an OpenAI-hosted session.
          sig do
            params(

              include_screenshots: T::Boolean,

              type: Symbol
            )
              .returns(T.attached_class)
          end
          def self.new(

            # Whether computer tool outputs include screenshots.
            include_screenshots:,

            # The type of the object. Always `computer_use`.

            type: :computer_use
          )
          end

          sig do
            override.returns(
              {include_screenshots: T::Boolean, type: Symbol}
            )
          end
          def to_hash
          end

        end

        class Automations < OpenAI::Internal::Type::BaseModel
          OrHash = T.type_alias do
            T.any(
              OpenAI::Beta::AgentTool::Automations,
              OpenAI::Internal::AnyHash
            )
          end

          # The type of the object. Always `automations`.
          sig { returns(Symbol) }
          attr_accessor :type

          # Lets the agent manage its own scheduled wakeups.
          sig do
            params(

              type: Symbol
            )
              .returns(T.attached_class)
          end
          def self.new(

            # The type of the object. Always `automations`.

            type: :automations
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

        class Memory < OpenAI::Internal::Type::BaseModel
          OrHash = T.type_alias do
            T.any(
              OpenAI::Beta::AgentTool::Memory,
              OpenAI::Internal::AnyHash
            )
          end

          # Additional instructions for this memory store.
          sig { returns(T.nilable(String)) }
          attr_accessor :instructions

          # Share an existing store in this project, or omit to create a store for the
          # session.
          sig { returns(T.nilable(String)) }
          attr_accessor :store_id

          # The type of the object. Always `memory`.
          sig { returns(Symbol) }
          attr_accessor :type

          # Deprecated response alias for `store_id`.
          sig { returns(T.nilable(String)) }
          attr_accessor :memory_store_id

          # Enables notes in a project-owned memory store.
          sig do
            params(

              instructions: T.nilable(String),

              store_id: T.nilable(String),

              memory_store_id: T.nilable(String),

              type: Symbol
            )
              .returns(T.attached_class)
          end
          def self.new(

            # Additional instructions for this memory store.
            instructions:,

            # Share an existing store in this project, or omit to create a store for the
            # session.
            store_id:,

            # Deprecated response alias for `store_id`.
            memory_store_id: nil,

            # The type of the object. Always `memory`.

            type: :memory
          )
          end

          sig do
            override.returns(
              {
                instructions: T.nilable(String),
                store_id: T.nilable(String),
                type: Symbol,
                memory_store_id: T.nilable(String)
              }
            )
          end
          def to_hash
          end

        end

        class History < OpenAI::Internal::Type::BaseModel
          OrHash = T.type_alias do
            T.any(
              OpenAI::Beta::AgentTool::History,
              OpenAI::Internal::AnyHash
            )
          end

          sig { returns(T.nilable(String)) }
          attr_accessor :store_id

          # The type of the object. Always `history`.
          sig { returns(Symbol) }
          attr_accessor :type

          # Search, list, and read indexed session history.
          sig do
            params(

              store_id: T.nilable(String),

              type: Symbol
            )
              .returns(T.attached_class)
          end
          def self.new(

            store_id:,

            # The type of the object. Always `history`.

            type: :history
          )
          end

          sig do
            override.returns(
              {store_id: T.nilable(String), type: Symbol}
            )
          end
          def to_hash
          end

        end

        sig { override.returns(T::Array[OpenAI::Beta::AgentTool::Variants]) }
        def self.variants
        end

      end

    end

  end
end
