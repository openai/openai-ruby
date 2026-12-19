# typed: strong

module OpenAI
  module Models

    module Beta

      module Agents

        class SessionCreateParams < OpenAI::Internal::Type::BaseModel

          extend OpenAI::Internal::Type::RequestParameters::Converter
          include OpenAI::Internal::Type::RequestParameters

          OrHash = T.type_alias do
            T.any(
              OpenAI::Beta::Agents::SessionCreateParams,
              OpenAI::Internal::AnyHash
            )
          end

          # Cyber access program for all turns in this session. Omit to use the model
          # default.
          sig { returns(T.nilable(OpenAI::Beta::Agents::SessionCreateParams::AccessPrograms)) }
          attr_reader :access_programs

          sig { params(access_programs: OpenAI::Beta::Agents::SessionCreateParams::AccessPrograms::OrHash).void }
          attr_writer :access_programs

          # Pass an inline agent with a model, overrides alongside `agent_id`, or an edited
          # agent returned by GET. Changes apply only to this session.
          sig { returns(T.nilable(OpenAI::Beta::Agents::SessionCreateParams::Agent)) }
          attr_reader :agent

          sig { params(agent: OpenAI::Beta::Agents::SessionCreateParams::Agent::OrHash).void }
          attr_writer :agent

          # The ID of an agent saved in your project or published by OpenAI. Omit `agent` to
          # use its settings unchanged.
          sig { returns(T.nilable(String)) }
          attr_reader :agent_id

          sig { params(agent_id: String).void }
          attr_writer :agent_id

          # An execution environment or template for this session. Omit to use the agent's
          # default environment. When overriding that default inline with the same type,
          # omitted or null fields keep their saved values. Each supplied value replaces the
          # whole field. Supply at most one of `environment` and
          # `agent.default_environment`.
          sig {
            returns(
              T.nilable(
                T.any(
                  OpenAI::Beta::EnvironmentParam::None,
                  OpenAI::Beta::EnvironmentParam::OpenAIHosted,
                  OpenAI::Beta::EnvironmentParam::SelfHosted
                )
              )
            )
          }
          attr_reader :environment

          sig {
            params(
              environment: T.any(
                OpenAI::Beta::EnvironmentParam::None::OrHash,
                OpenAI::Beta::EnvironmentParam::OpenAIHosted::OrHash,
                OpenAI::Beta::EnvironmentParam::SelfHosted::OrHash
              )
            )
              .void
          }
          attr_writer :environment

          # Initial events may contain a set_outcome command, a message, or both in that
          # order. Supply a message in either input or events, never both.
          sig {
            returns(
              T.nilable(
                T::Array[
                  T.any(
                    OpenAI::Beta::AgentSessionInputParam::AgentSessionInputSetOutcome,
                    OpenAI::Beta::AgentSessionInputParam::AgentSessionInputClearOutcome,
                    OpenAI::Beta::AgentSessionInputParam::AgentSessionInputMcpApprovalRequestResult,
                    OpenAI::Beta::AgentSessionInputParam::AgentSessionInputComputerUseApprovalRequestResult,
                    OpenAI::Beta::AgentSessionInputParam::AgentSessionInputMessage,
                    OpenAI::Beta::AgentSessionInputParam::AgentSessionInputCancel,
                    OpenAI::Beta::AgentSessionInputParam::AgentSessionInputToolResult
                  )
                ]
              )
            )
          }
          attr_accessor :events

          # Inactivity timeout. Send null to disable expiration. If session expiration is
          # unavailable, omit this field. Even null is rejected.
          sig { returns(T.nilable(OpenAI::Beta::AgentSessionExpirationParam)) }
          attr_reader :expires_after

          sig { params(expires_after: T.nilable(OpenAI::Beta::AgentSessionExpirationParam::OrHash)).void }
          attr_writer :expires_after

          # Initial input to submit when the session is created. A string is shorthand for a
          # single user message. Required when `environment.type` is `none`, or when
          # `stream` is `true` for an environment that is not `self_hosted`; optional for
          # self-hosted and non-streaming execution environments.
          sig { returns(T.nilable(OpenAI::Beta::Agents::SessionCreateParams::Input::Variants)) }
          attr_accessor :input

          # Up to 16 string key-value pairs, with keys up to 64 and values up to 512
          # characters. Omission or null defaults to an empty map.
          sig { returns(T.nilable(T::Hash[Symbol, String])) }
          attr_accessor :metadata

          # Default prompt cache lifetime for turns in this session. Omit to use the model
          # default.
          sig { returns(T.nilable(OpenAI::Beta::Agents::SessionCreateParams::PromptCacheOptions)) }
          attr_reader :prompt_cache_options

          sig {
            params(
              prompt_cache_options: T.nilable(OpenAI::Beta::Agents::SessionCreateParams::PromptCacheOptions::OrHash)
            )
              .void
          }
          attr_writer :prompt_cache_options

          # Action review mode. Omit to use none.
          sig { returns(T.nilable(OpenAI::Beta::Agents::SessionCreateParams::Review::OrSymbol)) }
          attr_reader :review

          sig { params(review: OpenAI::Beta::Agents::SessionCreateParams::Review::OrSymbol).void }
          attr_writer :review

          # Optional spending limit in USD cents. Omission or null creates an unlimited
          # session.
          sig { returns(T.nilable(OpenAI::Beta::Agents::SessionCreateParams::SpendControl)) }
          attr_reader :spend_control

          sig {
            params(spend_control: T.nilable(OpenAI::Beta::Agents::SessionCreateParams::SpendControl::OrHash)).void
          }
          attr_writer :spend_control

          # Options for the event stream. Only allowed when `stream` is `true`.
          sig { returns(T.nilable(OpenAI::Beta::Agents::SessionCreateParams::StreamOptions)) }
          attr_reader :stream_options

          sig { params(stream_options: OpenAI::Beta::Agents::SessionCreateParams::StreamOptions::OrHash).void }
          attr_writer :stream_options

          # The IDs of vaults made available to the session.
          sig { returns(T.nilable(T::Array[String])) }
          attr_accessor :vault_ids

          sig do
            params(

              access_programs: OpenAI::Beta::Agents::SessionCreateParams::AccessPrograms::OrHash,

              agent: OpenAI::Beta::Agents::SessionCreateParams::Agent::OrHash,

              agent_id: String,

              environment: T.any(
                OpenAI::Beta::EnvironmentParam::None::OrHash,
                OpenAI::Beta::EnvironmentParam::OpenAIHosted::OrHash,
                OpenAI::Beta::EnvironmentParam::SelfHosted::OrHash
              ),

              events: T.nilable(
                T::Array[
                  T.any(
                    OpenAI::Beta::AgentSessionInputParam::AgentSessionInputSetOutcome::OrHash,
                    OpenAI::Beta::AgentSessionInputParam::AgentSessionInputClearOutcome::OrHash,
                    OpenAI::Beta::AgentSessionInputParam::AgentSessionInputMcpApprovalRequestResult::OrHash,
                    OpenAI::Beta::AgentSessionInputParam::AgentSessionInputComputerUseApprovalRequestResult::OrHash,
                    OpenAI::Beta::AgentSessionInputParam::AgentSessionInputMessage::OrHash,
                    OpenAI::Beta::AgentSessionInputParam::AgentSessionInputCancel::OrHash,
                    OpenAI::Beta::AgentSessionInputParam::AgentSessionInputToolResult::OrHash
                  )
                ]
              ),

              expires_after: T.nilable(OpenAI::Beta::AgentSessionExpirationParam::OrHash),

              input: T.nilable(OpenAI::Beta::Agents::SessionCreateParams::Input::Variants),

              metadata: T.nilable(T::Hash[Symbol, String]),

              prompt_cache_options: T.nilable(OpenAI::Beta::Agents::SessionCreateParams::PromptCacheOptions::OrHash),

              review: OpenAI::Beta::Agents::SessionCreateParams::Review::OrSymbol,

              spend_control: T.nilable(OpenAI::Beta::Agents::SessionCreateParams::SpendControl::OrHash),

              stream_options: OpenAI::Beta::Agents::SessionCreateParams::StreamOptions::OrHash,

              vault_ids: T.nilable(T::Array[String]),

              request_options: OpenAI::RequestOptions::OrHash
            )
              .returns(T.attached_class)
          end
          def self.new(

            # Cyber access program for all turns in this session. Omit to use the model
            # default.
            access_programs: nil,

            # Pass an inline agent with a model, overrides alongside `agent_id`, or an edited
            # agent returned by GET. Changes apply only to this session.
            agent: nil,

            # The ID of an agent saved in your project or published by OpenAI. Omit `agent` to
            # use its settings unchanged.
            agent_id: nil,

            # An execution environment or template for this session. Omit to use the agent's
            # default environment. When overriding that default inline with the same type,
            # omitted or null fields keep their saved values. Each supplied value replaces the
            # whole field. Supply at most one of `environment` and
            # `agent.default_environment`.
            environment: nil,

            # Initial events may contain a set_outcome command, a message, or both in that
            # order. Supply a message in either input or events, never both.
            events: nil,

            # Inactivity timeout. Send null to disable expiration. If session expiration is
            # unavailable, omit this field. Even null is rejected.
            expires_after: nil,

            # Initial input to submit when the session is created. A string is shorthand for a
            # single user message. Required when `environment.type` is `none`, or when
            # `stream` is `true` for an environment that is not `self_hosted`; optional for
            # self-hosted and non-streaming execution environments.
            input: nil,

            # Up to 16 string key-value pairs, with keys up to 64 and values up to 512
            # characters. Omission or null defaults to an empty map.
            metadata: nil,

            # Default prompt cache lifetime for turns in this session. Omit to use the model
            # default.
            prompt_cache_options: nil,

            # Action review mode. Omit to use none.
            review: nil,

            # Optional spending limit in USD cents. Omission or null creates an unlimited
            # session.
            spend_control: nil,

            # Options for the event stream. Only allowed when `stream` is `true`.
            stream_options: nil,

            # The IDs of vaults made available to the session.
            vault_ids: nil,

            request_options: {}
          )
          end

          sig do
            override.returns(
              {
                access_programs: OpenAI::Beta::Agents::SessionCreateParams::AccessPrograms,
                agent: OpenAI::Beta::Agents::SessionCreateParams::Agent,
                agent_id: String,
                environment: T.any(
                  OpenAI::Beta::EnvironmentParam::None,
                  OpenAI::Beta::EnvironmentParam::OpenAIHosted,
                  OpenAI::Beta::EnvironmentParam::SelfHosted
                ),
                events: T.nilable(
                  T::Array[
                    T.any(
                      OpenAI::Beta::AgentSessionInputParam::AgentSessionInputSetOutcome,
                      OpenAI::Beta::AgentSessionInputParam::AgentSessionInputClearOutcome,
                      OpenAI::Beta::AgentSessionInputParam::AgentSessionInputMcpApprovalRequestResult,
                      OpenAI::Beta::AgentSessionInputParam::AgentSessionInputComputerUseApprovalRequestResult,
                      OpenAI::Beta::AgentSessionInputParam::AgentSessionInputMessage,
                      OpenAI::Beta::AgentSessionInputParam::AgentSessionInputCancel,
                      OpenAI::Beta::AgentSessionInputParam::AgentSessionInputToolResult
                    )
                  ]
                ),
                expires_after: T.nilable(OpenAI::Beta::AgentSessionExpirationParam),
                input: T.nilable(OpenAI::Beta::Agents::SessionCreateParams::Input::Variants),
                metadata: T.nilable(T::Hash[Symbol, String]),
                prompt_cache_options: T.nilable(OpenAI::Beta::Agents::SessionCreateParams::PromptCacheOptions),
                review: OpenAI::Beta::Agents::SessionCreateParams::Review::OrSymbol,
                spend_control: T.nilable(OpenAI::Beta::Agents::SessionCreateParams::SpendControl),
                stream_options: OpenAI::Beta::Agents::SessionCreateParams::StreamOptions,
                vault_ids: T.nilable(T::Array[String]),
                request_options: OpenAI::RequestOptions
              }
            )
          end
          def to_hash
          end

          class AccessPrograms < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Beta::Agents::SessionCreateParams::AccessPrograms,
                OpenAI::Internal::AnyHash
              )
            end

            # Selects a cyber access program compatible with the model. Daybreak requires
            # access to the selected tier. Omit to use the model default.
            sig { returns(T.nilable(OpenAI::Beta::Agents::SessionCreateParams::AccessPrograms::Cyber::OrSymbol)) }
            attr_reader :cyber

            sig { params(cyber: OpenAI::Beta::Agents::SessionCreateParams::AccessPrograms::Cyber::OrSymbol).void }
            attr_writer :cyber

            # Cyber access program for all turns in this session. Omit to use the model
            # default.
            sig do
              params(

                cyber: OpenAI::Beta::Agents::SessionCreateParams::AccessPrograms::Cyber::OrSymbol
              )
                .returns(T.attached_class)
            end
            def self.new(

              # Selects a cyber access program compatible with the model. Daybreak requires
              # access to the selected tier. Omit to use the model default.

              cyber: nil
            )
            end

            sig do
              override.returns(
                {cyber: OpenAI::Beta::Agents::SessionCreateParams::AccessPrograms::Cyber::OrSymbol}
              )
            end
            def to_hash
            end

            # Selects a cyber access program compatible with the model. Daybreak requires
            # access to the selected tier. Omit to use the model default.
            module Cyber
              extend OpenAI::Internal::Type::Enum

              TaggedSymbol = T.type_alias {
                T.all(Symbol, OpenAI::Beta::Agents::SessionCreateParams::AccessPrograms::Cyber)
              }
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              STANDARD = T.let(
                :standard,
                OpenAI::Beta::Agents::SessionCreateParams::AccessPrograms::Cyber::TaggedSymbol
              )
              DAYBREAK_BLUE = T.let(
                :daybreak_blue,
                OpenAI::Beta::Agents::SessionCreateParams::AccessPrograms::Cyber::TaggedSymbol
              )
              DAYBREAK_RED = T.let(
                :daybreak_red,
                OpenAI::Beta::Agents::SessionCreateParams::AccessPrograms::Cyber::TaggedSymbol
              )

              sig {
                override.returns(
                  T::Array[OpenAI::Beta::Agents::SessionCreateParams::AccessPrograms::Cyber::TaggedSymbol]
                )
              }
              def self.values
              end
            end
          end

          class Agent < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Beta::Agents::SessionCreateParams::Agent,
                OpenAI::Internal::AnyHash
              )
            end

            # The ID returned by GET. Include `object` and omit `agent_id` when using this
            # form.
            sig { returns(T.nilable(String)) }
            attr_reader :id

            sig { params(id: String).void }
            attr_writer :id

            # Context compaction settings.
            sig { returns(T.nilable(OpenAI::Beta::Agents::SessionCreateParams::Agent::Compaction)) }
            attr_reader :compaction

            sig {
              params(compaction: T.nilable(OpenAI::Beta::Agents::SessionCreateParams::Agent::Compaction::OrHash)).void
            }
            attr_writer :compaction

            # Ignored when passing an agent returned by GET.
            sig { returns(T.nilable(Integer)) }
            attr_reader :created_at

            sig { params(created_at: Integer).void }
            attr_writer :created_at

            # Settings for this session. Omit or pass null to use the agent's defaults. With
            # the same environment type, omitted or null fields keep their saved values. Each
            # supplied value replaces the whole field, including all packages or all
            # environment variables. Changing the type replaces the whole environment.
            sig {
              returns(
                T.nilable(
                  T.any(
                    OpenAI::Beta::Agents::SessionCreateParams::Agent::DefaultEnvironment::None::OrHash,
                    OpenAI::Beta::Agents::SessionCreateParams::Agent::DefaultEnvironment::OpenAIHosted::OrHash
                  )
                )
              )
            }
            attr_accessor :default_environment

            # Experimental settings to merge by key. Omitted settings keep their current
            # values.
            sig { returns(T.nilable(OpenAI::Beta::Agents::SessionCreateParams::Agent::Experimental)) }
            attr_reader :experimental

            sig { params(experimental: OpenAI::Beta::Agents::SessionCreateParams::Agent::Experimental::OrHash).void }
            attr_writer :experimental

            # Additional instructions appended to the agent's default base instructions. Omit
            # to leave unchanged.
            sig { returns(T.nilable(String)) }
            attr_accessor :instructions

            # Agent metadata is ignored. Pass session metadata at the top level.
            sig { returns(T.nilable(T::Hash[Symbol, String])) }
            attr_reader :metadata

            sig { params(metadata: T::Hash[Symbol, String]).void }
            attr_writer :metadata

            # The model to use for the agent. The requested model name is preserved.
            sig { returns(T.nilable(String)) }
            attr_reader :model

            sig { params(model: String).void }
            attr_writer :model

            # Configuration for creating and coordinating subagents.
            sig { returns(T.nilable(T.any(OpenAI::Beta::MultiAgentConfigParam, OpenAI::Beta::MultiAgentConfig))) }
            attr_accessor :multi_agent

            # Ignored when passing an agent returned by GET.
            sig { returns(T.nilable(String)) }
            attr_accessor :name

            # Always `agent` when passing an agent returned by GET.
            sig { returns(T.nilable(OpenAI::Beta::Agents::SessionCreateParams::Agent::Object::OrSymbol)) }
            attr_reader :object

            sig { params(object: OpenAI::Beta::Agents::SessionCreateParams::Agent::Object::OrSymbol).void }
            attr_writer :object

            # Configuration for model reasoning. Omit to keep the current settings; pass
            # `null` to reset to the model's default effort.
            sig { returns(T.nilable(OpenAI::Beta::AgentReasoningParam)) }
            attr_reader :reasoning

            sig { params(reasoning: T.nilable(OpenAI::Beta::AgentReasoningParam::OrHash)).void }
            attr_writer :reasoning

            # The service tier used for model requests.
            sig { returns(T.nilable(OpenAI::Beta::Agents::SessionCreateParams::Agent::ServiceTier::OrSymbol)) }
            attr_accessor :service_tier

            # Configuration for text generated by the agent.
            sig { returns(T.nilable(OpenAI::Beta::AgentTextParam)) }
            attr_reader :text

            sig { params(text: T.nilable(OpenAI::Beta::AgentTextParam::OrHash)).void }
            attr_writer :text

            # Tools available to the agent. Omit to inherit, or pass null to clear them. The
            # resolved tool list must fit within 8 MiB (8,388,608 bytes) of compact UTF-8
            # JSON.
            sig {
              returns(
                T.nilable(
                  T::Array[
                    T.any(
                      OpenAI::Beta::AgentToolParam::Function,
                      OpenAI::Beta::AgentToolParam::ToolSearch,
                      OpenAI::Beta::AgentToolParam::ProgrammaticToolCalling,
                      OpenAI::Beta::AgentToolParam::Mcp,
                      OpenAI::Beta::AgentToolParam::WebSearch,
                      OpenAI::Beta::AgentToolParam::ComputerUse,
                      OpenAI::Beta::AgentToolParam::Automations,
                      OpenAI::Beta::AgentToolParam::Memory,
                      OpenAI::Beta::AgentToolParam::History
                    )
                  ]
                )
              )
            }
            attr_accessor :tools

            # Ignored when passing an agent returned by GET.
            sig { returns(T.nilable(Integer)) }
            attr_reader :updated_at

            sig { params(updated_at: Integer).void }
            attr_writer :updated_at

            # Pass an inline agent with a model, overrides alongside `agent_id`, or an edited
            # agent returned by GET. Changes apply only to this session.
            sig do
              params(

                id: String,

                compaction: T.nilable(OpenAI::Beta::Agents::SessionCreateParams::Agent::Compaction::OrHash),

                created_at: Integer,

                default_environment: T.nilable(
                  T.any(
                    OpenAI::Beta::Agents::SessionCreateParams::Agent::DefaultEnvironment::None::OrHash,
                    OpenAI::Beta::Agents::SessionCreateParams::Agent::DefaultEnvironment::OpenAIHosted::OrHash
                  )
                ),

                experimental: OpenAI::Beta::Agents::SessionCreateParams::Agent::Experimental::OrHash,

                instructions: T.nilable(String),

                metadata: T::Hash[Symbol, String],

                model: String,

                multi_agent: T.nilable(
                  T.any(OpenAI::Beta::MultiAgentConfigParam::OrHash, OpenAI::Beta::MultiAgentConfig::OrHash)
                ),

                name: T.nilable(String),

                object: OpenAI::Beta::Agents::SessionCreateParams::Agent::Object::OrSymbol,

                reasoning: T.nilable(OpenAI::Beta::AgentReasoningParam::OrHash),

                service_tier: T.nilable(OpenAI::Beta::Agents::SessionCreateParams::Agent::ServiceTier::OrSymbol),

                text: T.nilable(OpenAI::Beta::AgentTextParam::OrHash),

                tools: T.nilable(
                  T::Array[
                    T.any(
                      OpenAI::Beta::AgentToolParam::Function::OrHash,
                      OpenAI::Beta::AgentToolParam::ToolSearch::OrHash,
                      OpenAI::Beta::AgentToolParam::ProgrammaticToolCalling::OrHash,
                      OpenAI::Beta::AgentToolParam::Mcp::OrHash,
                      OpenAI::Beta::AgentToolParam::WebSearch::OrHash,
                      OpenAI::Beta::AgentToolParam::ComputerUse::OrHash,
                      OpenAI::Beta::AgentToolParam::Automations::OrHash,
                      OpenAI::Beta::AgentToolParam::Memory::OrHash,
                      OpenAI::Beta::AgentToolParam::History::OrHash
                    )
                  ]
                ),

                updated_at: Integer
              )
                .returns(T.attached_class)
            end
            def self.new(

              # The ID returned by GET. Include `object` and omit `agent_id` when using this
              # form.
              id: nil,

              # Context compaction settings.
              compaction: nil,

              # Ignored when passing an agent returned by GET.
              created_at: nil,

              # Settings for this session. Omit or pass null to use the agent's defaults. With
              # the same environment type, omitted or null fields keep their saved values. Each
              # supplied value replaces the whole field, including all packages or all
              # environment variables. Changing the type replaces the whole environment.
              default_environment: nil,

              # Experimental settings to merge by key. Omitted settings keep their current
              # values.
              experimental: nil,

              # Additional instructions appended to the agent's default base instructions. Omit
              # to leave unchanged.
              instructions: nil,

              # Agent metadata is ignored. Pass session metadata at the top level.
              metadata: nil,

              # The model to use for the agent. The requested model name is preserved.
              model: nil,

              # Configuration for creating and coordinating subagents.
              multi_agent: nil,

              # Ignored when passing an agent returned by GET.
              name: nil,

              # Always `agent` when passing an agent returned by GET.
              object: nil,

              # Configuration for model reasoning. Omit to keep the current settings; pass
              # `null` to reset to the model's default effort.
              reasoning: nil,

              # The service tier used for model requests.
              service_tier: nil,

              # Configuration for text generated by the agent.
              text: nil,

              # Tools available to the agent. Omit to inherit, or pass null to clear them. The
              # resolved tool list must fit within 8 MiB (8,388,608 bytes) of compact UTF-8
              # JSON.
              tools: nil,

              # Ignored when passing an agent returned by GET.

              updated_at: nil
            )
            end

            sig do
              override.returns(
                {
                  id: String,
                  compaction: T.nilable(OpenAI::Beta::Agents::SessionCreateParams::Agent::Compaction),
                  created_at: Integer,
                  default_environment: T.nilable(
                    T.any(
                      OpenAI::Beta::Agents::SessionCreateParams::Agent::DefaultEnvironment::None::OrHash,
                      OpenAI::Beta::Agents::SessionCreateParams::Agent::DefaultEnvironment::OpenAIHosted::OrHash
                    )
                  ),
                  experimental: OpenAI::Beta::Agents::SessionCreateParams::Agent::Experimental,
                  instructions: T.nilable(String),
                  metadata: T::Hash[Symbol, String],
                  model: String,
                  multi_agent: T.nilable(T.any(OpenAI::Beta::MultiAgentConfigParam, OpenAI::Beta::MultiAgentConfig)),
                  name: T.nilable(String),
                  object: OpenAI::Beta::Agents::SessionCreateParams::Agent::Object::OrSymbol,
                  reasoning: T.nilable(OpenAI::Beta::AgentReasoningParam),
                  service_tier: T.nilable(OpenAI::Beta::Agents::SessionCreateParams::Agent::ServiceTier::OrSymbol),
                  text: T.nilable(OpenAI::Beta::AgentTextParam),
                  tools: T.nilable(
                    T::Array[
                      T.any(
                        OpenAI::Beta::AgentToolParam::Function,
                        OpenAI::Beta::AgentToolParam::ToolSearch,
                        OpenAI::Beta::AgentToolParam::ProgrammaticToolCalling,
                        OpenAI::Beta::AgentToolParam::Mcp,
                        OpenAI::Beta::AgentToolParam::WebSearch,
                        OpenAI::Beta::AgentToolParam::ComputerUse,
                        OpenAI::Beta::AgentToolParam::Automations,
                        OpenAI::Beta::AgentToolParam::Memory,
                        OpenAI::Beta::AgentToolParam::History
                      )
                    ]
                  ),
                  updated_at: Integer
                }
              )
            end
            def to_hash
            end

            class Compaction < OpenAI::Internal::Type::BaseModel
              OrHash = T.type_alias do
                T.any(
                  OpenAI::Beta::Agents::SessionCreateParams::Agent::Compaction,
                  OpenAI::Internal::AnyHash
                )
              end

              # Accepted for compatibility and ignored. Context compaction is always blocking.
              sig { returns(T.nilable(T::Boolean)) }
              attr_accessor :async

              # Context compaction settings.
              sig do
                params(

                  async: T.nilable(T::Boolean)
                )
                  .returns(T.attached_class)
              end
              def self.new(

                # Accepted for compatibility and ignored. Context compaction is always blocking.

                async: nil
              )
              end

              sig do
                override.returns(
                  {async: T.nilable(T::Boolean)}
                )
              end
              def to_hash
              end

            end

            # Settings for this session. Omit or pass null to use the agent's defaults. With
            # the same environment type, omitted or null fields keep their saved values. Each
            # supplied value replaces the whole field, including all packages or all
            # environment variables. Changing the type replaces the whole environment.
            module DefaultEnvironment
              extend OpenAI::Internal::Type::Union

              Variants = T.type_alias {
                T.any(
                  OpenAI::Beta::Agents::SessionCreateParams::Agent::DefaultEnvironment::None,
                  OpenAI::Beta::Agents::SessionCreateParams::Agent::DefaultEnvironment::OpenAIHosted
                )
              }

              class None < OpenAI::Internal::Type::BaseModel
                OrHash = T.type_alias do
                  T.any(
                    OpenAI::Beta::Agents::SessionCreateParams::Agent::DefaultEnvironment::None,
                    OpenAI::Internal::AnyHash
                  )
                end

                # The type of the object. Always `none`.
                sig { returns(Symbol) }
                attr_accessor :type

                # Run without a sandbox.
                sig do
                  params(

                    type: Symbol
                  )
                    .returns(T.attached_class)
                end
                def self.new(

                  # The type of the object. Always `none`.

                  type: :none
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

              class OpenAIHosted < OpenAI::Internal::Type::BaseModel
                OrHash = T.type_alias do
                  T.any(
                    OpenAI::Beta::Agents::SessionCreateParams::Agent::DefaultEnvironment::OpenAIHosted,
                    OpenAI::Internal::AnyHash
                  )
                end

                # The type of the object. Always `openai_hosted`.
                sig { returns(Symbol) }
                attr_accessor :type

                # Directories that contain capabilities exposed to the agent. Defaults to an empty
                # list.
                sig { returns(T.nilable(T::Array[String])) }
                attr_accessor :capability_directories

                # The container size. Omit or pass null to inherit the saved size or use the
                # project default.
                sig {
                  returns(
                    T.nilable(
                      OpenAI::Beta::Agents::SessionCreateParams::Agent::DefaultEnvironment::OpenAIHosted::ContainerSize::OrSymbol
                    )
                  )
                }
                attr_accessor :container_size

                # Desktop provisioning. Omission or null inherits the template setting, or
                # defaults to disabled.
                sig {
                  returns(
                    T.nilable(
                      OpenAI::Beta::Agents::SessionCreateParams::Agent::DefaultEnvironment::OpenAIHosted::Desktop
                    )
                  )
                }
                attr_reader :desktop

                sig {
                  params(
                    desktop: T.nilable(
                      OpenAI::Beta::Agents::SessionCreateParams::Agent::DefaultEnvironment::OpenAIHosted::Desktop::OrHash
                    )
                  )
                    .void
                }
                attr_writer :desktop

                # Environment variables made available to the agent.
                sig { returns(T.nilable(T::Hash[Symbol, String])) }
                attr_accessor :env

                # Files available before the agent starts. Defaults to an empty list.
                sig {
                  returns(
                    T.nilable(
                      T::Array[
                        T.any(
                          OpenAI::Beta::HostedEnvironmentFileParam::FileID::OrHash,
                          OpenAI::Beta::HostedEnvironmentFileParam::Inline::OrHash
                        )
                      ]
                    )
                  )
                }
                attr_accessor :files

                # Network access policy for the environment. If omitted, the API version
                # determines whether network access is enabled or disabled.
                sig {
                  returns(
                    T.nilable(
                      OpenAI::Beta::Agents::SessionCreateParams::Agent::DefaultEnvironment::OpenAIHosted::Network
                    )
                  )
                }
                attr_reader :network

                sig {
                  params(
                    network: T.nilable(
                      OpenAI::Beta::Agents::SessionCreateParams::Agent::DefaultEnvironment::OpenAIHosted::Network::OrHash
                    )
                  )
                    .void
                }
                attr_writer :network

                # Packages to install in the environment. Defaults to empty package lists.
                sig {
                  returns(
                    T.nilable(
                      OpenAI::Beta::Agents::SessionCreateParams::Agent::DefaultEnvironment::OpenAIHosted::Packages
                    )
                  )
                }
                attr_reader :packages

                sig {
                  params(
                    packages: T.nilable(
                      OpenAI::Beta::Agents::SessionCreateParams::Agent::DefaultEnvironment::OpenAIHosted::Packages::OrHash
                    )
                  )
                    .void
                }
                attr_writer :packages

                # Plugins provided as inline ZIP archives. Defaults to an empty list.
                sig { returns(T.nilable(T::Array[OpenAI::Beta::HostedPluginParam])) }
                attr_accessor :plugins

                # Ordered, confidential setup commands. Command bodies are never returned.
                sig { returns(T.nilable(T::Array[OpenAI::Beta::SetupCommandParam])) }
                attr_accessor :setup_commands

                # Skills referenced by ID or provided as inline ZIP archives. Defaults to an empty
                # list.
                sig {
                  returns(
                    T.nilable(
                      T::Array[
                        T.any(
                          OpenAI::Beta::HostedSkillParam::SkillReference::OrHash,
                          OpenAI::Beta::HostedSkillParam::Inline::OrHash
                        )
                      ]
                    )
                  )
                }
                attr_accessor :skills

                # Provision a new OpenAI-hosted sandbox for each session.
                sig do
                  params(

                    capability_directories: T.nilable(T::Array[String]),

                    container_size: T.nilable(
                      OpenAI::Beta::Agents::SessionCreateParams::Agent::DefaultEnvironment::OpenAIHosted::ContainerSize::OrSymbol
                    ),

                    desktop: T.nilable(
                      OpenAI::Beta::Agents::SessionCreateParams::Agent::DefaultEnvironment::OpenAIHosted::Desktop::OrHash
                    ),

                    env: T.nilable(T::Hash[Symbol, String]),

                    files: T.nilable(
                      T::Array[
                        T.any(
                          OpenAI::Beta::HostedEnvironmentFileParam::FileID::OrHash,
                          OpenAI::Beta::HostedEnvironmentFileParam::Inline::OrHash
                        )
                      ]
                    ),

                    network: T.nilable(
                      OpenAI::Beta::Agents::SessionCreateParams::Agent::DefaultEnvironment::OpenAIHosted::Network::OrHash
                    ),

                    packages: T.nilable(
                      OpenAI::Beta::Agents::SessionCreateParams::Agent::DefaultEnvironment::OpenAIHosted::Packages::OrHash
                    ),

                    plugins: T.nilable(T::Array[OpenAI::Beta::HostedPluginParam::OrHash]),

                    setup_commands: T.nilable(T::Array[OpenAI::Beta::SetupCommandParam::OrHash]),

                    skills: T.nilable(
                      T::Array[
                        T.any(
                          OpenAI::Beta::HostedSkillParam::SkillReference::OrHash,
                          OpenAI::Beta::HostedSkillParam::Inline::OrHash
                        )
                      ]
                    ),

                    type: Symbol
                  )
                    .returns(T.attached_class)
                end
                def self.new(

                  # Directories that contain capabilities exposed to the agent. Defaults to an empty
                  # list.
                  capability_directories: nil,

                  # The container size. Omit or pass null to inherit the saved size or use the
                  # project default.
                  container_size: nil,

                  # Desktop provisioning. Omission or null inherits the template setting, or
                  # defaults to disabled.
                  desktop: nil,

                  # Environment variables made available to the agent.
                  env: nil,

                  # Files available before the agent starts. Defaults to an empty list.
                  files: nil,

                  # Network access policy for the environment. If omitted, the API version
                  # determines whether network access is enabled or disabled.
                  network: nil,

                  # Packages to install in the environment. Defaults to empty package lists.
                  packages: nil,

                  # Plugins provided as inline ZIP archives. Defaults to an empty list.
                  plugins: nil,

                  # Ordered, confidential setup commands. Command bodies are never returned.
                  setup_commands: nil,

                  # Skills referenced by ID or provided as inline ZIP archives. Defaults to an empty
                  # list.
                  skills: nil,

                  # The type of the object. Always `openai_hosted`.

                  type: :openai_hosted
                )
                end

                sig do
                  override.returns(
                    {
                      type: Symbol,
                      capability_directories: T.nilable(T::Array[String]),
                      container_size: T.nilable(
                        OpenAI::Beta::Agents::SessionCreateParams::Agent::DefaultEnvironment::OpenAIHosted::ContainerSize::OrSymbol
                      ),
                      desktop: T.nilable(
                        OpenAI::Beta::Agents::SessionCreateParams::Agent::DefaultEnvironment::OpenAIHosted::Desktop
                      ),
                      env: T.nilable(T::Hash[Symbol, String]),
                      files: T.nilable(
                        T::Array[
                          T.any(
                            OpenAI::Beta::HostedEnvironmentFileParam::FileID::OrHash,
                            OpenAI::Beta::HostedEnvironmentFileParam::Inline::OrHash
                          )
                        ]
                      ),
                      network: T.nilable(
                        OpenAI::Beta::Agents::SessionCreateParams::Agent::DefaultEnvironment::OpenAIHosted::Network
                      ),
                      packages: T.nilable(
                        OpenAI::Beta::Agents::SessionCreateParams::Agent::DefaultEnvironment::OpenAIHosted::Packages
                      ),
                      plugins: T.nilable(T::Array[OpenAI::Beta::HostedPluginParam]),
                      setup_commands: T.nilable(T::Array[OpenAI::Beta::SetupCommandParam]),
                      skills: T.nilable(
                        T::Array[
                          T.any(
                            OpenAI::Beta::HostedSkillParam::SkillReference::OrHash,
                            OpenAI::Beta::HostedSkillParam::Inline::OrHash
                          )
                        ]
                      )
                    }
                  )
                end
                def to_hash
                end

                # The container size. Omit or pass null to inherit the saved size or use the
                # project default.
                module ContainerSize
                  extend OpenAI::Internal::Type::Enum

                  TaggedSymbol = T.type_alias {
                    T.all(
                      Symbol,
                      OpenAI::Beta::Agents::SessionCreateParams::Agent::DefaultEnvironment::OpenAIHosted::ContainerSize
                    )
                  }
                  OrSymbol = T.type_alias { T.any(Symbol, String) }

                  SMALL = T.let(
                    :small,
                    OpenAI::Beta::Agents::SessionCreateParams::Agent::DefaultEnvironment::OpenAIHosted::ContainerSize::TaggedSymbol
                  )
                  MEDIUM = T.let(
                    :medium,
                    OpenAI::Beta::Agents::SessionCreateParams::Agent::DefaultEnvironment::OpenAIHosted::ContainerSize::TaggedSymbol
                  )
                  LARGE = T.let(
                    :large,
                    OpenAI::Beta::Agents::SessionCreateParams::Agent::DefaultEnvironment::OpenAIHosted::ContainerSize::TaggedSymbol
                  )

                  sig {
                    override.returns(
                      T::Array[
                        OpenAI::Beta::Agents::SessionCreateParams::Agent::DefaultEnvironment::OpenAIHosted::ContainerSize::TaggedSymbol
                      ]
                    )
                  }
                  def self.values
                  end
                end

                class Desktop < OpenAI::Internal::Type::BaseModel
                  OrHash = T.type_alias do
                    T.any(
                      OpenAI::Beta::Agents::SessionCreateParams::Agent::DefaultEnvironment::OpenAIHosted::Desktop,
                      OpenAI::Internal::AnyHash
                    )
                  end

                  # Whether to provision the desktop and its browser proxy.
                  sig { returns(T::Boolean) }
                  attr_accessor :enabled

                  # Desktop provisioning. Omission or null inherits the template setting, or
                  # defaults to disabled.
                  sig do
                    params(

                      enabled: T::Boolean
                    )
                      .returns(T.attached_class)
                  end
                  def self.new(

                    # Whether to provision the desktop and its browser proxy.

                    enabled:
                  )
                  end

                  sig do
                    override.returns(
                      {enabled: T::Boolean}
                    )
                  end
                  def to_hash
                  end

                end

                class Network < OpenAI::Internal::Type::BaseModel
                  OrHash = T.type_alias do
                    T.any(
                      OpenAI::Beta::Agents::SessionCreateParams::Agent::DefaultEnvironment::OpenAIHosted::Network,
                      OpenAI::Internal::AnyHash
                    )
                  end

                  # The environment's network access mode.
                  sig {
                    returns(
                      OpenAI::Beta::Agents::SessionCreateParams::Agent::DefaultEnvironment::OpenAIHosted::Network::Access::OrSymbol
                    )
                  }
                  attr_accessor :access

                  # Domains the environment may access when network access is restricted.
                  sig { returns(T.nilable(T::Array[String])) }
                  attr_accessor :allowed_domains

                  # Domains blocked for both executor and browser when access is restricted. A
                  # nonempty list requires `access: restricted` and cannot be combined with nonempty
                  # `allowed_domains`. Wildcard domains are not supported.
                  sig { returns(T.nilable(T::Array[String])) }
                  attr_accessor :blocked_domains

                  # Network access policy for the environment. If omitted, the API version
                  # determines whether network access is enabled or disabled.
                  sig do
                    params(

                      access: OpenAI::Beta::Agents::SessionCreateParams::Agent::DefaultEnvironment::OpenAIHosted::Network::Access::OrSymbol,

                      allowed_domains: T.nilable(T::Array[String]),

                      blocked_domains: T.nilable(T::Array[String])
                    )
                      .returns(T.attached_class)
                  end
                  def self.new(

                    # The environment's network access mode.
                    access:,

                    # Domains the environment may access when network access is restricted.
                    allowed_domains: nil,

                    # Domains blocked for both executor and browser when access is restricted. A
                    # nonempty list requires `access: restricted` and cannot be combined with nonempty
                    # `allowed_domains`. Wildcard domains are not supported.

                    blocked_domains: nil
                  )
                  end

                  sig do
                    override.returns(
                      {
                        access: OpenAI::Beta::Agents::SessionCreateParams::Agent::DefaultEnvironment::OpenAIHosted::Network::Access::OrSymbol,
                        allowed_domains: T.nilable(T::Array[String]),
                        blocked_domains: T.nilable(T::Array[String])
                      }
                    )
                  end
                  def to_hash
                  end

                  # The environment's network access mode.
                  module Access
                    extend OpenAI::Internal::Type::Enum

                    TaggedSymbol = T.type_alias {
                      T.all(
                        Symbol,
                        OpenAI::Beta::Agents::SessionCreateParams::Agent::DefaultEnvironment::OpenAIHosted::Network::Access
                      )
                    }
                    OrSymbol = T.type_alias { T.any(Symbol, String) }

                    # Allows unrestricted network access.
                    ENABLED = T.let(
                      :enabled,
                      OpenAI::Beta::Agents::SessionCreateParams::Agent::DefaultEnvironment::OpenAIHosted::Network::Access::TaggedSymbol
                    )

                    # Disables network access.
                    DISABLED = T.let(
                      :disabled,
                      OpenAI::Beta::Agents::SessionCreateParams::Agent::DefaultEnvironment::OpenAIHosted::Network::Access::TaggedSymbol
                    )

                    # Applies the configured domain restrictions.
                    RESTRICTED = T.let(
                      :restricted,
                      OpenAI::Beta::Agents::SessionCreateParams::Agent::DefaultEnvironment::OpenAIHosted::Network::Access::TaggedSymbol
                    )

                    sig {
                      override.returns(
                        T::Array[
                          OpenAI::Beta::Agents::SessionCreateParams::Agent::DefaultEnvironment::OpenAIHosted::Network::Access::TaggedSymbol
                        ]
                      )
                    }
                    def self.values
                    end
                  end
                end

                class Packages < OpenAI::Internal::Type::BaseModel
                  OrHash = T.type_alias do
                    T.any(
                      OpenAI::Beta::Agents::SessionCreateParams::Agent::DefaultEnvironment::OpenAIHosted::Packages,
                      OpenAI::Internal::AnyHash
                    )
                  end

                  # npm packages to install globally. Defaults to an empty list.
                  sig { returns(T.nilable(T::Array[String])) }
                  attr_accessor :npm

                  # Python packages to install. Defaults to an empty list.
                  sig { returns(T.nilable(T::Array[String])) }
                  attr_accessor :python

                  # System packages to install. Defaults to an empty list.
                  sig { returns(T.nilable(T::Array[String])) }
                  attr_accessor :system_

                  # Packages to install in the environment. Defaults to empty package lists.
                  sig do
                    params(

                      npm: T.nilable(T::Array[String]),

                      python: T.nilable(T::Array[String]),

                      system_: T.nilable(T::Array[String])
                    )
                      .returns(T.attached_class)
                  end
                  def self.new(

                    # npm packages to install globally. Defaults to an empty list.
                    npm: nil,

                    # Python packages to install. Defaults to an empty list.
                    python: nil,

                    # System packages to install. Defaults to an empty list.

                    system_: nil
                  )
                  end

                  sig do
                    override.returns(
                      {
                        npm: T.nilable(T::Array[String]),
                        python: T.nilable(T::Array[String]),
                        system_: T.nilable(T::Array[String])
                      }
                    )
                  end
                  def to_hash
                  end

                end
              end

              sig {
                override.returns(
                  T::Array[OpenAI::Beta::Agents::SessionCreateParams::Agent::DefaultEnvironment::Variants]
                )
              }
              def self.variants
              end

            end

            class Experimental < OpenAI::Internal::Type::BaseModel
              OrHash = T.type_alias do
                T.any(
                  OpenAI::Beta::Agents::SessionCreateParams::Agent::Experimental,
                  OpenAI::Internal::AnyHash
                )
              end

              # Whether to give the model periodic current-time reminders. Omit to keep the
              # current setting.
              sig { returns(T.nilable(T::Boolean)) }
              attr_reader :time_awareness

              sig { params(time_awareness: T::Boolean).void }
              attr_writer :time_awareness

              # Experimental settings to merge by key. Omitted settings keep their current
              # values.
              sig do
                params(

                  time_awareness: T::Boolean
                )
                  .returns(T.attached_class)
              end
              def self.new(

                # Whether to give the model periodic current-time reminders. Omit to keep the
                # current setting.

                time_awareness: nil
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

            # Configuration for creating and coordinating subagents.
            module MultiAgent
              extend OpenAI::Internal::Type::Union

              Variants = T.type_alias { T.any(OpenAI::Beta::MultiAgentConfigParam, OpenAI::Beta::MultiAgentConfig) }

              sig {
                override.returns(T::Array[OpenAI::Beta::Agents::SessionCreateParams::Agent::MultiAgent::Variants])
              }
              def self.variants
              end

            end

            # Always `agent` when passing an agent returned by GET.
            module Object
              extend OpenAI::Internal::Type::Enum

              TaggedSymbol = T.type_alias { T.all(Symbol, OpenAI::Beta::Agents::SessionCreateParams::Agent::Object) }
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              AGENT = T.let(:agent, OpenAI::Beta::Agents::SessionCreateParams::Agent::Object::TaggedSymbol)

              sig {
                override.returns(T::Array[OpenAI::Beta::Agents::SessionCreateParams::Agent::Object::TaggedSymbol])
              }
              def self.values
              end
            end

            # The service tier used for model requests.
            module ServiceTier
              extend OpenAI::Internal::Type::Enum

              TaggedSymbol = T.type_alias {
                T.all(Symbol, OpenAI::Beta::Agents::SessionCreateParams::Agent::ServiceTier)
              }
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              # Selects the service tier automatically.
              AUTO = T.let(:auto, OpenAI::Beta::Agents::SessionCreateParams::Agent::ServiceTier::TaggedSymbol)

              # Uses the default service tier.
              DEFAULT = T.let(:default, OpenAI::Beta::Agents::SessionCreateParams::Agent::ServiceTier::TaggedSymbol)

              # Uses the flex service tier.
              FLEX = T.let(:flex, OpenAI::Beta::Agents::SessionCreateParams::Agent::ServiceTier::TaggedSymbol)

              # Uses the priority service tier.
              PRIORITY = T.let(:priority, OpenAI::Beta::Agents::SessionCreateParams::Agent::ServiceTier::TaggedSymbol)

              # Uses the fast service tier.
              FAST = T.let(:fast, OpenAI::Beta::Agents::SessionCreateParams::Agent::ServiceTier::TaggedSymbol)

              # Uses the ultrafast service tier.
              ULTRAFAST = T.let(:ultrafast, OpenAI::Beta::Agents::SessionCreateParams::Agent::ServiceTier::TaggedSymbol)

              sig {
                override.returns(T::Array[OpenAI::Beta::Agents::SessionCreateParams::Agent::ServiceTier::TaggedSymbol])
              }
              def self.values
              end
            end
          end

          # Initial input to submit when the session is created. A string is shorthand for a
          # single user message. Required when `environment.type` is `none`, or when
          # `stream` is `true` for an environment that is not `self_hosted`; optional for
          # self-hosted and non-streaming execution environments.
          module Input
            extend OpenAI::Internal::Type::Union

            Variants = T.type_alias {
              T.any(String, T::Array[OpenAI::Beta::Agents::SessionCreateParams::Input::UnionMember1::Variants])
            }

            # A user message submitted to a session.
            module UnionMember1
              extend OpenAI::Internal::Type::Union

              Variants = T.type_alias {
                T.any(
                  OpenAI::Beta::AgentSessionInputMessageParam,
                  OpenAI::Beta::Agents::SessionCreateParams::Input::UnionMember1::User,
                  OpenAI::Beta::Agents::SessionCreateParams::Input::UnionMember1::Developer,
                  OpenAI::Beta::Agents::SessionCreateParams::Input::UnionMember1::Assistant,
                  OpenAI::Beta::Agents::SessionCreateParams::Input::UnionMember1::FunctionCall,
                  OpenAI::Beta::Agents::SessionCreateParams::Input::UnionMember1::FunctionCallOutput
                )
              }

              class User < OpenAI::Internal::Type::BaseModel
                OrHash = T.type_alias do
                  T.any(
                    OpenAI::Beta::Agents::SessionCreateParams::Input::UnionMember1::User,
                    OpenAI::Internal::AnyHash
                  )
                end

                # The content of the message.
                sig {
                  returns(OpenAI::Beta::Agents::SessionCreateParams::Input::UnionMember1::User::Content::Variants)
                }
                attr_accessor :content

                # The type of the object. Always `user`.
                sig { returns(Symbol) }
                attr_accessor :role

                # The type of a message item.
                sig {
                  returns(
                    T.nilable(OpenAI::Beta::Agents::SessionCreateParams::Input::UnionMember1::User::Type::OrSymbol)
                  )
                }
                attr_reader :type

                sig {
                  params(type: OpenAI::Beta::Agents::SessionCreateParams::Input::UnionMember1::User::Type::OrSymbol)
                    .void
                }
                attr_writer :type

                # A user message with text or structured content.
                sig do
                  params(

                    content: OpenAI::Beta::Agents::SessionCreateParams::Input::UnionMember1::User::Content::Variants,

                    type: OpenAI::Beta::Agents::SessionCreateParams::Input::UnionMember1::User::Type::OrSymbol,

                    role: Symbol
                  )
                    .returns(T.attached_class)
                end
                def self.new(

                  # The content of the message.
                  content:,

                  # The type of a message item.
                  type: nil,

                  # The type of the object. Always `user`.

                  role: :user
                )
                end

                sig do
                  override.returns(
                    {
                      content: OpenAI::Beta::Agents::SessionCreateParams::Input::UnionMember1::User::Content::Variants,
                      role: Symbol,
                      type: OpenAI::Beta::Agents::SessionCreateParams::Input::UnionMember1::User::Type::OrSymbol
                    }
                  )
                end
                def to_hash
                end

                # The content of the message.
                module Content
                  extend OpenAI::Internal::Type::Union

                  Variants = T.type_alias { T.any(String, T::Array[OpenAI::Beta::InputContentParam::Variants]) }

                  sig {
                    override.returns(
                      T::Array[OpenAI::Beta::Agents::SessionCreateParams::Input::UnionMember1::User::Content::Variants]
                    )
                  }
                  def self.variants
                  end

                  InputContentParamArray = T.let(
                    OpenAI::Internal::Type::ArrayOf[union: OpenAI::Beta::InputContentParam],
                    OpenAI::Internal::Type::Converter
                  )

                end

                # The type of a message item.
                module Type
                  extend OpenAI::Internal::Type::Enum

                  TaggedSymbol = T.type_alias {
                    T.all(Symbol, OpenAI::Beta::Agents::SessionCreateParams::Input::UnionMember1::User::Type)
                  }
                  OrSymbol = T.type_alias { T.any(Symbol, String) }

                  MESSAGE = T.let(
                    :message,
                    OpenAI::Beta::Agents::SessionCreateParams::Input::UnionMember1::User::Type::TaggedSymbol
                  )

                  sig {
                    override.returns(
                      T::Array[OpenAI::Beta::Agents::SessionCreateParams::Input::UnionMember1::User::Type::TaggedSymbol]
                    )
                  }
                  def self.values
                  end
                end
              end

              class Developer < OpenAI::Internal::Type::BaseModel
                OrHash = T.type_alias do
                  T.any(
                    OpenAI::Beta::Agents::SessionCreateParams::Input::UnionMember1::Developer,
                    OpenAI::Internal::AnyHash
                  )
                end

                sig {
                  returns(OpenAI::Beta::Agents::SessionCreateParams::Input::UnionMember1::Developer::Content::Variants)
                }
                attr_accessor :content

                # The type of the object. Always `developer`.
                sig { returns(Symbol) }
                attr_accessor :role

                # The type of a message item.
                sig {
                  returns(
                    T.nilable(OpenAI::Beta::Agents::SessionCreateParams::Input::UnionMember1::Developer::Type::OrSymbol)
                  )
                }
                attr_reader :type

                sig {
                  params(
                    type: OpenAI::Beta::Agents::SessionCreateParams::Input::UnionMember1::Developer::Type::OrSymbol
                  )
                    .void
                }
                attr_writer :type

                sig do
                  params(

                    content: OpenAI::Beta::Agents::SessionCreateParams::Input::UnionMember1::Developer::Content::Variants,

                    type: OpenAI::Beta::Agents::SessionCreateParams::Input::UnionMember1::Developer::Type::OrSymbol,

                    role: Symbol
                  )
                    .returns(T.attached_class)
                end
                def self.new(

                  content:,

                  # The type of a message item.
                  type: nil,

                  # The type of the object. Always `developer`.

                  role: :developer
                )
                end

                sig do
                  override.returns(
                    {
                      content: OpenAI::Beta::Agents::SessionCreateParams::Input::UnionMember1::Developer::Content::Variants,
                      role: Symbol,
                      type: OpenAI::Beta::Agents::SessionCreateParams::Input::UnionMember1::Developer::Type::OrSymbol
                    }
                  )
                end
                def to_hash
                end

                module Content
                  extend OpenAI::Internal::Type::Union

                  Variants = T.type_alias {
                    T.any(
                      String,
                      T::Array[
                        OpenAI::Beta::Agents::SessionCreateParams::Input::UnionMember1::Developer::Content::InputTextPart
                      ]
                    )
                  }

                  class InputTextPart < OpenAI::Internal::Type::BaseModel
                    OrHash = T.type_alias do
                      T.any(
                        OpenAI::Beta::Agents::SessionCreateParams::Input::UnionMember1::Developer::Content::InputTextPart,
                        OpenAI::Internal::AnyHash
                      )
                    end

                    sig { returns(String) }
                    attr_accessor :text

                    # The type of the object. Always `input_text`.
                    sig { returns(Symbol) }
                    attr_accessor :type

                    sig do
                      params(

                        text: String,

                        type: Symbol
                      )
                        .returns(T.attached_class)
                    end
                    def self.new(

                      text:,

                      # The type of the object. Always `input_text`.

                      type: :input_text
                    )
                    end

                    sig do
                      override.returns(
                        {text: String, type: Symbol}
                      )
                    end
                    def to_hash
                    end

                  end

                  sig {
                    override.returns(
                      T::Array[
                        OpenAI::Beta::Agents::SessionCreateParams::Input::UnionMember1::Developer::Content::Variants
                      ]
                    )
                  }
                  def self.variants
                  end

                  InputTextPartsArray = T.let(
                    OpenAI::Internal::Type::ArrayOf[
                      OpenAI::Beta::Agents::SessionCreateParams::Input::UnionMember1::Developer::Content::InputTextPart
                    ],
                    OpenAI::Internal::Type::Converter
                  )

                end

                # The type of a message item.
                module Type
                  extend OpenAI::Internal::Type::Enum

                  TaggedSymbol = T.type_alias {
                    T.all(Symbol, OpenAI::Beta::Agents::SessionCreateParams::Input::UnionMember1::Developer::Type)
                  }
                  OrSymbol = T.type_alias { T.any(Symbol, String) }

                  MESSAGE = T.let(
                    :message,
                    OpenAI::Beta::Agents::SessionCreateParams::Input::UnionMember1::Developer::Type::TaggedSymbol
                  )

                  sig {
                    override.returns(
                      T::Array[
                        OpenAI::Beta::Agents::SessionCreateParams::Input::UnionMember1::Developer::Type::TaggedSymbol
                      ]
                    )
                  }
                  def self.values
                  end
                end
              end

              class Assistant < OpenAI::Internal::Type::BaseModel
                OrHash = T.type_alias do
                  T.any(
                    OpenAI::Beta::Agents::SessionCreateParams::Input::UnionMember1::Assistant,
                    OpenAI::Internal::AnyHash
                  )
                end

                sig {
                  returns(OpenAI::Beta::Agents::SessionCreateParams::Input::UnionMember1::Assistant::Content::Variants)
                }
                attr_accessor :content

                # The type of the object. Always `assistant`.
                sig { returns(Symbol) }
                attr_accessor :role

                # The phase of an assistant message.
                sig {
                  returns(
                    T.nilable(
                      OpenAI::Beta::Agents::SessionCreateParams::Input::UnionMember1::Assistant::Phase::OrSymbol
                    )
                  )
                }
                attr_accessor :phase

                # The type of a message item.
                sig {
                  returns(
                    T.nilable(OpenAI::Beta::Agents::SessionCreateParams::Input::UnionMember1::Assistant::Type::OrSymbol)
                  )
                }
                attr_reader :type

                sig {
                  params(
                    type: OpenAI::Beta::Agents::SessionCreateParams::Input::UnionMember1::Assistant::Type::OrSymbol
                  )
                    .void
                }
                attr_writer :type

                sig do
                  params(

                    content: OpenAI::Beta::Agents::SessionCreateParams::Input::UnionMember1::Assistant::Content::Variants,

                    phase: T.nilable(
                      OpenAI::Beta::Agents::SessionCreateParams::Input::UnionMember1::Assistant::Phase::OrSymbol
                    ),

                    type: OpenAI::Beta::Agents::SessionCreateParams::Input::UnionMember1::Assistant::Type::OrSymbol,

                    role: Symbol
                  )
                    .returns(T.attached_class)
                end
                def self.new(

                  content:,

                  # The phase of an assistant message.
                  phase: nil,

                  # The type of a message item.
                  type: nil,

                  # The type of the object. Always `assistant`.

                  role: :assistant
                )
                end

                sig do
                  override.returns(
                    {
                      content: OpenAI::Beta::Agents::SessionCreateParams::Input::UnionMember1::Assistant::Content::Variants,
                      role: Symbol,
                      phase: T.nilable(
                        OpenAI::Beta::Agents::SessionCreateParams::Input::UnionMember1::Assistant::Phase::OrSymbol
                      ),
                      type: OpenAI::Beta::Agents::SessionCreateParams::Input::UnionMember1::Assistant::Type::OrSymbol
                    }
                  )
                end
                def to_hash
                end

                module Content
                  extend OpenAI::Internal::Type::Union

                  Variants = T.type_alias {
                    T.any(
                      String,
                      T::Array[
                        OpenAI::Beta::Agents::SessionCreateParams::Input::UnionMember1::Assistant::Content::InputTextPart
                      ],
                      T::Array[
                        OpenAI::Beta::Agents::SessionCreateParams::Input::UnionMember1::Assistant::Content::OutputTextPart
                      ]
                    )
                  }

                  class InputTextPart < OpenAI::Internal::Type::BaseModel
                    OrHash = T.type_alias do
                      T.any(
                        OpenAI::Beta::Agents::SessionCreateParams::Input::UnionMember1::Assistant::Content::InputTextPart,
                        OpenAI::Internal::AnyHash
                      )
                    end

                    sig { returns(String) }
                    attr_accessor :text

                    # The type of the object. Always `input_text`.
                    sig { returns(Symbol) }
                    attr_accessor :type

                    sig do
                      params(

                        text: String,

                        type: Symbol
                      )
                        .returns(T.attached_class)
                    end
                    def self.new(

                      text:,

                      # The type of the object. Always `input_text`.

                      type: :input_text
                    )
                    end

                    sig do
                      override.returns(
                        {text: String, type: Symbol}
                      )
                    end
                    def to_hash
                    end

                  end

                  class OutputTextPart < OpenAI::Internal::Type::BaseModel
                    OrHash = T.type_alias do
                      T.any(
                        OpenAI::Beta::Agents::SessionCreateParams::Input::UnionMember1::Assistant::Content::OutputTextPart,
                        OpenAI::Internal::AnyHash
                      )
                    end

                    sig { returns(String) }
                    attr_accessor :text

                    # The type of the object. Always `output_text`.
                    sig { returns(Symbol) }
                    attr_accessor :type

                    sig do
                      params(

                        text: String,

                        type: Symbol
                      )
                        .returns(T.attached_class)
                    end
                    def self.new(

                      text:,

                      # The type of the object. Always `output_text`.

                      type: :output_text
                    )
                    end

                    sig do
                      override.returns(
                        {text: String, type: Symbol}
                      )
                    end
                    def to_hash
                    end

                  end

                  sig {
                    override.returns(
                      T::Array[
                        OpenAI::Beta::Agents::SessionCreateParams::Input::UnionMember1::Assistant::Content::Variants
                      ]
                    )
                  }
                  def self.variants
                  end

                  InputTextPartsArray = T.let(
                    OpenAI::Internal::Type::ArrayOf[
                      OpenAI::Beta::Agents::SessionCreateParams::Input::UnionMember1::Assistant::Content::InputTextPart
                    ],
                    OpenAI::Internal::Type::Converter
                  )

                  OutputTextPartsArray = T.let(
                    OpenAI::Internal::Type::ArrayOf[
                      OpenAI::Beta::Agents::SessionCreateParams::Input::UnionMember1::Assistant::Content::OutputTextPart
                    ],
                    OpenAI::Internal::Type::Converter
                  )

                end

                # The phase of an assistant message.
                module Phase
                  extend OpenAI::Internal::Type::Enum

                  TaggedSymbol = T.type_alias {
                    T.all(Symbol, OpenAI::Beta::Agents::SessionCreateParams::Input::UnionMember1::Assistant::Phase)
                  }
                  OrSymbol = T.type_alias { T.any(Symbol, String) }

                  # Commentary produced while the agent works.
                  COMMENTARY = T.let(
                    :commentary,
                    OpenAI::Beta::Agents::SessionCreateParams::Input::UnionMember1::Assistant::Phase::TaggedSymbol
                  )

                  # The agent's final answer.
                  FINAL_ANSWER = T.let(
                    :final_answer,
                    OpenAI::Beta::Agents::SessionCreateParams::Input::UnionMember1::Assistant::Phase::TaggedSymbol
                  )

                  sig {
                    override.returns(
                      T::Array[
                        OpenAI::Beta::Agents::SessionCreateParams::Input::UnionMember1::Assistant::Phase::TaggedSymbol
                      ]
                    )
                  }
                  def self.values
                  end
                end

                # The type of a message item.
                module Type
                  extend OpenAI::Internal::Type::Enum

                  TaggedSymbol = T.type_alias {
                    T.all(Symbol, OpenAI::Beta::Agents::SessionCreateParams::Input::UnionMember1::Assistant::Type)
                  }
                  OrSymbol = T.type_alias { T.any(Symbol, String) }

                  MESSAGE = T.let(
                    :message,
                    OpenAI::Beta::Agents::SessionCreateParams::Input::UnionMember1::Assistant::Type::TaggedSymbol
                  )

                  sig {
                    override.returns(
                      T::Array[
                        OpenAI::Beta::Agents::SessionCreateParams::Input::UnionMember1::Assistant::Type::TaggedSymbol
                      ]
                    )
                  }
                  def self.values
                  end
                end
              end

              class FunctionCall < OpenAI::Internal::Type::BaseModel
                OrHash = T.type_alias do
                  T.any(
                    OpenAI::Beta::Agents::SessionCreateParams::Input::UnionMember1::FunctionCall,
                    OpenAI::Internal::AnyHash
                  )
                end

                sig { returns(String) }
                attr_accessor :arguments

                sig { returns(String) }
                attr_accessor :call_id

                sig { returns(String) }
                attr_accessor :name

                # The type of the object. Always `function_call`.
                sig { returns(Symbol) }
                attr_accessor :type

                # A historical call. If a result is supplied, it must follow the call and use its
                # ID.
                sig do
                  params(

                    arguments: String,

                    call_id: String,

                    name: String,

                    type: Symbol
                  )
                    .returns(T.attached_class)
                end
                def self.new(

                  arguments:,

                  call_id:,

                  name:,

                  # The type of the object. Always `function_call`.

                  type: :function_call
                )
                end

                sig do
                  override.returns(
                    {arguments: String, call_id: String, name: String, type: Symbol}
                  )
                end
                def to_hash
                end

              end

              class FunctionCallOutput < OpenAI::Internal::Type::BaseModel
                OrHash = T.type_alias do
                  T.any(
                    OpenAI::Beta::Agents::SessionCreateParams::Input::UnionMember1::FunctionCallOutput,
                    OpenAI::Internal::AnyHash
                  )
                end

                sig { returns(String) }
                attr_accessor :call_id

                sig { returns(String) }
                attr_accessor :output

                # The type of the object. Always `function_call_output`.
                sig { returns(Symbol) }
                attr_accessor :type

                sig do
                  params(

                    call_id: String,

                    output: String,

                    type: Symbol
                  )
                    .returns(T.attached_class)
                end
                def self.new(

                  call_id:,

                  output:,

                  # The type of the object. Always `function_call_output`.

                  type: :function_call_output
                )
                end

                sig do
                  override.returns(
                    {call_id: String, output: String, type: Symbol}
                  )
                end
                def to_hash
                end

              end

              sig {
                override.returns(T::Array[OpenAI::Beta::Agents::SessionCreateParams::Input::UnionMember1::Variants])
              }
              def self.variants
              end

            end

            sig { override.returns(T::Array[OpenAI::Beta::Agents::SessionCreateParams::Input::Variants]) }
            def self.variants
            end

            UnionMember1Array = T.let(
              OpenAI::Internal::Type::ArrayOf[union: OpenAI::Beta::Agents::SessionCreateParams::Input::UnionMember1],
              OpenAI::Internal::Type::Converter
            )

          end

          class PromptCacheOptions < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Beta::Agents::SessionCreateParams::PromptCacheOptions,
                OpenAI::Internal::AnyHash
              )
            end

            # Minimum lifetime for new prompt cache entries. Defaults to 30 minutes.
            sig { returns(T.nilable(OpenAI::Beta::Agents::SessionCreateParams::PromptCacheOptions::Ttl::OrSymbol)) }
            attr_reader :ttl

            sig { params(ttl: OpenAI::Beta::Agents::SessionCreateParams::PromptCacheOptions::Ttl::OrSymbol).void }
            attr_writer :ttl

            # Default prompt cache lifetime for turns in this session. Omit to use the model
            # default.
            sig do
              params(

                ttl: OpenAI::Beta::Agents::SessionCreateParams::PromptCacheOptions::Ttl::OrSymbol
              )
                .returns(T.attached_class)
            end
            def self.new(

              # Minimum lifetime for new prompt cache entries. Defaults to 30 minutes.

              ttl: nil
            )
            end

            sig do
              override.returns(
                {ttl: OpenAI::Beta::Agents::SessionCreateParams::PromptCacheOptions::Ttl::OrSymbol}
              )
            end
            def to_hash
            end

            # Minimum lifetime for new prompt cache entries. Defaults to 30 minutes.
            module Ttl
              extend OpenAI::Internal::Type::Enum

              TaggedSymbol = T.type_alias {
                T.all(Symbol, OpenAI::Beta::Agents::SessionCreateParams::PromptCacheOptions::Ttl)
              }
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              TTL_30M = T.let(:"30m", OpenAI::Beta::Agents::SessionCreateParams::PromptCacheOptions::Ttl::TaggedSymbol)
              TTL_12H = T.let(:"12h", OpenAI::Beta::Agents::SessionCreateParams::PromptCacheOptions::Ttl::TaggedSymbol)

              sig {
                override.returns(
                  T::Array[OpenAI::Beta::Agents::SessionCreateParams::PromptCacheOptions::Ttl::TaggedSymbol]
                )
              }
              def self.values
              end
            end
          end

          # Action review mode. Omit to use none.
          module Review
            extend OpenAI::Internal::Type::Enum

            TaggedSymbol = T.type_alias { T.all(Symbol, OpenAI::Beta::Agents::SessionCreateParams::Review) }
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            # Keep the existing execution behavior without automatic action review.
            NONE = T.let(:none, OpenAI::Beta::Agents::SessionCreateParams::Review::TaggedSymbol)

            # Review eligible actions automatically. Deny manual approval fallbacks.
            AUTO_REVIEW = T.let(:auto_review, OpenAI::Beta::Agents::SessionCreateParams::Review::TaggedSymbol)

            sig { override.returns(T::Array[OpenAI::Beta::Agents::SessionCreateParams::Review::TaggedSymbol]) }
            def self.values
            end
          end

          class SpendControl < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Beta::Agents::SessionCreateParams::SpendControl,
                OpenAI::Internal::AnyHash
              )
            end

            # Positive USD cents, or null to remove the limit.
            sig { returns(T.nilable(Integer)) }
            attr_accessor :limit

            # Optional spending limit in USD cents. Omission or null creates an unlimited
            # session.
            sig do
              params(

                limit: T.nilable(Integer)
              )
                .returns(T.attached_class)
            end
            def self.new(

              # Positive USD cents, or null to remove the limit.

              limit:
            )
            end

            sig do
              override.returns(
                {limit: T.nilable(Integer)}
              )
            end
            def to_hash
            end

          end

          class StreamOptions < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Beta::Agents::SessionCreateParams::StreamOptions,
                OpenAI::Internal::AnyHash
              )
            end

            # Whether to include obfuscation padding in events on this connection. Defaults to
            # `true`.
            sig { returns(T.nilable(T::Boolean)) }
            attr_reader :include_obfuscation

            sig { params(include_obfuscation: T::Boolean).void }
            attr_writer :include_obfuscation

            # Options for the event stream. Only allowed when `stream` is `true`.
            sig do
              params(

                include_obfuscation: T::Boolean
              )
                .returns(T.attached_class)
            end
            def self.new(

              # Whether to include obfuscation padding in events on this connection. Defaults to
              # `true`.

              include_obfuscation: nil
            )
            end

            sig do
              override.returns(
                {include_obfuscation: T::Boolean}
              )
            end
            def to_hash
            end

          end

        end

      end

    end

  end
end
