# frozen_string_literal: true

module OpenAI
  module Models
    module Beta
      module Agents
        # @see OpenAI::Resources::Beta::Agents::Sessions#create
        #
        # @see OpenAI::Resources::Beta::Agents::Sessions#create_streaming
        class SessionCreateParams < OpenAI::Internal::Type::BaseModel
          extend OpenAI::Internal::Type::RequestParameters::Converter
          include OpenAI::Internal::Type::RequestParameters

          # @!attribute environment
          #   An inline execution environment or a reference to an environment template.
          #
          #   @return [OpenAI::Models::Beta::EnvironmentParam::None, OpenAI::Models::Beta::EnvironmentParam::OpenAIHosted, OpenAI::Models::Beta::EnvironmentParam::SelfHosted]
          required :environment, union: -> { OpenAI::Beta::EnvironmentParam }

          # @!attribute access_programs
          #   Cyber access program for all turns in this session. Omit to use the model
          #   default.
          #
          #   @return [OpenAI::Models::Beta::Agents::SessionCreateParams::AccessPrograms, nil]
          optional :access_programs, -> { OpenAI::Beta::Agents::SessionCreateParams::AccessPrograms }

          # @!attribute agent
          #   Agent configuration. With `agent_id`, supplied fields override the saved agent
          #   for this session. Without `agent_id`, `model` is required.
          #
          #   @return [OpenAI::Models::Beta::Agents::SessionCreateParams::Agent, nil]
          optional :agent, -> { OpenAI::Beta::Agents::SessionCreateParams::Agent }

          # @!attribute agent_id
          #   The ID of a saved reusable agent. Omit `agent` to use its configuration
          #   unchanged.
          #
          #   @return [String, nil]
          optional :agent_id, String

          # @!attribute events
          #   Initial events may contain a set_outcome command, a message, or both in that
          #   order. Supply a message in either input or events, never both.
          #
          #   @return [Array<OpenAI::Models::Beta::AgentSessionInputParam::AgentSessionInputSetOutcome, OpenAI::Models::Beta::AgentSessionInputParam::AgentSessionInputClearOutcome, OpenAI::Models::Beta::AgentSessionInputParam::AgentSessionInputMcpApprovalRequestResult, OpenAI::Models::Beta::AgentSessionInputParam::AgentSessionInputComputerUseApprovalRequestResult, OpenAI::Models::Beta::AgentSessionInputParam::AgentSessionInputMessage, OpenAI::Models::Beta::AgentSessionInputParam::AgentSessionInputCancel, OpenAI::Models::Beta::AgentSessionInputParam::AgentSessionInputToolResult>, nil]
          optional(
            :events,
            -> { OpenAI::Internal::Type::ArrayOf[union: OpenAI::Beta::AgentSessionInputParam] },
            nil?: true
          )

          # @!attribute expires_after
          #   Inactivity timeout. Send null to disable expiration. If session expiration is
          #   unavailable, omit this field. Even null is rejected.
          #
          #   @return [OpenAI::Models::Beta::AgentSessionExpirationParam, nil]
          optional :expires_after, -> { OpenAI::Beta::AgentSessionExpirationParam }, nil?: true

          # @!attribute input
          #   Initial input to submit when the session is created. A string is shorthand for a
          #   single user message. Required when `environment.type` is `none`, or when
          #   `stream` is `true` for an environment that is not `self_hosted`; optional for
          #   self-hosted and non-streaming execution environments.
          #
          #   @return [String, Array<OpenAI::Models::Beta::AgentSessionInputMessageParam>, nil]
          optional :input, union: -> { OpenAI::Beta::Agents::SessionCreateParams::Input }, nil?: true

          # @!attribute metadata
          #   Up to 16 string key-value pairs, with keys up to 64 and values up to 512
          #   characters. Omission or null defaults to an empty map.
          #
          #   @return [Hash{Symbol=>String}, nil]
          optional :metadata, OpenAI::Internal::Type::HashOf[String], nil?: true

          # @!attribute prompt_cache_options
          #   Default prompt cache lifetime for turns in this session. Omit to use the model
          #   default.
          #
          #   @return [OpenAI::Models::Beta::Agents::SessionCreateParams::PromptCacheOptions, nil]
          optional(
            :prompt_cache_options,
            -> { OpenAI::Beta::Agents::SessionCreateParams::PromptCacheOptions },
            nil?: true
          )

          # @!attribute review
          #   Action review mode. Omit to use none.
          #
          #   @return [Symbol, OpenAI::Models::Beta::Agents::SessionCreateParams::Review, nil]
          optional :review, enum: -> { OpenAI::Beta::Agents::SessionCreateParams::Review }

          # @!attribute spend_control
          #   Optional spending limit in USD cents. Omission or null creates an unlimited
          #   session.
          #
          #   @return [OpenAI::Models::Beta::Agents::SessionCreateParams::SpendControl, nil]
          optional(
            :spend_control,
            -> {
              OpenAI::Beta::Agents::SessionCreateParams::SpendControl
            },
            nil?: true
          )

          # @!attribute stream_options
          #   Options for the event stream. Only allowed when `stream` is `true`.
          #
          #   @return [OpenAI::Models::Beta::Agents::SessionCreateParams::StreamOptions, nil]
          optional :stream_options, -> { OpenAI::Beta::Agents::SessionCreateParams::StreamOptions }

          # @!attribute vault_ids
          #   The IDs of vaults made available to the session.
          #
          #   @return [Array<String>, nil]
          optional :vault_ids, OpenAI::Internal::Type::ArrayOf[String], nil?: true

          # @!method initialize(environment:, access_programs: nil, agent: nil, agent_id: nil, events: nil, expires_after: nil, input: nil, metadata: nil, prompt_cache_options: nil, review: nil, spend_control: nil, stream_options: nil, vault_ids: nil, request_options: {})
          #   @param environment [OpenAI::Models::Beta::EnvironmentParam::None, OpenAI::Models::Beta::EnvironmentParam::OpenAIHosted, OpenAI::Models::Beta::EnvironmentParam::SelfHosted]
          #     An inline execution environment or a reference to an environment template.
          #
          #   @param access_programs [OpenAI::Models::Beta::Agents::SessionCreateParams::AccessPrograms]
          #     Cyber access program for all turns in this session. Omit to use the model
          #     default.
          #
          #   @param agent [OpenAI::Models::Beta::Agents::SessionCreateParams::Agent]
          #     Agent configuration. With `agent_id`, supplied fields override the saved agent
          #     for this session. Without `agent_id`, `model` is required.
          #
          #   @param agent_id [String]
          #     The ID of a saved reusable agent. Omit `agent` to use its configuration
          #     unchanged.
          #
          #   @param events [Array<OpenAI::Models::Beta::AgentSessionInputParam::AgentSessionInputSetOutcome, OpenAI::Models::Beta::AgentSessionInputParam::AgentSessionInputClearOutcome, OpenAI::Models::Beta::AgentSessionInputParam::AgentSessionInputMcpApprovalRequestResult, OpenAI::Models::Beta::AgentSessionInputParam::AgentSessionInputComputerUseApprovalRequestResult, OpenAI::Models::Beta::AgentSessionInputParam::AgentSessionInputMessage, OpenAI::Models::Beta::AgentSessionInputParam::AgentSessionInputCancel, OpenAI::Models::Beta::AgentSessionInputParam::AgentSessionInputToolResult>, nil]
          #     Initial events may contain a set_outcome command, a message, or both in that
          #     order. Supply a message in either input or events, never both.
          #
          #   @param expires_after [OpenAI::Models::Beta::AgentSessionExpirationParam, nil]
          #     Inactivity timeout. Send null to disable expiration. If session expiration is
          #     unavailable, omit this field. Even null is rejected.
          #
          #   @param input [String, Array<OpenAI::Models::Beta::AgentSessionInputMessageParam>, nil]
          #     Initial input to submit when the session is created. A string is shorthand for a
          #     single user message. Required when `environment.type` is `none`, or when
          #     `stream` is `true` for an environment that is not `self_hosted`; optional for
          #     self-hosted and non-streaming execution environments.
          #
          #   @param metadata [Hash{Symbol=>String}, nil]
          #     Up to 16 string key-value pairs, with keys up to 64 and values up to 512
          #     characters. Omission or null defaults to an empty map.
          #
          #   @param prompt_cache_options [OpenAI::Models::Beta::Agents::SessionCreateParams::PromptCacheOptions, nil]
          #     Default prompt cache lifetime for turns in this session. Omit to use the model
          #     default.
          #
          #   @param review [Symbol, OpenAI::Models::Beta::Agents::SessionCreateParams::Review]
          #     Action review mode. Omit to use none.
          #
          #   @param spend_control [OpenAI::Models::Beta::Agents::SessionCreateParams::SpendControl, nil]
          #     Optional spending limit in USD cents. Omission or null creates an unlimited
          #     session.
          #
          #   @param stream_options [OpenAI::Models::Beta::Agents::SessionCreateParams::StreamOptions]
          #     Options for the event stream. Only allowed when `stream` is `true`.
          #
          #   @param vault_ids [Array<String>, nil]
          #     The IDs of vaults made available to the session.
          #
          #   @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}]

          class AccessPrograms < OpenAI::Internal::Type::BaseModel
            # @!attribute cyber
            #   Selects a cyber access program compatible with the model. Daybreak requires
            #   access to the selected tier. Omit to use the model default.
            #
            #   @return [Symbol, OpenAI::Models::Beta::Agents::SessionCreateParams::AccessPrograms::Cyber, nil]
            optional :cyber, enum: -> { OpenAI::Beta::Agents::SessionCreateParams::AccessPrograms::Cyber }

            # @!method initialize(cyber: nil)
            #   Cyber access program for all turns in this session. Omit to use the model
            #   default.
            #
            #   @param cyber [Symbol, OpenAI::Models::Beta::Agents::SessionCreateParams::AccessPrograms::Cyber]
            #     Selects a cyber access program compatible with the model. Daybreak requires
            #     access to the selected tier. Omit to use the model default.

            # Selects a cyber access program compatible with the model. Daybreak requires
            # access to the selected tier. Omit to use the model default.
            #
            # @see OpenAI::Models::Beta::Agents::SessionCreateParams::AccessPrograms#cyber
            module Cyber
              extend OpenAI::Internal::Type::Enum

              STANDARD = :standard
              DAYBREAK_BLUE = :daybreak_blue
              DAYBREAK_RED = :daybreak_red

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          class Agent < OpenAI::Internal::Type::BaseModel
            # @!attribute compaction
            #   Context compaction settings.
            #
            #   @return [OpenAI::Models::Beta::Agents::SessionCreateParams::Agent::Compaction, nil]
            optional(
              :compaction,
              -> {
                OpenAI::Beta::Agents::SessionCreateParams::Agent::Compaction
              },
              nil?: true
            )

            # @!attribute experimental
            #   Experimental settings to merge by key. Omitted settings keep their current
            #   values.
            #
            #   @return [OpenAI::Models::Beta::Agents::SessionCreateParams::Agent::Experimental, nil]
            optional :experimental, -> { OpenAI::Beta::Agents::SessionCreateParams::Agent::Experimental }

            # @!attribute instructions
            #   Additional instructions appended to the agent's default base instructions. Omit
            #   to leave unchanged.
            #
            #   @return [String, nil]
            optional :instructions, String, nil?: true

            # @!attribute model
            #   The model to use for the agent. The requested model name is preserved.
            #
            #   @return [String, nil]
            optional :model, String

            # @!attribute multi_agent
            #   Configuration for creating and coordinating subagents.
            #
            #   @return [OpenAI::Models::Beta::MultiAgentConfigParam, nil]
            optional :multi_agent, -> { OpenAI::Beta::MultiAgentConfigParam }, nil?: true

            # @!attribute reasoning
            #   Configuration for model reasoning. Omit to keep the current settings; pass
            #   `null` to reset to the model's default effort.
            #
            #   @return [OpenAI::Models::Beta::AgentReasoningParam, nil]
            optional :reasoning, -> { OpenAI::Beta::AgentReasoningParam }, nil?: true

            # @!attribute service_tier
            #   The service tier used for model requests.
            #
            #   @return [Symbol, OpenAI::Models::Beta::Agents::SessionCreateParams::Agent::ServiceTier, nil]
            optional(
              :service_tier,
              enum: -> { OpenAI::Beta::Agents::SessionCreateParams::Agent::ServiceTier },
              nil?: true
            )

            # @!attribute text
            #   Configuration for text generated by the agent.
            #
            #   @return [OpenAI::Models::Beta::AgentTextParam, nil]
            optional :text, -> { OpenAI::Beta::AgentTextParam }, nil?: true

            # @!attribute tools
            #   Tools available to the agent. Omit to inherit, or pass null to clear them. The
            #   resolved tool list must fit within 8 MiB (8,388,608 bytes) of compact UTF-8
            #   JSON.
            #
            #   @return [Array<OpenAI::Models::Beta::AgentToolParam::Function, OpenAI::Models::Beta::AgentToolParam::ToolSearch, OpenAI::Models::Beta::AgentToolParam::ProgrammaticToolCalling, OpenAI::Models::Beta::AgentToolParam::Mcp, OpenAI::Models::Beta::AgentToolParam::WebSearch, OpenAI::Models::Beta::AgentToolParam::ComputerUse, OpenAI::Models::Beta::AgentToolParam::Automations, OpenAI::Models::Beta::AgentToolParam::Memory, OpenAI::Models::Beta::AgentToolParam::History>, nil]
            optional(
              :tools,
              -> {
                OpenAI::Internal::Type::ArrayOf[union: OpenAI::Beta::AgentToolParam]
              },
              nil?: true
            )

            # @!method initialize(compaction: nil, experimental: nil, instructions: nil, model: nil, multi_agent: nil, reasoning: nil, service_tier: nil, text: nil, tools: nil)
            #   Agent configuration. With `agent_id`, supplied fields override the saved agent
            #   for this session. Without `agent_id`, `model` is required.
            #
            #   @param compaction [OpenAI::Models::Beta::Agents::SessionCreateParams::Agent::Compaction, nil]
            #     Context compaction settings.
            #
            #   @param experimental [OpenAI::Models::Beta::Agents::SessionCreateParams::Agent::Experimental]
            #     Experimental settings to merge by key. Omitted settings keep their current
            #     values.
            #
            #   @param instructions [String, nil]
            #     Additional instructions appended to the agent's default base instructions. Omit
            #     to leave unchanged.
            #
            #   @param model [String]
            #     The model to use for the agent. The requested model name is preserved.
            #
            #   @param multi_agent [OpenAI::Models::Beta::MultiAgentConfigParam, nil]
            #     Configuration for creating and coordinating subagents.
            #
            #   @param reasoning [OpenAI::Models::Beta::AgentReasoningParam, nil]
            #     Configuration for model reasoning. Omit to keep the current settings; pass
            #     `null` to reset to the model's default effort.
            #
            #   @param service_tier [Symbol, OpenAI::Models::Beta::Agents::SessionCreateParams::Agent::ServiceTier, nil]
            #     The service tier used for model requests.
            #
            #   @param text [OpenAI::Models::Beta::AgentTextParam, nil]
            #     Configuration for text generated by the agent.
            #
            #   @param tools [Array<OpenAI::Models::Beta::AgentToolParam::Function, OpenAI::Models::Beta::AgentToolParam::ToolSearch, OpenAI::Models::Beta::AgentToolParam::ProgrammaticToolCalling, OpenAI::Models::Beta::AgentToolParam::Mcp, OpenAI::Models::Beta::AgentToolParam::WebSearch, OpenAI::Models::Beta::AgentToolParam::ComputerUse, OpenAI::Models::Beta::AgentToolParam::Automations, OpenAI::Models::Beta::AgentToolParam::Memory, OpenAI::Models::Beta::AgentToolParam::History>, nil]
            #     Tools available to the agent. Omit to inherit, or pass null to clear them. The
            #     resolved tool list must fit within 8 MiB (8,388,608 bytes) of compact UTF-8
            #     JSON.

            # @see OpenAI::Models::Beta::Agents::SessionCreateParams::Agent#compaction
            class Compaction < OpenAI::Internal::Type::BaseModel
              # @!attribute async
              #   Accepted for compatibility and ignored. Context compaction is always blocking.
              #
              #   @return [Boolean, nil]
              optional :async, OpenAI::Internal::Type::Boolean, nil?: true

              # @!method initialize(async: nil)
              #   Context compaction settings.
              #
              #   @param async [Boolean, nil]
              #     Accepted for compatibility and ignored. Context compaction is always blocking.
            end

            # @see OpenAI::Models::Beta::Agents::SessionCreateParams::Agent#experimental
            class Experimental < OpenAI::Internal::Type::BaseModel
              # @!attribute time_awareness
              #   Whether to give the model periodic current-time reminders. Omit to keep the
              #   current setting.
              #
              #   @return [Boolean, nil]
              optional :time_awareness, OpenAI::Internal::Type::Boolean

              # @!method initialize(time_awareness: nil)
              #   Experimental settings to merge by key. Omitted settings keep their current
              #   values.
              #
              #   @param time_awareness [Boolean]
              #     Whether to give the model periodic current-time reminders. Omit to keep the
              #     current setting.
            end

            # The service tier used for model requests.
            #
            # @see OpenAI::Models::Beta::Agents::SessionCreateParams::Agent#service_tier
            module ServiceTier
              extend OpenAI::Internal::Type::Enum

              # Selects the service tier automatically.
              AUTO = :auto

              # Uses the default service tier.
              DEFAULT = :default

              # Uses the flex service tier.
              FLEX = :flex

              # Uses the priority service tier.
              PRIORITY = :priority

              # Uses the fast service tier.
              FAST = :fast

              # Uses the ultrafast service tier.
              ULTRAFAST = :ultrafast

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          # Initial input to submit when the session is created. A string is shorthand for a
          # single user message. Required when `environment.type` is `none`, or when
          # `stream` is `true` for an environment that is not `self_hosted`; optional for
          # self-hosted and non-streaming execution environments.
          module Input
            extend OpenAI::Internal::Type::Union

            variant String

            variant -> { OpenAI::Models::Beta::Agents::SessionCreateParams::Input::AgentSessionInputMessageParamArray }

            # @!method self.variants
            #   @return [Array(String, Array<OpenAI::Models::Beta::AgentSessionInputMessageParam>)]

            # @type [OpenAI::Internal::Type::Converter]
            AgentSessionInputMessageParamArray = OpenAI::Internal::Type::ArrayOf[
              -> { OpenAI::Beta::AgentSessionInputMessageParam }
            ]
          end

          class PromptCacheOptions < OpenAI::Internal::Type::BaseModel
            # @!attribute ttl
            #   Minimum lifetime for new prompt cache entries. Defaults to 30 minutes.
            #
            #   @return [Symbol, OpenAI::Models::Beta::Agents::SessionCreateParams::PromptCacheOptions::Ttl, nil]
            optional :ttl, enum: -> { OpenAI::Beta::Agents::SessionCreateParams::PromptCacheOptions::Ttl }

            # @!method initialize(ttl: nil)
            #   Default prompt cache lifetime for turns in this session. Omit to use the model
            #   default.
            #
            #   @param ttl [Symbol, OpenAI::Models::Beta::Agents::SessionCreateParams::PromptCacheOptions::Ttl]
            #     Minimum lifetime for new prompt cache entries. Defaults to 30 minutes.

            # Minimum lifetime for new prompt cache entries. Defaults to 30 minutes.
            #
            # @see OpenAI::Models::Beta::Agents::SessionCreateParams::PromptCacheOptions#ttl
            module Ttl
              extend OpenAI::Internal::Type::Enum

              TTL_30M = :"30m"
              TTL_12H = :"12h"

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          # Action review mode. Omit to use none.
          module Review
            extend OpenAI::Internal::Type::Enum

            # Keep the existing execution behavior without automatic action review.
            NONE = :none

            # Review eligible actions automatically. Deny manual approval fallbacks.
            AUTO_REVIEW = :auto_review

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          class SpendControl < OpenAI::Internal::Type::BaseModel
            # @!attribute limit
            #   Positive USD cents, or null to remove the limit.
            #
            #   @return [Integer, nil]
            required :limit, Integer, nil?: true

            # @!method initialize(limit:)
            #   Optional spending limit in USD cents. Omission or null creates an unlimited
            #   session.
            #
            #   @param limit [Integer, nil]
            #     Positive USD cents, or null to remove the limit.
          end

          class StreamOptions < OpenAI::Internal::Type::BaseModel
            # @!attribute include_obfuscation
            #   Whether to include obfuscation padding in events on this connection. Defaults to
            #   `true`.
            #
            #   @return [Boolean, nil]
            optional :include_obfuscation, OpenAI::Internal::Type::Boolean

            # @!method initialize(include_obfuscation: nil)
            #   Options for the event stream. Only allowed when `stream` is `true`.
            #
            #   @param include_obfuscation [Boolean]
            #     Whether to include obfuscation padding in events on this connection. Defaults to
            #     `true`.
          end
        end
      end
    end
  end
end
