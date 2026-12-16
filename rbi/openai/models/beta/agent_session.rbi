# typed: strong

module OpenAI
  module Models

    module Beta

      class AgentSession < OpenAI::Internal::Type::BaseModel

        OrHash = T.type_alias do
          T.any(
            OpenAI::Beta::AgentSession,
            OpenAI::Internal::AnyHash
          )
        end

        # The ID of the session.
        sig { returns(String) }
        attr_accessor :id

        # The agent running in the session.
        sig { returns(OpenAI::Beta::AgentSession::Agent) }
        attr_reader :agent

        sig { params(agent: OpenAI::Beta::AgentSession::Agent::OrHash).void }
        attr_writer :agent

        # The Unix timestamp, in seconds, when the session was created.
        sig { returns(Integer) }
        attr_accessor :created_at

        # The execution environment for the session.
        sig { returns(OpenAI::Beta::Environment::Variants) }
        attr_accessor :environment

        # The error that caused the session to fail, if any.
        sig { returns(T.nilable(String)) }
        attr_accessor :error

        # The Unix timestamp, in seconds, when the session was last active.
        sig { returns(Integer) }
        attr_accessor :last_active_at

        # Custom string key-value pairs attached to the session.
        sig { returns(T::Hash[Symbol, String]) }
        attr_accessor :metadata

        # The object type. Always `agent.session`.
        sig { returns(Symbol) }
        attr_accessor :object

        # Actions that must be completed before the session can continue.
        sig { returns(T::Array[OpenAI::Beta::AgentSession::RequiredAction::Variants]) }
        attr_accessor :required_actions

        # Spending limit and best-effort consumption, in USD cents. The limit is null for
        # an unlimited session. Consumption is null when unavailable.
        sig { returns(OpenAI::Beta::AgentSession::SpendControl) }
        attr_reader :spend_control

        sig { params(spend_control: OpenAI::Beta::AgentSession::SpendControl::OrHash).void }
        attr_writer :spend_control

        # The current status of the session.
        sig { returns(OpenAI::Beta::AgentSession::Status::TaggedSymbol) }
        attr_accessor :status

        # Best-effort token usage for the session, including its subagents, or null if
        # unknown. Recorded usage may change.
        sig { returns(T.nilable(OpenAI::Beta::TokenUsage)) }
        attr_reader :usage

        sig { params(usage: T.nilable(OpenAI::Beta::TokenUsage::OrHash)).void }
        attr_writer :usage

        # The IDs of vaults made available to the session.
        sig { returns(T::Array[String]) }
        attr_accessor :vault_ids

        # Inactivity timeout, or null if the session does not expire.
        sig { returns(T.nilable(OpenAI::Beta::AgentSessionExpiration)) }
        attr_reader :expires_after

        sig { params(expires_after: T.nilable(OpenAI::Beta::AgentSessionExpiration::OrHash)).void }
        attr_writer :expires_after

        # The outcome configured by input events, if any.
        sig { returns(T.nilable(OpenAI::Beta::AgentSession::Outcome)) }
        attr_reader :outcome

        sig { params(outcome: T.nilable(OpenAI::Beta::AgentSession::Outcome::OrHash)).void }
        attr_writer :outcome

        # Default prompt cache lifetime for turns in this session, when configured.
        sig { returns(T.nilable(OpenAI::Beta::AgentSession::PromptCacheOptions)) }
        attr_reader :prompt_cache_options

        sig { params(prompt_cache_options: T.nilable(OpenAI::Beta::AgentSession::PromptCacheOptions::OrHash)).void }
        attr_writer :prompt_cache_options

        # Review applied to eligible actions in this session. Omission means none.
        sig { returns(T.nilable(OpenAI::Beta::AgentSession::Review::TaggedSymbol)) }
        attr_reader :review

        sig { params(review: OpenAI::Beta::AgentSession::Review::OrSymbol).void }
        attr_writer :review

        # A Managed Agents session.
        sig do
          params(

            id: String,

            agent: OpenAI::Beta::AgentSession::Agent::OrHash,

            created_at: Integer,

            environment: T.any(
              OpenAI::Beta::Environment::None::OrHash,
              OpenAI::Beta::Environment::OpenAIHosted::OrHash,
              OpenAI::Beta::Environment::SelfHosted::OrHash
            ),

            error: T.nilable(String),

            last_active_at: Integer,

            metadata: T::Hash[Symbol, String],

            required_actions: T::Array[
              T.any(
                OpenAI::Beta::AgentSession::RequiredAction::McpApprovalRequest::OrHash,
                OpenAI::Beta::AgentSession::RequiredAction::ComputerUseApprovalRequest::OrHash,
                OpenAI::Beta::AgentSession::RequiredAction::FunctionCall::OrHash,
                OpenAI::Beta::AgentSession::RequiredAction::EnvironmentConnection::OrHash
              )
            ],

            spend_control: OpenAI::Beta::AgentSession::SpendControl::OrHash,

            status: OpenAI::Beta::AgentSession::Status::OrSymbol,

            usage: T.nilable(OpenAI::Beta::TokenUsage::OrHash),

            vault_ids: T::Array[String],

            expires_after: T.nilable(OpenAI::Beta::AgentSessionExpiration::OrHash),

            outcome: T.nilable(OpenAI::Beta::AgentSession::Outcome::OrHash),

            prompt_cache_options: T.nilable(OpenAI::Beta::AgentSession::PromptCacheOptions::OrHash),

            review: OpenAI::Beta::AgentSession::Review::OrSymbol,

            object: Symbol
          )
            .returns(T.attached_class)
        end
        def self.new(

          # The ID of the session.
          id:,

          # The agent running in the session.
          agent:,

          # The Unix timestamp, in seconds, when the session was created.
          created_at:,

          # The execution environment for the session.
          environment:,

          # The error that caused the session to fail, if any.
          error:,

          # The Unix timestamp, in seconds, when the session was last active.
          last_active_at:,

          # Custom string key-value pairs attached to the session.
          metadata:,

          # Actions that must be completed before the session can continue.
          required_actions:,

          # Spending limit and best-effort consumption, in USD cents. The limit is null for
          # an unlimited session. Consumption is null when unavailable.
          spend_control:,

          # The current status of the session.
          status:,

          # Best-effort token usage for the session, including its subagents, or null if
          # unknown. Recorded usage may change.
          usage:,

          # The IDs of vaults made available to the session.
          vault_ids:,

          # Inactivity timeout, or null if the session does not expire.
          expires_after: nil,

          # The outcome configured by input events, if any.
          outcome: nil,

          # Default prompt cache lifetime for turns in this session, when configured.
          prompt_cache_options: nil,

          # Review applied to eligible actions in this session. Omission means none.
          review: nil,

          # The object type. Always `agent.session`.

          object: :"agent.session"
        )
        end

        sig do
          override.returns(
            {
              id: String,
              agent: OpenAI::Beta::AgentSession::Agent,
              created_at: Integer,
              environment: OpenAI::Beta::Environment::Variants,
              error: T.nilable(String),
              last_active_at: Integer,
              metadata: T::Hash[Symbol, String],
              object: Symbol,
              required_actions: T::Array[OpenAI::Beta::AgentSession::RequiredAction::Variants],
              spend_control: OpenAI::Beta::AgentSession::SpendControl,
              status: OpenAI::Beta::AgentSession::Status::TaggedSymbol,
              usage: T.nilable(OpenAI::Beta::TokenUsage),
              vault_ids: T::Array[String],
              expires_after: T.nilable(OpenAI::Beta::AgentSessionExpiration),
              outcome: T.nilable(OpenAI::Beta::AgentSession::Outcome),
              prompt_cache_options: T.nilable(OpenAI::Beta::AgentSession::PromptCacheOptions),
              review: OpenAI::Beta::AgentSession::Review::TaggedSymbol
            }
          )
        end
        def to_hash
        end

        class Agent < OpenAI::Internal::Type::BaseModel
          OrHash = T.type_alias do
            T.any(
              OpenAI::Beta::AgentSession::Agent,
              OpenAI::Internal::AnyHash
            )
          end

          # The ID of the agent.
          sig { returns(String) }
          attr_accessor :id

          # Custom instructions appended to the agent's default base instructions.
          sig { returns(T.nilable(String)) }
          attr_accessor :instructions

          # The model used by the agent.
          sig { returns(String) }
          attr_accessor :model

          # Configuration for creating and coordinating subagents.
          sig { returns(OpenAI::Beta::MultiAgentConfig) }
          attr_reader :multi_agent

          sig { params(multi_agent: OpenAI::Beta::MultiAgentConfig::OrHash).void }
          attr_writer :multi_agent

          # The reusable agent's name when the session was created, or null if no name was
          # saved. Later changes to the agent's name do not affect this value.
          sig { returns(T.nilable(String)) }
          attr_accessor :name

          # The agent's reasoning configuration.
          sig { returns(OpenAI::Beta::AgentReasoning) }
          attr_reader :reasoning

          sig { params(reasoning: OpenAI::Beta::AgentReasoning::OrHash).void }
          attr_writer :reasoning

          # The effective service-tier policy for model requests. Defaults to `auto`.
          sig { returns(OpenAI::Beta::AgentSession::Agent::ServiceTier::TaggedSymbol) }
          attr_accessor :service_tier

          # Configuration for text generated by the agent.
          sig { returns(OpenAI::Beta::AgentText) }
          attr_reader :text

          sig { params(text: OpenAI::Beta::AgentText::OrHash).void }
          attr_writer :text

          # Tools available to the agent.
          sig { returns(T::Array[OpenAI::Beta::AgentTool::Variants]) }
          attr_accessor :tools

          # The effective context compaction settings.
          sig { returns(T.nilable(OpenAI::Beta::AgentSession::Agent::Compaction)) }
          attr_reader :compaction

          sig { params(compaction: OpenAI::Beta::AgentSession::Agent::Compaction::OrHash).void }
          attr_writer :compaction

          # The effective experimental settings for the agent.
          sig { returns(T.nilable(OpenAI::Beta::AgentSession::Agent::Experimental)) }
          attr_reader :experimental

          sig { params(experimental: OpenAI::Beta::AgentSession::Agent::Experimental::OrHash).void }
          attr_writer :experimental

          # The agent running in the session.
          sig do
            params(

              id: String,

              instructions: T.nilable(String),

              model: String,

              multi_agent: OpenAI::Beta::MultiAgentConfig::OrHash,

              name: T.nilable(String),

              reasoning: OpenAI::Beta::AgentReasoning::OrHash,

              service_tier: OpenAI::Beta::AgentSession::Agent::ServiceTier::OrSymbol,

              text: OpenAI::Beta::AgentText::OrHash,

              tools: T::Array[
                T.any(
                  OpenAI::Beta::AgentTool::Function::OrHash,
                  OpenAI::Beta::AgentTool::ProgrammaticToolCalling::OrHash,
                  OpenAI::Beta::AgentTool::Mcp::OrHash,
                  OpenAI::Beta::AgentTool::WebSearch::OrHash,
                  OpenAI::Beta::AgentTool::ComputerUse::OrHash,
                  OpenAI::Beta::AgentTool::Automations::OrHash,
                  OpenAI::Beta::AgentTool::Memory::OrHash,
                  OpenAI::Beta::AgentTool::History::OrHash
                )
              ],

              compaction: OpenAI::Beta::AgentSession::Agent::Compaction::OrHash,

              experimental: OpenAI::Beta::AgentSession::Agent::Experimental::OrHash
            )
              .returns(T.attached_class)
          end
          def self.new(

            # The ID of the agent.
            id:,

            # Custom instructions appended to the agent's default base instructions.
            instructions:,

            # The model used by the agent.
            model:,

            # Configuration for creating and coordinating subagents.
            multi_agent:,

            # The reusable agent's name when the session was created, or null if no name was
            # saved. Later changes to the agent's name do not affect this value.
            name:,

            # The agent's reasoning configuration.
            reasoning:,

            # The effective service-tier policy for model requests. Defaults to `auto`.
            service_tier:,

            # Configuration for text generated by the agent.
            text:,

            # Tools available to the agent.
            tools:,

            # The effective context compaction settings.
            compaction: nil,

            # The effective experimental settings for the agent.

            experimental: nil
          )
          end

          sig do
            override.returns(
              {
                id: String,
                instructions: T.nilable(String),
                model: String,
                multi_agent: OpenAI::Beta::MultiAgentConfig,
                name: T.nilable(String),
                reasoning: OpenAI::Beta::AgentReasoning,
                service_tier: OpenAI::Beta::AgentSession::Agent::ServiceTier::TaggedSymbol,
                text: OpenAI::Beta::AgentText,
                tools: T::Array[OpenAI::Beta::AgentTool::Variants],
                compaction: OpenAI::Beta::AgentSession::Agent::Compaction,
                experimental: OpenAI::Beta::AgentSession::Agent::Experimental
              }
            )
          end
          def to_hash
          end

          # The effective service-tier policy for model requests. Defaults to `auto`.
          module ServiceTier
            extend OpenAI::Internal::Type::Enum

            TaggedSymbol = T.type_alias { T.all(Symbol, OpenAI::Beta::AgentSession::Agent::ServiceTier) }
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            AUTO = T.let(:auto, OpenAI::Beta::AgentSession::Agent::ServiceTier::TaggedSymbol)
            DEFAULT = T.let(:default, OpenAI::Beta::AgentSession::Agent::ServiceTier::TaggedSymbol)
            FLEX = T.let(:flex, OpenAI::Beta::AgentSession::Agent::ServiceTier::TaggedSymbol)
            PRIORITY = T.let(:priority, OpenAI::Beta::AgentSession::Agent::ServiceTier::TaggedSymbol)
            FAST = T.let(:fast, OpenAI::Beta::AgentSession::Agent::ServiceTier::TaggedSymbol)
            ULTRAFAST = T.let(:ultrafast, OpenAI::Beta::AgentSession::Agent::ServiceTier::TaggedSymbol)

            sig { override.returns(T::Array[OpenAI::Beta::AgentSession::Agent::ServiceTier::TaggedSymbol]) }
            def self.values
            end
          end

          class Compaction < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Beta::AgentSession::Agent::Compaction,
                OpenAI::Internal::AnyHash
              )
            end

            # Always false. Context compaction is blocking.
            sig { returns(T::Boolean) }
            attr_accessor :async

            # The effective context compaction settings.
            sig do
              params(

                async: T::Boolean
              )
                .returns(T.attached_class)
            end
            def self.new(

              # Always false. Context compaction is blocking.

              async:
            )
            end

            sig do
              override.returns(
                {async: T::Boolean}
              )
            end
            def to_hash
            end

          end

          class Experimental < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Beta::AgentSession::Agent::Experimental,
                OpenAI::Internal::AnyHash
              )
            end

            # Whether the model receives periodic current-time reminders.
            sig { returns(T::Boolean) }
            attr_accessor :time_awareness

            # The effective experimental settings for the agent.
            sig do
              params(

                time_awareness: T::Boolean
              )
                .returns(T.attached_class)
            end
            def self.new(

              # Whether the model receives periodic current-time reminders.

              time_awareness:
            )
            end

            sig do
              override.returns(
                {time_awareness: T::Boolean}
              )
            end
            def to_hash
            end

          end
        end

        # An action that must be completed before a session can continue.
        module RequiredAction
          extend OpenAI::Internal::Type::Union

          Variants = T.type_alias {
            T.any(
              OpenAI::Beta::AgentSession::RequiredAction::McpApprovalRequest,
              OpenAI::Beta::AgentSession::RequiredAction::ComputerUseApprovalRequest,
              OpenAI::Beta::AgentSession::RequiredAction::FunctionCall,
              OpenAI::Beta::AgentSession::RequiredAction::EnvironmentConnection
            )
          }

          class McpApprovalRequest < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Beta::AgentSession::RequiredAction::McpApprovalRequest,
                OpenAI::Internal::AnyHash
              )
            end

            # Information for presenting an MCP approval.
            sig { returns(OpenAI::Beta::AgentSession::RequiredAction::McpApprovalRequest::Request) }
            attr_reader :request

            sig {
              params(request: OpenAI::Beta::AgentSession::RequiredAction::McpApprovalRequest::Request::OrHash).void
            }
            attr_writer :request

            # The opaque approval ID to echo when responding.
            sig { returns(String) }
            attr_accessor :request_id

            # The turn that requested approval.
            sig { returns(String) }
            attr_accessor :turn_id

            # The type of the object. Always `mcp_approval_request`.
            sig { returns(Symbol) }
            attr_accessor :type

            # Respond to an MCP tool-call approval request.
            sig do
              params(

                request: OpenAI::Beta::AgentSession::RequiredAction::McpApprovalRequest::Request::OrHash,

                request_id: String,

                turn_id: String,

                type: Symbol
              )
                .returns(T.attached_class)
            end
            def self.new(

              # Information for presenting an MCP approval.
              request:,

              # The opaque approval ID to echo when responding.
              request_id:,

              # The turn that requested approval.
              turn_id:,

              # The type of the object. Always `mcp_approval_request`.

              type: :mcp_approval_request
            )
            end

            sig do
              override.returns(
                {
                  request: OpenAI::Beta::AgentSession::RequiredAction::McpApprovalRequest::Request,
                  request_id: String,
                  turn_id: String,
                  type: Symbol
                }
              )
            end
            def to_hash
            end

            class Request < OpenAI::Internal::Type::BaseModel
              OrHash = T.type_alias do
                T.any(
                  OpenAI::Beta::AgentSession::RequiredAction::McpApprovalRequest::Request,
                  OpenAI::Internal::AnyHash
                )
              end

              # The tool arguments as JSON, or null when CCA does not provide them.
              sig { returns(T.anything) }
              attr_accessor :arguments

              sig { returns(String) }
              attr_accessor :message

              # The tool name, or null when CCA does not provide it.
              sig { returns(T.nilable(String)) }
              attr_accessor :name

              sig { returns(String) }
              attr_accessor :server_label

              # The type of the object. Always `mcp_tool_call`.
              sig { returns(Symbol) }
              attr_accessor :type

              # Information for presenting an MCP approval.
              sig do
                params(

                  arguments: T.anything,

                  message: String,

                  name: T.nilable(String),

                  server_label: String,

                  type: Symbol
                )
                  .returns(T.attached_class)
              end
              def self.new(

                # The tool arguments as JSON, or null when CCA does not provide them.
                arguments:,

                message:,

                # The tool name, or null when CCA does not provide it.
                name:,

                server_label:,

                # The type of the object. Always `mcp_tool_call`.

                type: :mcp_tool_call
              )
              end

              sig do
                override.returns(
                  {arguments: T.anything, message: String, name: T.nilable(String), server_label: String, type: Symbol}
                )
              end
              def to_hash
              end

            end
          end

          class ComputerUseApprovalRequest < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Beta::AgentSession::RequiredAction::ComputerUseApprovalRequest,
                OpenAI::Internal::AnyHash
              )
            end

            # The information needed to render the request.
            sig { returns(OpenAI::Beta::AgentSession::RequiredAction::ComputerUseApprovalRequest::Request::Variants) }
            attr_accessor :request

            # The registered request ID to echo when responding.
            sig { returns(String) }
            attr_accessor :request_id

            # The turn that requested approval.
            sig { returns(String) }
            attr_accessor :turn_id

            # The type of the object. Always `computer_use_approval_request`.
            sig { returns(Symbol) }
            attr_accessor :type

            # Respond to a computer-use request.
            sig do
              params(

                request: T.any(
                  OpenAI::Beta::AgentSession::RequiredAction::ComputerUseApprovalRequest::Request::BrowserAuthentication::OrHash,
                  OpenAI::Beta::AgentSession::RequiredAction::ComputerUseApprovalRequest::Request::BrowserOriginAccess::OrHash
                ),

                request_id: String,

                turn_id: String,

                type: Symbol
              )
                .returns(T.attached_class)
            end
            def self.new(

              # The information needed to render the request.
              request:,

              # The registered request ID to echo when responding.
              request_id:,

              # The turn that requested approval.
              turn_id:,

              # The type of the object. Always `computer_use_approval_request`.

              type: :computer_use_approval_request
            )
            end

            sig do
              override.returns(
                {
                  request: OpenAI::Beta::AgentSession::RequiredAction::ComputerUseApprovalRequest::Request::Variants,
                  request_id: String,
                  turn_id: String,
                  type: Symbol
                }
              )
            end
            def to_hash
            end

            # The information needed to render the request.
            module Request
              extend OpenAI::Internal::Type::Union

              Variants = T.type_alias {
                T.any(
                  OpenAI::Beta::AgentSession::RequiredAction::ComputerUseApprovalRequest::Request::BrowserAuthentication,
                  OpenAI::Beta::AgentSession::RequiredAction::ComputerUseApprovalRequest::Request::BrowserOriginAccess
                )
              }

              class BrowserAuthentication < OpenAI::Internal::Type::BaseModel
                OrHash = T.type_alias do
                  T.any(
                    OpenAI::Beta::AgentSession::RequiredAction::ComputerUseApprovalRequest::Request::BrowserAuthentication,
                    OpenAI::Internal::AnyHash
                  )
                end

                # The registered form or frame origin where values will be entered.
                sig { returns(T.nilable(String)) }
                attr_accessor :credential_origin

                # Controls to render. All submitted values are sensitive.
                sig {
                  returns(
                    T::Array[
                      OpenAI::Beta::AgentSession::RequiredAction::ComputerUseApprovalRequest::Request::BrowserAuthentication::Field
                    ]
                  )
                }
                attr_accessor :fields

                # Sign-in methods. Empty for a plain form.
                sig {
                  returns(
                    T::Array[
                      OpenAI::Beta::AgentSession::RequiredAction::ComputerUseApprovalRequest::Request::BrowserAuthentication::Option
                    ]
                  )
                }
                attr_accessor :options

                # Why the agent needs the user to sign in.
                sig { returns(T.nilable(String)) }
                attr_accessor :reason

                # The type of the object. Always `browser_authentication`.
                sig { returns(Symbol) }
                attr_accessor :type

                # A registered form awaiting the application's response.
                sig do
                  params(

                    credential_origin: T.nilable(String),

                    fields: T::Array[
                      OpenAI::Beta::AgentSession::RequiredAction::ComputerUseApprovalRequest::Request::BrowserAuthentication::Field::OrHash
                    ],

                    options: T::Array[
                      OpenAI::Beta::AgentSession::RequiredAction::ComputerUseApprovalRequest::Request::BrowserAuthentication::Option::OrHash
                    ],

                    reason: T.nilable(String),

                    type: Symbol
                  )
                    .returns(T.attached_class)
                end
                def self.new(

                  # The registered form or frame origin where values will be entered.
                  credential_origin:,

                  # Controls to render. All submitted values are sensitive.
                  fields:,

                  # Sign-in methods. Empty for a plain form.
                  options:,

                  # Why the agent needs the user to sign in.
                  reason:,

                  # The type of the object. Always `browser_authentication`.

                  type: :browser_authentication
                )
                end

                sig do
                  override.returns(
                    {
                      credential_origin: T.nilable(String),
                      fields: T::Array[
                        OpenAI::Beta::AgentSession::RequiredAction::ComputerUseApprovalRequest::Request::BrowserAuthentication::Field
                      ],
                      options: T::Array[
                        OpenAI::Beta::AgentSession::RequiredAction::ComputerUseApprovalRequest::Request::BrowserAuthentication::Option
                      ],
                      reason: T.nilable(String),
                      type: Symbol
                    }
                  )
                end
                def to_hash
                end

                class Field < OpenAI::Internal::Type::BaseModel
                  OrHash = T.type_alias do
                    T.any(
                      OpenAI::Beta::AgentSession::RequiredAction::ComputerUseApprovalRequest::Request::BrowserAuthentication::Field,
                      OpenAI::Internal::AnyHash
                    )
                  end

                  # The field ID to submit as field_id in a fields entry.
                  sig { returns(String) }
                  attr_accessor :id

                  # The label to display beside the control.
                  sig { returns(String) }
                  attr_accessor :label

                  # Whether this control requires a nonempty value.
                  sig { returns(T::Boolean) }
                  attr_accessor :required

                  # The rendering type, such as email, password, or text.
                  sig { returns(String) }
                  attr_accessor :type

                  # A control in a registered browser-login form.
                  sig do
                    params(

                      id: String,

                      label: String,

                      required: T::Boolean,

                      type: String
                    )
                      .returns(T.attached_class)
                  end
                  def self.new(

                    # The field ID to submit as field_id in a fields entry.
                    id:,

                    # The label to display beside the control.
                    label:,

                    # Whether this control requires a nonempty value.
                    required:,

                    # The rendering type, such as email, password, or text.

                    type:
                  )
                  end

                  sig do
                    override.returns(
                      {id: String, label: String, required: T::Boolean, type: String}
                    )
                  end
                  def to_hash
                  end

                end

                class Option < OpenAI::Internal::Type::BaseModel
                  OrHash = T.type_alias do
                    T.any(
                      OpenAI::Beta::AgentSession::RequiredAction::ComputerUseApprovalRequest::Request::BrowserAuthentication::Option,
                      OpenAI::Internal::AnyHash
                    )
                  end

                  # The option ID to submit as selected_option.
                  sig { returns(String) }
                  attr_accessor :id

                  # IDs from the registered fields that this method accepts.
                  sig { returns(T::Array[String]) }
                  attr_accessor :field_ids

                  # The method label to display.
                  sig { returns(String) }
                  attr_accessor :label

                  # A sign-in method and the fields that belong to it.
                  sig do
                    params(

                      id: String,

                      field_ids: T::Array[String],

                      label: String
                    )
                      .returns(T.attached_class)
                  end
                  def self.new(

                    # The option ID to submit as selected_option.
                    id:,

                    # IDs from the registered fields that this method accepts.
                    field_ids:,

                    # The method label to display.

                    label:
                  )
                  end

                  sig do
                    override.returns(
                      {id: String, field_ids: T::Array[String], label: String}
                    )
                  end
                  def to_hash
                  end

                end
              end

              class BrowserOriginAccess < OpenAI::Internal::Type::BaseModel
                OrHash = T.type_alias do
                  T.any(
                    OpenAI::Beta::AgentSession::RequiredAction::ComputerUseApprovalRequest::Request::BrowserOriginAccess,
                    OpenAI::Internal::AnyHash
                  )
                end

                # The origin the browser needs permission to access.
                sig { returns(String) }
                attr_accessor :origin

                # The browser's explanation for this request, or null when unavailable.
                sig { returns(T.nilable(String)) }
                attr_accessor :reason

                # The type of the object. Always `browser_origin_access`.
                sig { returns(Symbol) }
                attr_accessor :type

                # A browser origin awaiting the application's approval decision.
                sig do
                  params(

                    origin: String,

                    reason: T.nilable(String),

                    type: Symbol
                  )
                    .returns(T.attached_class)
                end
                def self.new(

                  # The origin the browser needs permission to access.
                  origin:,

                  # The browser's explanation for this request, or null when unavailable.
                  reason:,

                  # The type of the object. Always `browser_origin_access`.

                  type: :browser_origin_access
                )
                end

                sig do
                  override.returns(
                    {origin: String, reason: T.nilable(String), type: Symbol}
                  )
                end
                def to_hash
                end

              end

              sig {
                override.returns(
                  T::Array[OpenAI::Beta::AgentSession::RequiredAction::ComputerUseApprovalRequest::Request::Variants]
                )
              }
              def self.variants
              end

            end
          end

          class FunctionCall < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Beta::AgentSession::RequiredAction::FunctionCall,
                OpenAI::Internal::AnyHash
              )
            end

            # The arguments supplied by the model.
            sig { returns(T.anything) }
            attr_accessor :arguments

            # The ID to include when submitting the function result.
            sig { returns(String) }
            attr_accessor :call_id

            # The function name.
            sig { returns(String) }
            attr_accessor :name

            # The ID of the turn that requested the function call.
            sig { returns(String) }
            attr_accessor :turn_id

            # The type of the object. Always `function_call`.
            sig { returns(Symbol) }
            attr_accessor :type

            # Run a function tool and submit its result.
            sig do
              params(

                arguments: T.anything,

                call_id: String,

                name: String,

                turn_id: String,

                type: Symbol
              )
                .returns(T.attached_class)
            end
            def self.new(

              # The arguments supplied by the model.
              arguments:,

              # The ID to include when submitting the function result.
              call_id:,

              # The function name.
              name:,

              # The ID of the turn that requested the function call.
              turn_id:,

              # The type of the object. Always `function_call`.

              type: :function_call
            )
            end

            sig do
              override.returns(
                {arguments: T.anything, call_id: String, name: String, turn_id: String, type: Symbol}
              )
            end
            def to_hash
            end

          end

          class EnvironmentConnection < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Beta::AgentSession::RequiredAction::EnvironmentConnection,
                OpenAI::Internal::AnyHash
              )
            end

            # The ID of the environment to reconnect.
            sig { returns(String) }
            attr_accessor :environment_id

            # The type of the object. Always `environment_connection`.
            sig { returns(Symbol) }
            attr_accessor :type

            # Reconnect a session environment.
            sig do
              params(

                environment_id: String,

                type: Symbol
              )
                .returns(T.attached_class)
            end
            def self.new(

              # The ID of the environment to reconnect.
              environment_id:,

              # The type of the object. Always `environment_connection`.

              type: :environment_connection
            )
            end

            sig do
              override.returns(
                {environment_id: String, type: Symbol}
              )
            end
            def to_hash
            end

          end

          sig { override.returns(T::Array[OpenAI::Beta::AgentSession::RequiredAction::Variants]) }
          def self.variants
          end

        end

        class SpendControl < OpenAI::Internal::Type::BaseModel
          OrHash = T.type_alias do
            T.any(
              OpenAI::Beta::AgentSession::SpendControl,
              OpenAI::Internal::AnyHash
            )
          end

          # Best-effort recorded spend for the session, including its subagents, floored to
          # whole USD cents. Null when unavailable.
          sig { returns(T.nilable(Integer)) }
          attr_accessor :consumed

          # The configured positive limit in USD cents, or null when unlimited.
          sig { returns(T.nilable(Integer)) }
          attr_accessor :limit

          # Spending limit and best-effort consumption, in USD cents. The limit is null for
          # an unlimited session. Consumption is null when unavailable.
          sig do
            params(

              consumed: T.nilable(Integer),

              limit: T.nilable(Integer)
            )
              .returns(T.attached_class)
          end
          def self.new(

            # Best-effort recorded spend for the session, including its subagents, floored to
            # whole USD cents. Null when unavailable.
            consumed:,

            # The configured positive limit in USD cents, or null when unlimited.

            limit:
          )
          end

          sig do
            override.returns(
              {consumed: T.nilable(Integer), limit: T.nilable(Integer)}
            )
          end
          def to_hash
          end

        end

        # The current status of the session.
        module Status
          extend OpenAI::Internal::Type::Enum

          TaggedSymbol = T.type_alias { T.all(Symbol, OpenAI::Beta::AgentSession::Status) }
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          # The session has no turn in progress and is ready for input. A hosted environment may still be provisioning.
          IDLE = T.let(:idle, OpenAI::Beta::AgentSession::Status::TaggedSymbol)

          # The session is processing a turn.
          IN_PROGRESS = T.let(:in_progress, OpenAI::Beta::AgentSession::Status::TaggedSymbol)

          # The session is waiting for one or more required actions.
          REQUIRES_ACTION = T.let(:requires_action, OpenAI::Beta::AgentSession::Status::TaggedSymbol)

          # The session failed.
          FAILED = T.let(:failed, OpenAI::Beta::AgentSession::Status::TaggedSymbol)

          # The session is paused because its spending limit was reached.
          BUDGET_REACHED = T.let(:budget_reached, OpenAI::Beta::AgentSession::Status::TaggedSymbol)

          sig { override.returns(T::Array[OpenAI::Beta::AgentSession::Status::TaggedSymbol]) }
          def self.values
          end
        end

        class Outcome < OpenAI::Internal::Type::BaseModel
          OrHash = T.type_alias do
            T.any(
              OpenAI::Beta::AgentSession::Outcome,
              OpenAI::Internal::AnyHash
            )
          end

          sig { returns(String) }
          attr_accessor :id

          # The evaluation criteria, optionally accompanied by reference images.
          sig { returns(OpenAI::Beta::AgentSession::Outcome::Input::Variants) }
          attr_accessor :input

          sig { returns(Integer) }
          attr_accessor :max_iterations

          sig { returns(String) }
          attr_accessor :model

          sig { returns(Integer) }
          attr_accessor :remaining_iterations

          # The outcome configured by input events, if any.
          sig do
            params(

              id: String,

              input: OpenAI::Beta::AgentSession::Outcome::Input::Variants,

              max_iterations: Integer,

              model: String,

              remaining_iterations: Integer
            )
              .returns(T.attached_class)
          end
          def self.new(

            id:,

            # The evaluation criteria, optionally accompanied by reference images.
            input:,

            max_iterations:,

            model:,

            remaining_iterations:
          )
          end

          sig do
            override.returns(
              {
                id: String,
                input: OpenAI::Beta::AgentSession::Outcome::Input::Variants,
                max_iterations: Integer,
                model: String,
                remaining_iterations: Integer
              }
            )
          end
          def to_hash
          end

          # The evaluation criteria, optionally accompanied by reference images.
          module Input
            extend OpenAI::Internal::Type::Union

            Variants = T.type_alias { T.any(String, T::Array[OpenAI::Beta::InputContent::Variants]) }

            sig { override.returns(T::Array[OpenAI::Beta::AgentSession::Outcome::Input::Variants]) }
            def self.variants
            end

            InputContentArray = T.let(
              OpenAI::Internal::Type::ArrayOf[union: OpenAI::Beta::InputContent],
              OpenAI::Internal::Type::Converter
            )

          end
        end

        class PromptCacheOptions < OpenAI::Internal::Type::BaseModel
          OrHash = T.type_alias do
            T.any(
              OpenAI::Beta::AgentSession::PromptCacheOptions,
              OpenAI::Internal::AnyHash
            )
          end

          sig { returns(OpenAI::Beta::AgentSession::PromptCacheOptions::Ttl::TaggedSymbol) }
          attr_accessor :ttl

          # Default prompt cache lifetime for turns in this session, when configured.
          sig do
            params(

              ttl: OpenAI::Beta::AgentSession::PromptCacheOptions::Ttl::OrSymbol
            )
              .returns(T.attached_class)
          end
          def self.new(

            ttl:
          )
          end

          sig do
            override.returns(
              {ttl: OpenAI::Beta::AgentSession::PromptCacheOptions::Ttl::TaggedSymbol}
            )
          end
          def to_hash
          end

          module Ttl
            extend OpenAI::Internal::Type::Enum

            TaggedSymbol = T.type_alias { T.all(Symbol, OpenAI::Beta::AgentSession::PromptCacheOptions::Ttl) }
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            TTL_30M = T.let(:"30m", OpenAI::Beta::AgentSession::PromptCacheOptions::Ttl::TaggedSymbol)
            TTL_12H = T.let(:"12h", OpenAI::Beta::AgentSession::PromptCacheOptions::Ttl::TaggedSymbol)

            sig { override.returns(T::Array[OpenAI::Beta::AgentSession::PromptCacheOptions::Ttl::TaggedSymbol]) }
            def self.values
            end
          end
        end

        # Review applied to eligible actions in this session. Omission means none.
        module Review
          extend OpenAI::Internal::Type::Enum

          TaggedSymbol = T.type_alias { T.all(Symbol, OpenAI::Beta::AgentSession::Review) }
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          NONE = T.let(:none, OpenAI::Beta::AgentSession::Review::TaggedSymbol)
          AUTO_REVIEW = T.let(:auto_review, OpenAI::Beta::AgentSession::Review::TaggedSymbol)

          sig { override.returns(T::Array[OpenAI::Beta::AgentSession::Review::TaggedSymbol]) }
          def self.values
          end
        end

      end

    end

  end
end
