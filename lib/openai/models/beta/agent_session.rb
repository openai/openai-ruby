# frozen_string_literal: true

module OpenAI
  module Models
    module Beta
      class AgentSession < OpenAI::Internal::Type::BaseModel
        # @!attribute id
        #   The ID of the session.
        #
        #   @return [String]
        required :id, String

        # @!attribute agent
        #   The agent running in the session.
        #
        #   @return [OpenAI::Models::Beta::AgentSession::Agent]
        required :agent, -> { OpenAI::Beta::AgentSession::Agent }

        # @!attribute created_at
        #   The Unix timestamp, in seconds, when the session was created.
        #
        #   @return [Integer]
        required :created_at, Integer

        # @!attribute environment
        #   The execution environment for the session.
        #
        #   @return [OpenAI::Models::Beta::Environment::None, OpenAI::Models::Beta::Environment::OpenAIHosted, OpenAI::Models::Beta::Environment::SelfHosted]
        required :environment, union: -> { OpenAI::Beta::Environment }

        # @!attribute error
        #   The error that caused the session to fail, if any.
        #
        #   @return [String, nil]
        required :error, String, nil?: true

        # @!attribute last_active_at
        #   The Unix timestamp, in seconds, when the session was last active.
        #
        #   @return [Integer]
        required :last_active_at, Integer

        # @!attribute metadata
        #   Custom string key-value pairs attached to the session.
        #
        #   @return [Hash{Symbol=>String}]
        required :metadata, OpenAI::Internal::Type::HashOf[String]

        # @!attribute object
        #   The object type. Always `agent.session`.
        #
        #   @return [Symbol, :"agent.session"]
        required :object, const: :"agent.session"

        # @!attribute required_actions
        #   Actions that must be completed before the session can continue.
        #
        #   @return [Array<OpenAI::Models::Beta::AgentSession::RequiredAction::McpApprovalRequest, OpenAI::Models::Beta::AgentSession::RequiredAction::ComputerUseApprovalRequest, OpenAI::Models::Beta::AgentSession::RequiredAction::FunctionCall, OpenAI::Models::Beta::AgentSession::RequiredAction::EnvironmentConnection>]
        required(
          :required_actions,
          -> { OpenAI::Internal::Type::ArrayOf[union: OpenAI::Beta::AgentSession::RequiredAction] }
        )

        # @!attribute spend_control
        #   Spending limit and best-effort consumption, in USD cents. The limit is null for
        #   an unlimited session. Consumption is null when unavailable.
        #
        #   @return [OpenAI::Models::Beta::AgentSession::SpendControl]
        required :spend_control, -> { OpenAI::Beta::AgentSession::SpendControl }

        # @!attribute status
        #   The current status of the session.
        #
        #   @return [Symbol, OpenAI::Models::Beta::AgentSession::Status]
        required :status, enum: -> { OpenAI::Beta::AgentSession::Status }

        # @!attribute usage
        #   Best-effort token usage for the session, including its subagents, or null if
        #   unknown. Recorded usage may change.
        #
        #   @return [OpenAI::Models::Beta::TokenUsage, nil]
        required :usage, -> { OpenAI::Beta::TokenUsage }, nil?: true

        # @!attribute vault_ids
        #   The IDs of vaults made available to the session.
        #
        #   @return [Array<String>]
        required :vault_ids, OpenAI::Internal::Type::ArrayOf[String]

        # @!attribute expires_after
        #   Inactivity timeout, or null if the session does not expire.
        #
        #   @return [OpenAI::Models::Beta::AgentSessionExpiration, nil]
        optional :expires_after, -> { OpenAI::Beta::AgentSessionExpiration }, nil?: true

        # @!attribute outcome
        #   The outcome configured by input events, if any.
        #
        #   @return [OpenAI::Models::Beta::AgentSession::Outcome, nil]
        optional :outcome, -> { OpenAI::Beta::AgentSession::Outcome }, nil?: true

        # @!attribute prompt_cache_options
        #   Default prompt cache lifetime for turns in this session, when configured.
        #
        #   @return [OpenAI::Models::Beta::AgentSession::PromptCacheOptions, nil]
        optional :prompt_cache_options, -> { OpenAI::Beta::AgentSession::PromptCacheOptions }, nil?: true

        # @!attribute review
        #   Review applied to eligible actions in this session. Omission means none.
        #
        #   @return [Symbol, OpenAI::Models::Beta::AgentSession::Review, nil]
        optional :review, enum: -> { OpenAI::Beta::AgentSession::Review }

        # @!method initialize(id:, agent:, created_at:, environment:, error:, last_active_at:, metadata:, required_actions:, spend_control:, status:, usage:, vault_ids:, expires_after: nil, outcome: nil, prompt_cache_options: nil, review: nil, object: :"agent.session")
        #   A Managed Agents session.
        #
        #   @param id [String]
        #     The ID of the session.
        #
        #   @param agent [OpenAI::Models::Beta::AgentSession::Agent]
        #     The agent running in the session.
        #
        #   @param created_at [Integer]
        #     The Unix timestamp, in seconds, when the session was created.
        #
        #   @param environment [OpenAI::Models::Beta::Environment::None, OpenAI::Models::Beta::Environment::OpenAIHosted, OpenAI::Models::Beta::Environment::SelfHosted]
        #     The execution environment for the session.
        #
        #   @param error [String, nil]
        #     The error that caused the session to fail, if any.
        #
        #   @param last_active_at [Integer]
        #     The Unix timestamp, in seconds, when the session was last active.
        #
        #   @param metadata [Hash{Symbol=>String}]
        #     Custom string key-value pairs attached to the session.
        #
        #   @param required_actions [Array<OpenAI::Models::Beta::AgentSession::RequiredAction::McpApprovalRequest, OpenAI::Models::Beta::AgentSession::RequiredAction::ComputerUseApprovalRequest, OpenAI::Models::Beta::AgentSession::RequiredAction::FunctionCall, OpenAI::Models::Beta::AgentSession::RequiredAction::EnvironmentConnection>]
        #     Actions that must be completed before the session can continue.
        #
        #   @param spend_control [OpenAI::Models::Beta::AgentSession::SpendControl]
        #     Spending limit and best-effort consumption, in USD cents. The limit is null for
        #     an unlimited session. Consumption is null when unavailable.
        #
        #   @param status [Symbol, OpenAI::Models::Beta::AgentSession::Status]
        #     The current status of the session.
        #
        #   @param usage [OpenAI::Models::Beta::TokenUsage, nil]
        #     Best-effort token usage for the session, including its subagents, or null if
        #     unknown. Recorded usage may change.
        #
        #   @param vault_ids [Array<String>]
        #     The IDs of vaults made available to the session.
        #
        #   @param expires_after [OpenAI::Models::Beta::AgentSessionExpiration, nil]
        #     Inactivity timeout, or null if the session does not expire.
        #
        #   @param outcome [OpenAI::Models::Beta::AgentSession::Outcome, nil]
        #     The outcome configured by input events, if any.
        #
        #   @param prompt_cache_options [OpenAI::Models::Beta::AgentSession::PromptCacheOptions, nil]
        #     Default prompt cache lifetime for turns in this session, when configured.
        #
        #   @param review [Symbol, OpenAI::Models::Beta::AgentSession::Review]
        #     Review applied to eligible actions in this session. Omission means none.
        #
        #   @param object [Symbol, :"agent.session"]
        #     The object type. Always `agent.session`.

        # @see OpenAI::Models::Beta::AgentSession#agent
        class Agent < OpenAI::Internal::Type::BaseModel
          # @!attribute id
          #   The ID of the agent.
          #
          #   @return [String]
          required :id, String

          # @!attribute instructions
          #   Custom instructions appended to the agent's default base instructions.
          #
          #   @return [String, nil]
          required :instructions, String, nil?: true

          # @!attribute model
          #   The model used by the agent.
          #
          #   @return [String]
          required :model, String

          # @!attribute multi_agent
          #   Configuration for creating and coordinating subagents.
          #
          #   @return [OpenAI::Models::Beta::MultiAgentConfig]
          required :multi_agent, -> { OpenAI::Beta::MultiAgentConfig }

          # @!attribute name
          #   The reusable agent's name when the session was created, or null if no name was
          #   saved. Later changes to the agent's name do not affect this value.
          #
          #   @return [String, nil]
          required :name, String, nil?: true

          # @!attribute reasoning
          #   The agent's reasoning configuration.
          #
          #   @return [OpenAI::Models::Beta::AgentReasoning]
          required :reasoning, -> { OpenAI::Beta::AgentReasoning }

          # @!attribute service_tier
          #   The effective service-tier policy for model requests. Defaults to `auto`.
          #
          #   @return [Symbol, OpenAI::Models::Beta::AgentSession::Agent::ServiceTier]
          required :service_tier, enum: -> { OpenAI::Beta::AgentSession::Agent::ServiceTier }

          # @!attribute text
          #   Configuration for text generated by the agent.
          #
          #   @return [OpenAI::Models::Beta::AgentText]
          required :text, -> { OpenAI::Beta::AgentText }

          # @!attribute tools
          #   Tools available to the agent.
          #
          #   @return [Array<OpenAI::Models::Beta::AgentTool::Function, OpenAI::Models::Beta::AgentTool::ProgrammaticToolCalling, OpenAI::Models::Beta::AgentTool::Mcp, OpenAI::Models::Beta::AgentTool::WebSearch, OpenAI::Models::Beta::AgentTool::ComputerUse, OpenAI::Models::Beta::AgentTool::Automations, OpenAI::Models::Beta::AgentTool::Memory, OpenAI::Models::Beta::AgentTool::History>]
          required :tools, -> { OpenAI::Internal::Type::ArrayOf[union: OpenAI::Beta::AgentTool] }

          # @!attribute compaction
          #   The effective context compaction settings.
          #
          #   @return [OpenAI::Models::Beta::AgentSession::Agent::Compaction, nil]
          optional :compaction, -> { OpenAI::Beta::AgentSession::Agent::Compaction }

          # @!attribute experimental
          #   The effective experimental settings for the agent.
          #
          #   @return [OpenAI::Models::Beta::AgentSession::Agent::Experimental, nil]
          optional :experimental, -> { OpenAI::Beta::AgentSession::Agent::Experimental }

          # @!method initialize(id:, instructions:, model:, multi_agent:, name:, reasoning:, service_tier:, text:, tools:, compaction: nil, experimental: nil)
          #   The agent running in the session.
          #
          #   @param id [String]
          #     The ID of the agent.
          #
          #   @param instructions [String, nil]
          #     Custom instructions appended to the agent's default base instructions.
          #
          #   @param model [String]
          #     The model used by the agent.
          #
          #   @param multi_agent [OpenAI::Models::Beta::MultiAgentConfig]
          #     Configuration for creating and coordinating subagents.
          #
          #   @param name [String, nil]
          #     The reusable agent's name when the session was created, or null if no name was
          #     saved. Later changes to the agent's name do not affect this value.
          #
          #   @param reasoning [OpenAI::Models::Beta::AgentReasoning]
          #     The agent's reasoning configuration.
          #
          #   @param service_tier [Symbol, OpenAI::Models::Beta::AgentSession::Agent::ServiceTier]
          #     The effective service-tier policy for model requests. Defaults to `auto`.
          #
          #   @param text [OpenAI::Models::Beta::AgentText]
          #     Configuration for text generated by the agent.
          #
          #   @param tools [Array<OpenAI::Models::Beta::AgentTool::Function, OpenAI::Models::Beta::AgentTool::ProgrammaticToolCalling, OpenAI::Models::Beta::AgentTool::Mcp, OpenAI::Models::Beta::AgentTool::WebSearch, OpenAI::Models::Beta::AgentTool::ComputerUse, OpenAI::Models::Beta::AgentTool::Automations, OpenAI::Models::Beta::AgentTool::Memory, OpenAI::Models::Beta::AgentTool::History>]
          #     Tools available to the agent.
          #
          #   @param compaction [OpenAI::Models::Beta::AgentSession::Agent::Compaction]
          #     The effective context compaction settings.
          #
          #   @param experimental [OpenAI::Models::Beta::AgentSession::Agent::Experimental]
          #     The effective experimental settings for the agent.

          # The effective service-tier policy for model requests. Defaults to `auto`.
          #
          # @see OpenAI::Models::Beta::AgentSession::Agent#service_tier
          module ServiceTier
            extend OpenAI::Internal::Type::Enum

            AUTO = :auto
            DEFAULT = :default
            FLEX = :flex
            PRIORITY = :priority
            FAST = :fast
            ULTRAFAST = :ultrafast

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # @see OpenAI::Models::Beta::AgentSession::Agent#compaction
          class Compaction < OpenAI::Internal::Type::BaseModel
            # @!attribute async
            #   Always false. Context compaction is blocking.
            #
            #   @return [Boolean]
            required :async, OpenAI::Internal::Type::Boolean

            # @!method initialize(async:)
            #   The effective context compaction settings.
            #
            #   @param async [Boolean]
            #     Always false. Context compaction is blocking.
          end

          # @see OpenAI::Models::Beta::AgentSession::Agent#experimental
          class Experimental < OpenAI::Internal::Type::BaseModel
            # @!attribute time_awareness
            #   Whether the model receives periodic current-time reminders.
            #
            #   @return [Boolean]
            required :time_awareness, OpenAI::Internal::Type::Boolean

            # @!method initialize(time_awareness:)
            #   The effective experimental settings for the agent.
            #
            #   @param time_awareness [Boolean]
            #     Whether the model receives periodic current-time reminders.
          end
        end

        # An action that must be completed before a session can continue.
        module RequiredAction
          extend OpenAI::Internal::Type::Union

          discriminator :type

          # Respond to an MCP tool-call approval request.
          variant :mcp_approval_request, -> { OpenAI::Beta::AgentSession::RequiredAction::McpApprovalRequest }

          # Respond to a computer-use request.
          variant(
            :computer_use_approval_request,
            -> { OpenAI::Beta::AgentSession::RequiredAction::ComputerUseApprovalRequest }
          )

          # Run a function tool and submit its result.
          variant :function_call, -> { OpenAI::Beta::AgentSession::RequiredAction::FunctionCall }

          # Reconnect a session environment.
          variant :environment_connection, -> { OpenAI::Beta::AgentSession::RequiredAction::EnvironmentConnection }

          class McpApprovalRequest < OpenAI::Internal::Type::BaseModel
            # @!attribute request
            #   Information for presenting an MCP approval.
            #
            #   @return [OpenAI::Models::Beta::AgentSession::RequiredAction::McpApprovalRequest::Request]
            required :request, -> { OpenAI::Beta::AgentSession::RequiredAction::McpApprovalRequest::Request }

            # @!attribute request_id
            #   The opaque approval ID to echo when responding.
            #
            #   @return [String]
            required :request_id, String

            # @!attribute turn_id
            #   The turn that requested approval.
            #
            #   @return [String]
            required :turn_id, String

            # @!attribute type
            #   The type of the object. Always `mcp_approval_request`.
            #
            #   @return [Symbol, :mcp_approval_request]
            required :type, const: :mcp_approval_request

            # @!method initialize(request:, request_id:, turn_id:, type: :mcp_approval_request)
            #   Respond to an MCP tool-call approval request.
            #
            #   @param request [OpenAI::Models::Beta::AgentSession::RequiredAction::McpApprovalRequest::Request]
            #     Information for presenting an MCP approval.
            #
            #   @param request_id [String]
            #     The opaque approval ID to echo when responding.
            #
            #   @param turn_id [String]
            #     The turn that requested approval.
            #
            #   @param type [Symbol, :mcp_approval_request]
            #     The type of the object. Always `mcp_approval_request`.

            # @see OpenAI::Models::Beta::AgentSession::RequiredAction::McpApprovalRequest#request
            class Request < OpenAI::Internal::Type::BaseModel
              # @!attribute arguments
              #   The tool arguments as JSON, or null when CCA does not provide them.
              #
              #   @return [Object]
              required :arguments, OpenAI::Internal::Type::Unknown

              # @!attribute message
              #
              #   @return [String]
              required :message, String

              # @!attribute name
              #   The tool name, or null when CCA does not provide it.
              #
              #   @return [String, nil]
              required :name, String, nil?: true

              # @!attribute server_label
              #
              #   @return [String]
              required :server_label, String

              # @!attribute type
              #   The type of the object. Always `mcp_tool_call`.
              #
              #   @return [Symbol, :mcp_tool_call]
              required :type, const: :mcp_tool_call

              # @!method initialize(arguments:, message:, name:, server_label:, type: :mcp_tool_call)
              #   Information for presenting an MCP approval.
              #
              #   @param arguments [Object]
              #     The tool arguments as JSON, or null when CCA does not provide them.
              #
              #   @param message [String]
              #
              #   @param name [String, nil]
              #     The tool name, or null when CCA does not provide it.
              #
              #   @param server_label [String]
              #
              #   @param type [Symbol, :mcp_tool_call]
              #     The type of the object. Always `mcp_tool_call`.
            end
          end

          class ComputerUseApprovalRequest < OpenAI::Internal::Type::BaseModel
            # @!attribute request
            #   The information needed to render the request.
            #
            #   @return [OpenAI::Models::Beta::AgentSession::RequiredAction::ComputerUseApprovalRequest::Request::BrowserAuthentication, OpenAI::Models::Beta::AgentSession::RequiredAction::ComputerUseApprovalRequest::Request::BrowserOriginAccess]
            required(
              :request,
              union: -> { OpenAI::Beta::AgentSession::RequiredAction::ComputerUseApprovalRequest::Request }
            )

            # @!attribute request_id
            #   The registered request ID to echo when responding.
            #
            #   @return [String]
            required :request_id, String

            # @!attribute turn_id
            #   The turn that requested approval.
            #
            #   @return [String]
            required :turn_id, String

            # @!attribute type
            #   The type of the object. Always `computer_use_approval_request`.
            #
            #   @return [Symbol, :computer_use_approval_request]
            required :type, const: :computer_use_approval_request

            # @!method initialize(request:, request_id:, turn_id:, type: :computer_use_approval_request)
            #   Respond to a computer-use request.
            #
            #   @param request [OpenAI::Models::Beta::AgentSession::RequiredAction::ComputerUseApprovalRequest::Request::BrowserAuthentication, OpenAI::Models::Beta::AgentSession::RequiredAction::ComputerUseApprovalRequest::Request::BrowserOriginAccess]
            #     The information needed to render the request.
            #
            #   @param request_id [String]
            #     The registered request ID to echo when responding.
            #
            #   @param turn_id [String]
            #     The turn that requested approval.
            #
            #   @param type [Symbol, :computer_use_approval_request]
            #     The type of the object. Always `computer_use_approval_request`.

            # The information needed to render the request.
            #
            # @see OpenAI::Models::Beta::AgentSession::RequiredAction::ComputerUseApprovalRequest#request
            module Request
              extend OpenAI::Internal::Type::Union

              discriminator :type

              # A registered form awaiting the application's response.
              variant(
                :browser_authentication,
                -> {
                  OpenAI::Beta::AgentSession::RequiredAction::ComputerUseApprovalRequest::Request::BrowserAuthentication
                }
              )

              # A browser origin awaiting the application's approval decision.
              variant(
                :browser_origin_access,
                -> {
                  OpenAI::Beta::AgentSession::RequiredAction::ComputerUseApprovalRequest::Request::BrowserOriginAccess
                }
              )

              class BrowserAuthentication < OpenAI::Internal::Type::BaseModel
                # @!attribute credential_origin
                #   The registered form or frame origin where values will be entered.
                #
                #   @return [String, nil]
                required :credential_origin, String, nil?: true

                # @!attribute fields
                #   Controls to render. All submitted values are sensitive.
                #
                #   @return [Array<OpenAI::Models::Beta::AgentSession::RequiredAction::ComputerUseApprovalRequest::Request::BrowserAuthentication::Field>]
                required(
                  :fields,
                  -> do
                    OpenAI::Internal::Type::ArrayOf[
                      OpenAI::Beta::AgentSession::RequiredAction::ComputerUseApprovalRequest::Request::BrowserAuthentication::Field
                    ]
                  end
                )

                # @!attribute options
                #   Sign-in methods. Empty for a plain form.
                #
                #   @return [Array<OpenAI::Models::Beta::AgentSession::RequiredAction::ComputerUseApprovalRequest::Request::BrowserAuthentication::Option>]
                required(
                  :options,
                  -> do
                    OpenAI::Internal::Type::ArrayOf[
                      OpenAI::Beta::AgentSession::RequiredAction::ComputerUseApprovalRequest::Request::BrowserAuthentication::Option
                    ]
                  end
                )

                # @!attribute reason
                #   Why the agent needs the user to sign in.
                #
                #   @return [String, nil]
                required :reason, String, nil?: true

                # @!attribute type
                #   The type of the object. Always `browser_authentication`.
                #
                #   @return [Symbol, :browser_authentication]
                required :type, const: :browser_authentication

                # @!method initialize(credential_origin:, fields:, options:, reason:, type: :browser_authentication)
                #   A registered form awaiting the application's response.
                #
                #   @param credential_origin [String, nil]
                #     The registered form or frame origin where values will be entered.
                #
                #   @param fields [Array<OpenAI::Models::Beta::AgentSession::RequiredAction::ComputerUseApprovalRequest::Request::BrowserAuthentication::Field>]
                #     Controls to render. All submitted values are sensitive.
                #
                #   @param options [Array<OpenAI::Models::Beta::AgentSession::RequiredAction::ComputerUseApprovalRequest::Request::BrowserAuthentication::Option>]
                #     Sign-in methods. Empty for a plain form.
                #
                #   @param reason [String, nil]
                #     Why the agent needs the user to sign in.
                #
                #   @param type [Symbol, :browser_authentication]
                #     The type of the object. Always `browser_authentication`.
                class Field < OpenAI::Internal::Type::BaseModel
                  # @!attribute id
                  #   The field ID to submit as field_id in a fields entry.
                  #
                  #   @return [String]
                  required :id, String

                  # @!attribute label
                  #   The label to display beside the control.
                  #
                  #   @return [String]
                  required :label, String

                  # @!attribute required
                  #   Whether this control requires a nonempty value.
                  #
                  #   @return [Boolean]
                  required :required, OpenAI::Internal::Type::Boolean

                  # @!attribute type
                  #   The rendering type, such as email, password, or text.
                  #
                  #   @return [String]
                  required :type, String

                  # @!method initialize(id:, label:, required:, type:)
                  #   A control in a registered browser-login form.
                  #
                  #   @param id [String]
                  #     The field ID to submit as field_id in a fields entry.
                  #
                  #   @param label [String]
                  #     The label to display beside the control.
                  #
                  #   @param required [Boolean]
                  #     Whether this control requires a nonempty value.
                  #
                  #   @param type [String]
                  #     The rendering type, such as email, password, or text.
                end

                class Option < OpenAI::Internal::Type::BaseModel
                  # @!attribute id
                  #   The option ID to submit as selected_option.
                  #
                  #   @return [String]
                  required :id, String

                  # @!attribute field_ids
                  #   IDs from the registered fields that this method accepts.
                  #
                  #   @return [Array<String>]
                  required :field_ids, OpenAI::Internal::Type::ArrayOf[String]

                  # @!attribute label
                  #   The method label to display.
                  #
                  #   @return [String]
                  required :label, String

                  # @!method initialize(id:, field_ids:, label:)
                  #   A sign-in method and the fields that belong to it.
                  #
                  #   @param id [String]
                  #     The option ID to submit as selected_option.
                  #
                  #   @param field_ids [Array<String>]
                  #     IDs from the registered fields that this method accepts.
                  #
                  #   @param label [String]
                  #     The method label to display.
                end
              end

              class BrowserOriginAccess < OpenAI::Internal::Type::BaseModel
                # @!attribute origin
                #   The origin the browser needs permission to access.
                #
                #   @return [String]
                required :origin, String

                # @!attribute reason
                #   The browser's explanation for this request, or null when unavailable.
                #
                #   @return [String, nil]
                required :reason, String, nil?: true

                # @!attribute type
                #   The type of the object. Always `browser_origin_access`.
                #
                #   @return [Symbol, :browser_origin_access]
                required :type, const: :browser_origin_access

                # @!method initialize(origin:, reason:, type: :browser_origin_access)
                #   A browser origin awaiting the application's approval decision.
                #
                #   @param origin [String]
                #     The origin the browser needs permission to access.
                #
                #   @param reason [String, nil]
                #     The browser's explanation for this request, or null when unavailable.
                #
                #   @param type [Symbol, :browser_origin_access]
                #     The type of the object. Always `browser_origin_access`.
              end

              # @!method self.variants
              #   @return [Array(OpenAI::Models::Beta::AgentSession::RequiredAction::ComputerUseApprovalRequest::Request::BrowserAuthentication, OpenAI::Models::Beta::AgentSession::RequiredAction::ComputerUseApprovalRequest::Request::BrowserOriginAccess)]
            end
          end

          class FunctionCall < OpenAI::Internal::Type::BaseModel
            # @!attribute arguments
            #   The arguments supplied by the model.
            #
            #   @return [Object]
            required :arguments, OpenAI::Internal::Type::Unknown

            # @!attribute call_id
            #   The ID to include when submitting the function result.
            #
            #   @return [String]
            required :call_id, String

            # @!attribute name
            #   The function name.
            #
            #   @return [String]
            required :name, String

            # @!attribute turn_id
            #   The ID of the turn that requested the function call.
            #
            #   @return [String]
            required :turn_id, String

            # @!attribute type
            #   The type of the object. Always `function_call`.
            #
            #   @return [Symbol, :function_call]
            required :type, const: :function_call

            # @!method initialize(arguments:, call_id:, name:, turn_id:, type: :function_call)
            #   Run a function tool and submit its result.
            #
            #   @param arguments [Object]
            #     The arguments supplied by the model.
            #
            #   @param call_id [String]
            #     The ID to include when submitting the function result.
            #
            #   @param name [String]
            #     The function name.
            #
            #   @param turn_id [String]
            #     The ID of the turn that requested the function call.
            #
            #   @param type [Symbol, :function_call]
            #     The type of the object. Always `function_call`.
          end

          class EnvironmentConnection < OpenAI::Internal::Type::BaseModel
            # @!attribute environment_id
            #   The ID of the environment to reconnect.
            #
            #   @return [String]
            required :environment_id, String

            # @!attribute type
            #   The type of the object. Always `environment_connection`.
            #
            #   @return [Symbol, :environment_connection]
            required :type, const: :environment_connection

            # @!method initialize(environment_id:, type: :environment_connection)
            #   Reconnect a session environment.
            #
            #   @param environment_id [String]
            #     The ID of the environment to reconnect.
            #
            #   @param type [Symbol, :environment_connection]
            #     The type of the object. Always `environment_connection`.
          end

          # @!method self.variants
          #   @return [Array(OpenAI::Models::Beta::AgentSession::RequiredAction::McpApprovalRequest, OpenAI::Models::Beta::AgentSession::RequiredAction::ComputerUseApprovalRequest, OpenAI::Models::Beta::AgentSession::RequiredAction::FunctionCall, OpenAI::Models::Beta::AgentSession::RequiredAction::EnvironmentConnection)]
        end

        # @see OpenAI::Models::Beta::AgentSession#spend_control
        class SpendControl < OpenAI::Internal::Type::BaseModel
          # @!attribute consumed
          #   Best-effort recorded spend for the session, including its subagents, floored to
          #   whole USD cents. Null when unavailable.
          #
          #   @return [Integer, nil]
          required :consumed, Integer, nil?: true

          # @!attribute limit
          #   The configured positive limit in USD cents, or null when unlimited.
          #
          #   @return [Integer, nil]
          required :limit, Integer, nil?: true

          # @!method initialize(consumed:, limit:)
          #   Spending limit and best-effort consumption, in USD cents. The limit is null for
          #   an unlimited session. Consumption is null when unavailable.
          #
          #   @param consumed [Integer, nil]
          #     Best-effort recorded spend for the session, including its subagents, floored to
          #     whole USD cents. Null when unavailable.
          #
          #   @param limit [Integer, nil]
          #     The configured positive limit in USD cents, or null when unlimited.
        end

        # The current status of the session.
        #
        # @see OpenAI::Models::Beta::AgentSession#status
        module Status
          extend OpenAI::Internal::Type::Enum

          # The session has no turn in progress and is ready for input. A hosted environment may still be provisioning.
          IDLE = :idle

          # The session is processing a turn.
          IN_PROGRESS = :in_progress

          # The session is waiting for one or more required actions.
          REQUIRES_ACTION = :requires_action

          # The session failed.
          FAILED = :failed

          # The session is paused because its spending limit was reached.
          BUDGET_REACHED = :budget_reached

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # @see OpenAI::Models::Beta::AgentSession#outcome
        class Outcome < OpenAI::Internal::Type::BaseModel
          # @!attribute id
          #
          #   @return [String]
          required :id, String

          # @!attribute input
          #   The evaluation criteria, optionally accompanied by reference images.
          #
          #   @return [String, Array<OpenAI::Models::Beta::InputContent::InputText, OpenAI::Models::Beta::InputContent::InputImage>]
          required :input, union: -> { OpenAI::Beta::AgentSession::Outcome::Input }

          # @!attribute max_iterations
          #
          #   @return [Integer]
          required :max_iterations, Integer

          # @!attribute model
          #
          #   @return [String]
          required :model, String

          # @!attribute remaining_iterations
          #
          #   @return [Integer]
          required :remaining_iterations, Integer

          # @!method initialize(id:, input:, max_iterations:, model:, remaining_iterations:)
          #   The outcome configured by input events, if any.
          #
          #   @param id [String]
          #
          #   @param input [String, Array<OpenAI::Models::Beta::InputContent::InputText, OpenAI::Models::Beta::InputContent::InputImage>]
          #     The evaluation criteria, optionally accompanied by reference images.
          #
          #   @param max_iterations [Integer]
          #
          #   @param model [String]
          #
          #   @param remaining_iterations [Integer]

          # The evaluation criteria, optionally accompanied by reference images.
          #
          # @see OpenAI::Models::Beta::AgentSession::Outcome#input
          module Input
            extend OpenAI::Internal::Type::Union

            variant String

            variant -> { OpenAI::Models::Beta::AgentSession::Outcome::Input::InputContentArray }

            # @!method self.variants
            #   @return [Array(String, Array<OpenAI::Models::Beta::InputContent::InputText, OpenAI::Models::Beta::InputContent::InputImage>)]

            # @type [OpenAI::Internal::Type::Converter]
            InputContentArray = OpenAI::Internal::Type::ArrayOf[union: -> { OpenAI::Beta::InputContent }]
          end
        end

        # @see OpenAI::Models::Beta::AgentSession#prompt_cache_options
        class PromptCacheOptions < OpenAI::Internal::Type::BaseModel
          # @!attribute ttl
          #
          #   @return [Symbol, OpenAI::Models::Beta::AgentSession::PromptCacheOptions::Ttl]
          required :ttl, enum: -> { OpenAI::Beta::AgentSession::PromptCacheOptions::Ttl }

          # @!method initialize(ttl:)
          #   Default prompt cache lifetime for turns in this session, when configured.
          #
          #   @param ttl [Symbol, OpenAI::Models::Beta::AgentSession::PromptCacheOptions::Ttl]

          # @see OpenAI::Models::Beta::AgentSession::PromptCacheOptions#ttl
          module Ttl
            extend OpenAI::Internal::Type::Enum

            TTL_30M = :"30m"
            TTL_12H = :"12h"

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        # Review applied to eligible actions in this session. Omission means none.
        #
        # @see OpenAI::Models::Beta::AgentSession#review
        module Review
          extend OpenAI::Internal::Type::Enum

          NONE = :none
          AUTO_REVIEW = :auto_review

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end
    end
  end
end
