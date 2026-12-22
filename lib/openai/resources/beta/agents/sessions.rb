# frozen_string_literal: true

require_relative "../../../helpers/agents/session_stream_resource"

module OpenAI
  module Resources
    class Beta
      class Agents
        class Sessions
          # @return [OpenAI::Resources::Beta::Agents::Sessions::Subagents]
          attr_reader :subagents

          # @return [OpenAI::Resources::Beta::Agents::Sessions::Artifacts]
          attr_reader :artifacts

          # @return [OpenAI::Resources::Beta::Agents::Sessions::Items]
          attr_reader :items

          # @return [OpenAI::Resources::Beta::Agents::Sessions::OutcomeEvaluations]
          attr_reader :outcome_evaluations

          # @return [OpenAI::Resources::Beta::Agents::Sessions::Events]
          attr_reader :events

          # @return [OpenAI::Resources::Beta::Agents::Sessions::Traces]
          attr_reader :traces

          # @return [OpenAI::Resources::Beta::Agents::Sessions::Turns]
          attr_reader :turns

          # See {OpenAI::Resources::Beta::Agents::Sessions#create_streaming} for streaming
          # counterpart.
          #
          # Creates a managed agent session, optionally submits initial input, and returns
          # the session or streams its events when stream is true. See
          # [running sessions](https://developers.openai.com/api/docs/guides/agents-api/sessions).
          #
          # @overload create(access_programs: nil, agent: nil, agent_id: nil, environment: nil, events: nil, expires_after: nil, input: nil, metadata: nil, prompt_cache_options: nil, review: nil, spend_control: nil, stream_options: nil, vault_ids: nil, request_options: {})
          #
          # @param access_programs [OpenAI::Models::Beta::Agents::SessionCreateParams::AccessPrograms]
          #   Cyber access program for all turns in this session. Omit to use the model
          #   default.
          #
          # @param agent [OpenAI::Models::Beta::Agents::SessionCreateParams::Agent]
          #   Pass an inline agent with a model, overrides alongside `agent_id`, or an edited
          #   agent returned by GET. Changes apply only to this session.
          #
          # @param agent_id [String]
          #   The ID of an agent saved in your project or published by OpenAI. Omit `agent` to
          #   use its settings unchanged.
          #
          # @param environment [OpenAI::Models::Beta::EnvironmentParam::None, OpenAI::Models::Beta::EnvironmentParam::OpenAIHosted, OpenAI::Models::Beta::EnvironmentParam::SelfHosted]
          #   An execution environment or template for this session. Omit to use the agent's
          #   default environment. When overriding that default inline with the same type,
          #   omitted or null fields keep their saved values. Each supplied value replaces the
          #   whole field. Supply at most one of `environment` and
          #   `agent.default_environment`.
          #
          # @param events [Array<OpenAI::Models::Beta::AgentSessionInputParam::AgentSessionInputSetOutcome, OpenAI::Models::Beta::AgentSessionInputParam::AgentSessionInputClearOutcome, OpenAI::Models::Beta::AgentSessionInputParam::AgentSessionInputMcpApprovalRequestResult, OpenAI::Models::Beta::AgentSessionInputParam::AgentSessionInputComputerUseApprovalRequestResult, OpenAI::Models::Beta::AgentSessionInputParam::AgentSessionInputMessage, OpenAI::Models::Beta::AgentSessionInputParam::AgentSessionInputCancel, OpenAI::Models::Beta::AgentSessionInputParam::AgentSessionInputToolResult>, nil]
          #   Initial events may contain a set_outcome command, a message, or both in that
          #   order. Supply a message in either input or events, never both.
          #
          # @param expires_after [OpenAI::Models::Beta::AgentSessionExpirationParam, nil]
          #   Inactivity timeout. Send null to disable expiration. If session expiration is
          #   unavailable, omit this field. Even null is rejected.
          #
          # @param input [String, Array<OpenAI::Models::Beta::AgentSessionInputMessageParam, OpenAI::Models::Beta::Agents::SessionCreateParams::Input::UnionMember1::User, OpenAI::Models::Beta::Agents::SessionCreateParams::Input::UnionMember1::Developer, OpenAI::Models::Beta::Agents::SessionCreateParams::Input::UnionMember1::Assistant, OpenAI::Models::Beta::Agents::SessionCreateParams::Input::UnionMember1::FunctionCall, OpenAI::Models::Beta::Agents::SessionCreateParams::Input::UnionMember1::FunctionCallOutput>, nil]
          #   Initial input to submit when the session is created. A string is shorthand for a
          #   single user message. Required when `environment.type` is `none`, or when
          #   `stream` is `true` for an environment that is not `self_hosted`; optional for
          #   self-hosted and non-streaming execution environments.
          #
          # @param metadata [Hash{Symbol=>String}, nil]
          #   Up to 16 string key-value pairs, with keys up to 64 and values up to 512
          #   characters. Omission or null defaults to an empty map.
          #
          # @param prompt_cache_options [OpenAI::Models::Beta::Agents::SessionCreateParams::PromptCacheOptions, nil]
          #   Default prompt cache lifetime for turns in this session. Omit to use the model
          #   default.
          #
          # @param review [Symbol, OpenAI::Models::Beta::Agents::SessionCreateParams::Review]
          #   Action review mode. Omit to use none.
          #
          # @param spend_control [OpenAI::Models::Beta::Agents::SessionCreateParams::SpendControl, nil]
          #   Optional spending limit in USD cents. Omission or null creates an unlimited
          #   session.
          #
          # @param stream_options [OpenAI::Models::Beta::Agents::SessionCreateParams::StreamOptions]
          #   Options for the event stream. Only allowed when `stream` is `true`.
          #
          # @param vault_ids [Array<String>, nil]
          #   The IDs of vaults made available to the session.
          #
          # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [OpenAI::Models::Beta::AgentSession]
          #
          # @see OpenAI::Models::Beta::Agents::SessionCreateParams
          def create(params = {})
            parsed, options = OpenAI::Beta::Agents::SessionCreateParams.dump_request(params)
            if parsed[:stream]
              message = "Please use `#create_streaming` for the streaming use case."
              raise ArgumentError.new(message)
            end

            @client.request(
              method: :post,
              path: "agents/sessions",
              headers: {"openai-beta" => "agents=v1"},
              body: parsed,
              model: OpenAI::Beta::AgentSession,
              security: {bearer_auth: true},
              options: options
            )
          end

          # See {OpenAI::Resources::Beta::Agents::Sessions#create} for non-streaming
          # counterpart.
          #
          # Creates a managed agent session, optionally submits initial input, and returns
          # the session or streams its events when stream is true. See
          # [running sessions](https://developers.openai.com/api/docs/guides/agents-api/sessions).
          #
          # @overload create_streaming(access_programs: nil, agent: nil, agent_id: nil, environment: nil, events: nil, expires_after: nil, input: nil, output_type: nil, tool_handlers: {}, metadata: nil, prompt_cache_options: nil, review: nil, spend_control: nil, stream_options: nil, vault_ids: nil, request_options: {})
          #
          # @param access_programs [OpenAI::Models::Beta::Agents::SessionCreateParams::AccessPrograms]
          #   Cyber access program for all turns in this session. Omit to use the model
          #   default.
          #
          # @param agent [OpenAI::Models::Beta::Agents::SessionCreateParams::Agent]
          #   Pass an inline agent with a model, overrides alongside `agent_id`, or an edited
          #   agent returned by GET. Changes apply only to this session.
          #
          # @param agent_id [String]
          #   The ID of an agent saved in your project or published by OpenAI. Omit `agent` to
          #   use its settings unchanged.
          #
          # @param environment [OpenAI::Models::Beta::EnvironmentParam::None, OpenAI::Models::Beta::EnvironmentParam::OpenAIHosted, OpenAI::Models::Beta::EnvironmentParam::SelfHosted]
          #   An execution environment or template for this session. Omit to use the agent's
          #   default environment. When overriding that default inline with the same type,
          #   omitted or null fields keep their saved values. Each supplied value replaces the
          #   whole field. Supply at most one of `environment` and
          #   `agent.default_environment`.
          #
          # @param events [Array<OpenAI::Models::Beta::AgentSessionInputParam::AgentSessionInputSetOutcome, OpenAI::Models::Beta::AgentSessionInputParam::AgentSessionInputClearOutcome, OpenAI::Models::Beta::AgentSessionInputParam::AgentSessionInputMcpApprovalRequestResult, OpenAI::Models::Beta::AgentSessionInputParam::AgentSessionInputComputerUseApprovalRequestResult, OpenAI::Models::Beta::AgentSessionInputParam::AgentSessionInputMessage, OpenAI::Models::Beta::AgentSessionInputParam::AgentSessionInputCancel, OpenAI::Models::Beta::AgentSessionInputParam::AgentSessionInputToolResult>, nil]
          #   Initial events may contain a set_outcome command, a message, or both in that
          #   order. Supply a message in either input or events, never both.
          #
          # @param expires_after [OpenAI::Models::Beta::AgentSessionExpirationParam, nil]
          #   Inactivity timeout. Send null to disable expiration. If session expiration is
          #   unavailable, omit this field. Even null is rejected.
          #
          # @param input [String, Array<OpenAI::Models::Beta::AgentSessionInputMessageParam, OpenAI::Models::Beta::Agents::SessionCreateParams::Input::UnionMember1::User, OpenAI::Models::Beta::Agents::SessionCreateParams::Input::UnionMember1::Developer, OpenAI::Models::Beta::Agents::SessionCreateParams::Input::UnionMember1::Assistant, OpenAI::Models::Beta::Agents::SessionCreateParams::Input::UnionMember1::FunctionCall, OpenAI::Models::Beta::Agents::SessionCreateParams::Input::UnionMember1::FunctionCallOutput>, nil]
          #   Initial input to submit when the session is created. A string is shorthand for a
          #   single user message. Required when `environment.type` is `none`, or when
          #   `stream` is `true` for an environment that is not `self_hosted`; optional for
          #   self-hosted and non-streaming execution environments.
          #
          # @param metadata [Hash{Symbol=>String}, nil]
          #   Up to 16 string key-value pairs, with keys up to 64 and values up to 512
          #   characters. Omission or null defaults to an empty map.
          #
          # @param prompt_cache_options [OpenAI::Models::Beta::Agents::SessionCreateParams::PromptCacheOptions, nil]
          #   Default prompt cache lifetime for turns in this session. Omit to use the model
          #   default.
          #
          # @param review [Symbol, OpenAI::Models::Beta::Agents::SessionCreateParams::Review]
          #   Action review mode. Omit to use none.
          #
          # @param spend_control [OpenAI::Models::Beta::Agents::SessionCreateParams::SpendControl, nil]
          #   Optional spending limit in USD cents. Omission or null creates an unlimited
          #   session.
          #
          # @param stream_options [OpenAI::Models::Beta::Agents::SessionCreateParams::StreamOptions]
          #   Options for the event stream. Only allowed when `stream` is `true`.
          #
          # @param vault_ids [Array<String>, nil]
          #   The IDs of vaults made available to the session.
          #
          # @param output_type [Class<OpenAI::BaseModel>, nil] Beta: configure and parse a structured answer.
          # @param tool_handlers [Hash{String=>Proc}] Local handlers for initial-turn function calls (not sent to the API).
          #
          # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [OpenAI::Helpers::Beta::Agents::CreationStream]
          #
          # @see OpenAI::Models::Beta::Agents::SessionCreateParams
          def create_streaming(params = {})
            params = params.to_h.transform_keys { _1.is_a?(String) ? _1.to_sym : _1 }
            output_type = params.delete(:output_type)
            tool_handlers = params.delete(:tool_handlers)
            parser = OpenAI::Helpers::Beta::Agents::OutputParser.new(output_type) unless output_type.nil?
            parsed, options = OpenAI::Beta::Agents::SessionCreateParams.dump_request(params)
            unless parsed.fetch(:stream, true)
              message = "Please use `#create` for the non-streaming use case."
              raise ArgumentError.new(message)
            end

            parser&.prepare_request(parsed)
            parsed.store(:stream, true)
            stream = @client.request(
              method: :post,
              path: "agents/sessions",
              headers: {
                "openai-beta" => "agents=v1",
                "accept" => "text/event-stream",
                "accept-encoding" => "identity"
              },
              body: parsed,
              stream_mode: :events,
              stream: OpenAI::Helpers::Beta::Agents::CreationStream,
              model: OpenAI::Beta::AgentSessionEvent,
              security: {bearer_auth: true},
              options: options
            )
            if tool_handlers
              stream.configure_tool_handlers(sessions: self, tool_handlers: tool_handlers, request_options: options)
            end

            stream.configure_output_parser(parser)
          end

          # Retrieves the current state of a managed agent session. See
          # [managing sessions](https://developers.openai.com/api/docs/guides/agents-api/sessions/manage).
          #
          # @overload retrieve(session_id, request_options: {})
          #
          # @param session_id [String]
          #   The ID of the session.
          #
          # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [OpenAI::Models::Beta::AgentSession]
          #
          # @see OpenAI::Models::Beta::Agents::SessionRetrieveParams
          def retrieve(session_id, params = {})
            @client.request(
              method: :get,
              path: ["agents/sessions/%1$s", session_id],
              headers: {"openai-beta" => "agents=v1"},
              model: OpenAI::Beta::AgentSession,
              security: {bearer_auth: true},
              options: params[:request_options]
            )
          end

          # Updates session tools, vaults, metadata, model, reasoning effort, service tier,
          # or the default prompt cache lifetime. Model settings apply to subsequent turns.
          # Omitted fields are unchanged. See
          # [managing sessions](https://developers.openai.com/api/docs/guides/agents-api/sessions/manage).
          #
          # @overload update(session_id, access_programs: nil, agent: nil, expires_after: nil, metadata: nil, prompt_cache_options: nil, review: nil, spend_control: nil, vault_ids: nil, request_options: {})
          #
          # @param session_id [String]
          #   The ID of the session.
          #
          # @param access_programs [OpenAI::Models::Beta::Agents::SessionUpdateParams::AccessPrograms, nil]
          #   Cyber program for subsequent turns. Send null to restore the model default.
          #
          # @param agent [OpenAI::Models::Beta::Agents::SessionUpdateParams::Agent]
          #   Agent settings to update on this session. Omitted fields stay unchanged.
          #
          # @param expires_after [OpenAI::Models::Beta::AgentSessionExpirationParam, nil]
          #   Inactivity timeout. Send null to disable expiration. If session expiration is
          #   unavailable, omit this field. Even null is rejected.
          #
          # @param metadata [Hash{Symbol=>String}, nil]
          #   Replaces all metadata. Omit to leave unchanged, or pass null or {} to clear it.
          #   Up to 16 string key-value pairs, with keys up to 64 and values up to 512
          #   characters.
          #
          # @param prompt_cache_options [OpenAI::Models::Beta::Agents::SessionUpdateParams::PromptCacheOptions, nil]
          #   Default prompt cache lifetime for future turns. Send null to clear the session
          #   default.
          #
          # @param review [Symbol, OpenAI::Models::Beta::Agents::SessionUpdateParams::Review]
          #   Default action review for new root turns. Existing turns and their subagents
          #   keep their review mode.
          #
          # @param spend_control [OpenAI::Models::Beta::Agents::SessionUpdateParams::SpendControl, nil]
          #   Omit to retain the limit; null or a null limit removes it without resetting
          #   spend.
          #
          # @param vault_ids [Array<String>, nil]
          #   Replaces the session's referenced vaults. Omit to retain them; null or [] clears
          #   them.
          #
          # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [OpenAI::Models::Beta::AgentSession]
          #
          # @see OpenAI::Models::Beta::Agents::SessionUpdateParams
          def update(session_id, params = {})
            parsed, options = OpenAI::Beta::Agents::SessionUpdateParams.dump_request(params)
            @client.request(
              method: :post,
              path: ["agents/sessions/%1$s", session_id],
              headers: {"openai-beta" => "agents=v1"},
              body: parsed,
              model: OpenAI::Beta::AgentSession,
              security: {bearer_auth: true},
              options: options
            )
          end

          # Lists managed agent sessions using ID-based pagination and the requested sort
          # order. See
          # [managing sessions](https://developers.openai.com/api/docs/guides/agents-api/sessions/manage).
          #
          # @overload list(after: nil, agent_id: nil, fleet_id: nil, limit: nil, metadata: nil, order: nil, request_options: {})
          #
          # @param after [String]
          #   Return resources after this resource ID in the selected order.
          #
          # @param agent_id [String]
          #   Only return sessions whose root agent has this ID. Omit to return sessions for
          #   all agents.
          #
          # @param fleet_id [String]
          #   Filter by authenticated fleet membership, including finalizers.
          #
          # @param limit [Integer]
          #   The maximum number of resources to return, between 1 and 100. Defaults to 20.
          #
          # @param metadata [Hash{Symbol=>String}]
          #   Exact string matches supplied as `metadata[key]=value`. All supplied pairs must
          #   match. Up to 16 pairs, with keys from 1 to 64 characters and values up to 512
          #   characters. New sessions and metadata updates may take time to appear in
          #   filtered results.
          #
          # @param order [Symbol, OpenAI::Models::Beta::Agents::SessionListParams::Order]
          #   The order in which resources are returned. Defaults to `desc`.
          #
          # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [OpenAI::Internal::CursorPage<OpenAI::Models::Beta::AgentSession>]
          #
          # @see OpenAI::Models::Beta::Agents::SessionListParams
          def list(params = {})
            parsed, options = OpenAI::Beta::Agents::SessionListParams.dump_request(params)
            query = OpenAI::Internal::Util.encode_query_params(parsed)
            @client.request(
              method: :get,
              path: "agents/sessions",
              query: query,
              headers: {"openai-beta" => "agents=v1"},
              page: OpenAI::Internal::CursorPage,
              model: OpenAI::Beta::AgentSession,
              security: {bearer_auth: true},
              options: options
            )
          end

          # Removes a managed agent session from the public API and returns a deletion
          # confirmation. If backend execution has ended, deletion can cancel a still-open
          # public turn and abandon unpublished outputs. Deletion may stop an active turn.
          # If an active turn prevents deletion, cancel it or wait for it to finish, then
          # retry. Physical cleanup may continue asynchronously. See
          # [managing sessions](https://developers.openai.com/api/docs/guides/agents-api/sessions/manage).
          #
          # @overload delete(session_id, request_options: {})
          #
          # @param session_id [String]
          #   The ID of the session.
          #
          # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [OpenAI::Models::Beta::AgentSessionDeleted]
          #
          # @see OpenAI::Models::Beta::Agents::SessionDeleteParams
          def delete(session_id, params = {})
            @client.request(
              method: :delete,
              path: ["agents/sessions/%1$s", session_id],
              headers: {"openai-beta" => "agents=v1"},
              model: OpenAI::Beta::AgentSessionDeleted,
              security: {bearer_auth: true},
              options: params[:request_options]
            )
          end

          # @api private
          #
          # @param client [OpenAI::Client]
          def initialize(client:)
            @client = client
            @subagents = OpenAI::Resources::Beta::Agents::Sessions::Subagents.new(client: client)
            @artifacts = OpenAI::Resources::Beta::Agents::Sessions::Artifacts.new(client: client)
            @items = OpenAI::Resources::Beta::Agents::Sessions::Items.new(client: client)
            @outcome_evaluations = OpenAI::Resources::Beta::Agents::Sessions::OutcomeEvaluations.new(client: client)
            @events = OpenAI::Resources::Beta::Agents::Sessions::Events.new(client: client)
            @traces = OpenAI::Resources::Beta::Agents::Sessions::Traces.new(client: client)
            @turns = OpenAI::Resources::Beta::Agents::Sessions::Turns.new(client: client)
          end
        end
      end
    end
  end
end
