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

          # An inline execution environment or a reference to an environment template.
          sig {
            returns(
              T.any(
                OpenAI::Beta::EnvironmentParam::None,
                OpenAI::Beta::EnvironmentParam::OpenAIHosted,
                OpenAI::Beta::EnvironmentParam::SelfHosted
              )
            )
          }
          attr_accessor :environment

          # Cyber access program for all turns in this session. Omit to use the model
          # default.
          sig { returns(T.nilable(OpenAI::Beta::Agents::SessionCreateParams::AccessPrograms)) }
          attr_reader :access_programs

          sig { params(access_programs: OpenAI::Beta::Agents::SessionCreateParams::AccessPrograms::OrHash).void }
          attr_writer :access_programs

          # Agent configuration. With `agent_id`, supplied fields override the saved agent
          # for this session. Without `agent_id`, `model` is required.
          sig { returns(T.nilable(OpenAI::Beta::Agents::SessionCreateParams::Agent)) }
          attr_reader :agent

          sig { params(agent: OpenAI::Beta::Agents::SessionCreateParams::Agent::OrHash).void }
          attr_writer :agent

          # The ID of a saved reusable agent. Omit `agent` to use its configuration
          # unchanged.
          sig { returns(T.nilable(String)) }
          attr_reader :agent_id

          sig { params(agent_id: String).void }
          attr_writer :agent_id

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

              environment: T.any(
                OpenAI::Beta::EnvironmentParam::None::OrHash,
                OpenAI::Beta::EnvironmentParam::OpenAIHosted::OrHash,
                OpenAI::Beta::EnvironmentParam::SelfHosted::OrHash
              ),

              access_programs: OpenAI::Beta::Agents::SessionCreateParams::AccessPrograms::OrHash,

              agent: OpenAI::Beta::Agents::SessionCreateParams::Agent::OrHash,

              agent_id: String,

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

            # An inline execution environment or a reference to an environment template.
            environment:,

            # Cyber access program for all turns in this session. Omit to use the model
            # default.
            access_programs: nil,

            # Agent configuration. With `agent_id`, supplied fields override the saved agent
            # for this session. Without `agent_id`, `model` is required.
            agent: nil,

            # The ID of a saved reusable agent. Omit `agent` to use its configuration
            # unchanged.
            agent_id: nil,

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
                environment: T.any(
                  OpenAI::Beta::EnvironmentParam::None,
                  OpenAI::Beta::EnvironmentParam::OpenAIHosted,
                  OpenAI::Beta::EnvironmentParam::SelfHosted
                ),
                access_programs: OpenAI::Beta::Agents::SessionCreateParams::AccessPrograms,
                agent: OpenAI::Beta::Agents::SessionCreateParams::Agent,
                agent_id: String,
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

            # Context compaction settings.
            sig { returns(T.nilable(OpenAI::Beta::Agents::SessionCreateParams::Agent::Compaction)) }
            attr_reader :compaction

            sig {
              params(compaction: T.nilable(OpenAI::Beta::Agents::SessionCreateParams::Agent::Compaction::OrHash)).void
            }
            attr_writer :compaction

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

            # The model to use for the agent. The requested model name is preserved.
            sig { returns(T.nilable(String)) }
            attr_reader :model

            sig { params(model: String).void }
            attr_writer :model

            # Configuration for creating and coordinating subagents.
            sig { returns(T.nilable(OpenAI::Beta::MultiAgentConfigParam)) }
            attr_reader :multi_agent

            sig { params(multi_agent: T.nilable(OpenAI::Beta::MultiAgentConfigParam::OrHash)).void }
            attr_writer :multi_agent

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

            # Agent configuration. With `agent_id`, supplied fields override the saved agent
            # for this session. Without `agent_id`, `model` is required.
            sig do
              params(

                compaction: T.nilable(OpenAI::Beta::Agents::SessionCreateParams::Agent::Compaction::OrHash),

                experimental: OpenAI::Beta::Agents::SessionCreateParams::Agent::Experimental::OrHash,

                instructions: T.nilable(String),

                model: String,

                multi_agent: T.nilable(OpenAI::Beta::MultiAgentConfigParam::OrHash),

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
                )
              )
                .returns(T.attached_class)
            end
            def self.new(

              # Context compaction settings.
              compaction: nil,

              # Experimental settings to merge by key. Omitted settings keep their current
              # values.
              experimental: nil,

              # Additional instructions appended to the agent's default base instructions. Omit
              # to leave unchanged.
              instructions: nil,

              # The model to use for the agent. The requested model name is preserved.
              model: nil,

              # Configuration for creating and coordinating subagents.
              multi_agent: nil,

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

              tools: nil
            )
            end

            sig do
              override.returns(
                {
                  compaction: T.nilable(OpenAI::Beta::Agents::SessionCreateParams::Agent::Compaction),
                  experimental: OpenAI::Beta::Agents::SessionCreateParams::Agent::Experimental,
                  instructions: T.nilable(String),
                  model: String,
                  multi_agent: T.nilable(OpenAI::Beta::MultiAgentConfigParam),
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
                  )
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

            Variants = T.type_alias { T.any(String, T::Array[OpenAI::Beta::AgentSessionInputMessageParam]) }

            sig { override.returns(T::Array[OpenAI::Beta::Agents::SessionCreateParams::Input::Variants]) }
            def self.variants
            end

            AgentSessionInputMessageParamArray = T.let(
              OpenAI::Internal::Type::ArrayOf[OpenAI::Beta::AgentSessionInputMessageParam],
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
