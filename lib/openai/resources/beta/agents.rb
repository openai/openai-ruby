# frozen_string_literal: true

module OpenAI
  module Resources
    class Beta
      class Agents
        # @return [OpenAI::Resources::Beta::Agents::Automations]
        attr_reader :automations

        # @return [OpenAI::Resources::Beta::Agents::Environments]
        attr_reader :environments

        # @return [OpenAI::Resources::Beta::Agents::HistoryStores]
        attr_reader :history_stores

        # @return [OpenAI::Resources::Beta::Agents::MemoryStores]
        attr_reader :memory_stores

        # @return [OpenAI::Resources::Beta::Agents::Vaults]
        attr_reader :vaults

        # @return [OpenAI::Resources::Beta::Agents::Sessions]
        attr_reader :sessions

        # Creates a reusable agent without storing credentials. See
        # [agent configuration](https://developers.openai.com/api/docs/guides/agents-api/configuration).
        #
        # @overload create(model:, compaction: nil, default_environment: nil, experimental: nil, instructions: nil, metadata: nil, multi_agent: nil, name: nil, reasoning: nil, service_tier: nil, text: nil, tools: nil, request_options: {})
        #
        # @param model [String]
        #   The model to use for the agent. The requested model name is preserved.
        #
        # @param compaction [OpenAI::Models::Beta::AgentCreateParams::Compaction, nil]
        #   Context compaction settings.
        #
        # @param default_environment [OpenAI::Models::Beta::AgentCreateParams::DefaultEnvironment::None, OpenAI::Models::Beta::AgentCreateParams::DefaultEnvironment::OpenAIHosted, nil]
        #   The default environment for new sessions. Omit it to choose an environment at
        #   session creation.
        #
        # @param experimental [OpenAI::Models::Beta::AgentCreateParams::Experimental]
        #   Experimental agent settings. All experimental features default to disabled.
        #
        # @param instructions [String, nil]
        #   Additional instructions appended to the agent's default base instructions. Omit
        #   or set to null to add no custom instructions.
        #
        # @param metadata [Hash{Symbol=>String}, nil]
        #   Up to 16 string key-value pairs, with keys up to 64 and values up to 512
        #   characters. Omission or null defaults to an empty map.
        #
        # @param multi_agent [OpenAI::Models::Beta::MultiAgentConfigParam, nil]
        #   Configuration for creating and coordinating subagents. Subagent tools are
        #   disabled by default.
        #
        # @param name [String, nil]
        #   A human-readable name for the agent. Omission or null leaves the agent unnamed.
        #
        # @param reasoning [OpenAI::Models::Beta::AgentReasoningParam, nil]
        #   Configuration for model reasoning. Omission uses the model's default effort.
        #
        # @param service_tier [Symbol, OpenAI::Models::Beta::AgentCreateParams::ServiceTier, nil]
        #   The service tier used for model requests. Defaults to `auto`.
        #
        # @param text [OpenAI::Models::Beta::AgentTextParam, nil]
        #   Configuration for generated text. Defaults to the `text` format and medium
        #   verbosity.
        #
        # @param tools [Array<OpenAI::Models::Beta::PersistedAgentToolParam::Function, OpenAI::Models::Beta::PersistedAgentToolParam::ToolSearch, OpenAI::Models::Beta::PersistedAgentToolParam::ProgrammaticToolCalling, OpenAI::Models::Beta::PersistedAgentToolParam::Mcp, OpenAI::Models::Beta::PersistedAgentToolParam::WebSearch, OpenAI::Models::Beta::PersistedAgentToolParam::ComputerUse, OpenAI::Models::Beta::PersistedAgentToolParam::Automations, OpenAI::Models::Beta::PersistedAgentToolParam::Memory, OpenAI::Models::Beta::PersistedAgentToolParam::History>, nil]
        #   Tools available to the agent. Defaults to an empty list. The tool list must fit
        #   within 3 MiB (3,145,728 bytes) of compact UTF-8 JSON.
        #
        # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [OpenAI::Models::Beta::Agent]
        #
        # @see OpenAI::Models::Beta::AgentCreateParams
        def create(params)
          parsed, options = OpenAI::Beta::AgentCreateParams.dump_request(params)
          @client.request(
            method: :post,
            path: "agents",
            headers: {"openai-beta" => "agents=v1"},
            body: parsed,
            model: OpenAI::Beta::Agent,
            security: {bearer_auth: true},
            options: options
          )
        end

        # Retrieves a reusable agent by ID. See
        # [agent configuration](https://developers.openai.com/api/docs/guides/agents-api/configuration).
        #
        # @overload retrieve(agent_id, request_options: {})
        #
        # @param agent_id [String]
        #   The ID of the reusable agent.
        #
        # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [OpenAI::Models::Beta::Agent]
        #
        # @see OpenAI::Models::Beta::AgentRetrieveParams
        def retrieve(agent_id, params = {})
          @client.request(
            method: :get,
            path: ["agents/%1$s", agent_id],
            headers: {"openai-beta" => "agents=v1"},
            model: OpenAI::Beta::Agent,
            security: {bearer_auth: true},
            options: params[:request_options]
          )
        end

        # Updates a reusable agent. See
        # [agent configuration](https://developers.openai.com/api/docs/guides/agents-api/configuration).
        #
        # @overload update(agent_id, compaction: nil, default_environment: nil, experimental: nil, instructions: nil, metadata: nil, model: nil, multi_agent: nil, name: nil, reasoning: nil, service_tier: nil, text: nil, tools: nil, request_options: {})
        #
        # @param agent_id [String]
        #   The ID of the reusable agent.
        #
        # @param compaction [OpenAI::Models::Beta::AgentUpdateParams::Compaction, nil]
        #   Context compaction settings.
        #
        # @param default_environment [OpenAI::Models::Beta::AgentUpdateParams::DefaultEnvironment::None, OpenAI::Models::Beta::AgentUpdateParams::DefaultEnvironment::OpenAIHosted, nil]
        #   Change the default environment for future sessions. Omit to keep it or pass null
        #   to remove it. With the same environment type, omitted or null fields keep their
        #   saved values. Each supplied value replaces the whole field. Supplying `env`
        #   replaces even the variables hidden by GET. Changing the type replaces the whole
        #   environment.
        #
        # @param experimental [OpenAI::Models::Beta::AgentUpdateParams::Experimental]
        #   Experimental settings to merge by key. Omitted settings keep their current
        #   values.
        #
        # @param instructions [String, nil]
        #   Additional instructions appended to the agent's default base instructions. Omit
        #   to leave unchanged.
        #
        # @param metadata [Hash{Symbol=>String}, nil]
        #   Replaces all metadata. Omit to leave unchanged, or pass null or {} to clear it.
        #   Up to 16 string key-value pairs, with keys up to 64 and values up to 512
        #   characters.
        #
        # @param model [String]
        #   The model to use for the agent. The requested model name is preserved.
        #
        # @param multi_agent [OpenAI::Models::Beta::MultiAgentConfigParam, nil]
        #   Configuration for creating and coordinating subagents.
        #
        # @param name [String, nil]
        #   A replacement name. Omit to leave unchanged, or pass null to clear it.
        #
        # @param reasoning [OpenAI::Models::Beta::AgentReasoningParam, nil]
        #   Configuration for model reasoning. Omit to keep the current settings; pass
        #   `null` to reset to the model's default effort.
        #
        # @param service_tier [Symbol, OpenAI::Models::Beta::AgentUpdateParams::ServiceTier, nil]
        #   The service tier used for model requests.
        #
        # @param text [OpenAI::Models::Beta::AgentTextParam, nil]
        #   Configuration for text generated by the agent.
        #
        # @param tools [Array<OpenAI::Models::Beta::PersistedAgentToolParam::Function, OpenAI::Models::Beta::PersistedAgentToolParam::ToolSearch, OpenAI::Models::Beta::PersistedAgentToolParam::ProgrammaticToolCalling, OpenAI::Models::Beta::PersistedAgentToolParam::Mcp, OpenAI::Models::Beta::PersistedAgentToolParam::WebSearch, OpenAI::Models::Beta::PersistedAgentToolParam::ComputerUse, OpenAI::Models::Beta::PersistedAgentToolParam::Automations, OpenAI::Models::Beta::PersistedAgentToolParam::Memory, OpenAI::Models::Beta::PersistedAgentToolParam::History>, nil]
        #   Replaces the tool list. Omit to leave it unchanged, or pass null to clear it.
        #   The replacement must fit within 3 MiB (3,145,728 bytes) of compact UTF-8 JSON.
        #
        # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [OpenAI::Models::Beta::Agent]
        #
        # @see OpenAI::Models::Beta::AgentUpdateParams
        def update(agent_id, params = {})
          parsed, options = OpenAI::Beta::AgentUpdateParams.dump_request(params)
          @client.request(
            method: :post,
            path: ["agents/%1$s", agent_id],
            headers: {"openai-beta" => "agents=v1"},
            body: parsed,
            model: OpenAI::Beta::Agent,
            security: {bearer_auth: true},
            options: options
          )
        end

        # Lists reusable agents in the current project. See
        # [agent configuration](https://developers.openai.com/api/docs/guides/agents-api/configuration).
        #
        # @overload list(after: nil, limit: nil, order: nil, request_options: {})
        #
        # @param after [String]
        #   Return resources after this resource ID in the selected order.
        #
        # @param limit [Integer]
        #   The maximum number of resources to return, between 1 and 100. Defaults to 20.
        #
        # @param order [Symbol, OpenAI::Models::Beta::AgentListParams::Order]
        #   The order in which resources are returned. Defaults to `desc`.
        #
        # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [OpenAI::Internal::CursorPage<OpenAI::Models::Beta::Agent>]
        #
        # @see OpenAI::Models::Beta::AgentListParams
        def list(params = {})
          parsed, options = OpenAI::Beta::AgentListParams.dump_request(params)
          query = OpenAI::Internal::Util.encode_query_params(parsed)
          @client.request(
            method: :get,
            path: "agents",
            query: query,
            headers: {"openai-beta" => "agents=v1"},
            page: OpenAI::Internal::CursorPage,
            model: OpenAI::Beta::Agent,
            security: {bearer_auth: true},
            options: options
          )
        end

        # Deletes a reusable agent. See
        # [agent configuration](https://developers.openai.com/api/docs/guides/agents-api/configuration).
        #
        # @overload delete(agent_id, request_options: {})
        #
        # @param agent_id [String]
        #   The ID of the reusable agent.
        #
        # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [OpenAI::Models::Beta::AgentDeleted]
        #
        # @see OpenAI::Models::Beta::AgentDeleteParams
        def delete(agent_id, params = {})
          @client.request(
            method: :delete,
            path: ["agents/%1$s", agent_id],
            headers: {"openai-beta" => "agents=v1"},
            model: OpenAI::Beta::AgentDeleted,
            security: {bearer_auth: true},
            options: params[:request_options]
          )
        end

        # @api private
        #
        # @param client [OpenAI::Client]
        def initialize(client:)
          @client = client
          @automations = OpenAI::Resources::Beta::Agents::Automations.new(client: client)
          @environments = OpenAI::Resources::Beta::Agents::Environments.new(client: client)
          @history_stores = OpenAI::Resources::Beta::Agents::HistoryStores.new(client: client)
          @memory_stores = OpenAI::Resources::Beta::Agents::MemoryStores.new(client: client)
          @vaults = OpenAI::Resources::Beta::Agents::Vaults.new(client: client)
          @sessions = OpenAI::Resources::Beta::Agents::Sessions.new(client: client)
        end
      end
    end
  end
end
