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

          # @!attribute access_programs
          #   Cyber access program for all turns in this session. Omit to use the model
          #   default.
          #
          #   @return [OpenAI::Models::Beta::Agents::SessionCreateParams::AccessPrograms, nil]
          optional :access_programs, -> { OpenAI::Beta::Agents::SessionCreateParams::AccessPrograms }

          # @!attribute agent
          #   Pass an inline agent with a model, overrides alongside `agent_id`, or an edited
          #   agent returned by GET. Changes apply only to this session.
          #
          #   @return [OpenAI::Models::Beta::Agents::SessionCreateParams::Agent, nil]
          optional :agent, -> { OpenAI::Beta::Agents::SessionCreateParams::Agent }

          # @!attribute agent_id
          #   The ID of an agent saved in your project or published by OpenAI. Omit `agent` to
          #   use its settings unchanged.
          #
          #   @return [String, nil]
          optional :agent_id, String

          # @!attribute environment
          #   An execution environment or template for this session. Omit to use the agent's
          #   default environment. When overriding that default inline with the same type,
          #   omitted or null fields keep their saved values. Each supplied value replaces the
          #   whole field. Supply at most one of `environment` and
          #   `agent.default_environment`.
          #
          #   @return [OpenAI::Models::Beta::EnvironmentParam::None, OpenAI::Models::Beta::EnvironmentParam::OpenAIHosted, OpenAI::Models::Beta::EnvironmentParam::SelfHosted, nil]
          optional :environment, union: -> { OpenAI::Beta::EnvironmentParam }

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
          #   @return [String, Array<OpenAI::Models::Beta::AgentSessionInputMessageParam, OpenAI::Models::Beta::Agents::SessionCreateParams::Input::UnionMember1::User, OpenAI::Models::Beta::Agents::SessionCreateParams::Input::UnionMember1::Developer, OpenAI::Models::Beta::Agents::SessionCreateParams::Input::UnionMember1::Assistant, OpenAI::Models::Beta::Agents::SessionCreateParams::Input::UnionMember1::FunctionCall, OpenAI::Models::Beta::Agents::SessionCreateParams::Input::UnionMember1::FunctionCallOutput>, nil]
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

          # @!method initialize(access_programs: nil, agent: nil, agent_id: nil, environment: nil, events: nil, expires_after: nil, input: nil, metadata: nil, prompt_cache_options: nil, review: nil, spend_control: nil, stream_options: nil, vault_ids: nil, request_options: {})
          #   @param access_programs [OpenAI::Models::Beta::Agents::SessionCreateParams::AccessPrograms]
          #     Cyber access program for all turns in this session. Omit to use the model
          #     default.
          #
          #   @param agent [OpenAI::Models::Beta::Agents::SessionCreateParams::Agent]
          #     Pass an inline agent with a model, overrides alongside `agent_id`, or an edited
          #     agent returned by GET. Changes apply only to this session.
          #
          #   @param agent_id [String]
          #     The ID of an agent saved in your project or published by OpenAI. Omit `agent` to
          #     use its settings unchanged.
          #
          #   @param environment [OpenAI::Models::Beta::EnvironmentParam::None, OpenAI::Models::Beta::EnvironmentParam::OpenAIHosted, OpenAI::Models::Beta::EnvironmentParam::SelfHosted]
          #     An execution environment or template for this session. Omit to use the agent's
          #     default environment. When overriding that default inline with the same type,
          #     omitted or null fields keep their saved values. Each supplied value replaces the
          #     whole field. Supply at most one of `environment` and
          #     `agent.default_environment`.
          #
          #   @param events [Array<OpenAI::Models::Beta::AgentSessionInputParam::AgentSessionInputSetOutcome, OpenAI::Models::Beta::AgentSessionInputParam::AgentSessionInputClearOutcome, OpenAI::Models::Beta::AgentSessionInputParam::AgentSessionInputMcpApprovalRequestResult, OpenAI::Models::Beta::AgentSessionInputParam::AgentSessionInputComputerUseApprovalRequestResult, OpenAI::Models::Beta::AgentSessionInputParam::AgentSessionInputMessage, OpenAI::Models::Beta::AgentSessionInputParam::AgentSessionInputCancel, OpenAI::Models::Beta::AgentSessionInputParam::AgentSessionInputToolResult>, nil]
          #     Initial events may contain a set_outcome command, a message, or both in that
          #     order. Supply a message in either input or events, never both.
          #
          #   @param expires_after [OpenAI::Models::Beta::AgentSessionExpirationParam, nil]
          #     Inactivity timeout. Send null to disable expiration. If session expiration is
          #     unavailable, omit this field. Even null is rejected.
          #
          #   @param input [String, Array<OpenAI::Models::Beta::AgentSessionInputMessageParam, OpenAI::Models::Beta::Agents::SessionCreateParams::Input::UnionMember1::User, OpenAI::Models::Beta::Agents::SessionCreateParams::Input::UnionMember1::Developer, OpenAI::Models::Beta::Agents::SessionCreateParams::Input::UnionMember1::Assistant, OpenAI::Models::Beta::Agents::SessionCreateParams::Input::UnionMember1::FunctionCall, OpenAI::Models::Beta::Agents::SessionCreateParams::Input::UnionMember1::FunctionCallOutput>, nil]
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
            # @!attribute id
            #   The ID returned by GET. Include `object` and omit `agent_id` when using this
            #   form.
            #
            #   @return [String, nil]
            optional :id, String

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

            # @!attribute created_at
            #   Ignored when passing an agent returned by GET.
            #
            #   @return [Integer, nil]
            optional :created_at, Integer

            # @!attribute default_environment
            #   Settings for this session. Omit or pass null to use the agent's defaults. With
            #   the same environment type, omitted or null fields keep their saved values. Each
            #   supplied value replaces the whole field, including all packages or all
            #   environment variables. Changing the type replaces the whole environment.
            #
            #   @return [OpenAI::Models::Beta::Agents::SessionCreateParams::Agent::DefaultEnvironment::None, OpenAI::Models::Beta::Agents::SessionCreateParams::Agent::DefaultEnvironment::OpenAIHosted, nil]
            optional(
              :default_environment,
              union: -> { OpenAI::Beta::Agents::SessionCreateParams::Agent::DefaultEnvironment },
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

            # @!attribute metadata
            #   Agent metadata is ignored. Pass session metadata at the top level.
            #
            #   @return [Hash{Symbol=>String}, nil]
            optional :metadata, OpenAI::Internal::Type::HashOf[String]

            # @!attribute model
            #   The model to use for the agent. The requested model name is preserved.
            #
            #   @return [String, nil]
            optional :model, String

            # @!attribute multi_agent
            #   Configuration for creating and coordinating subagents.
            #
            #   @return [OpenAI::Models::Beta::MultiAgentConfigParam, OpenAI::Models::Beta::MultiAgentConfig, nil]
            optional(
              :multi_agent,
              union: -> { OpenAI::Beta::Agents::SessionCreateParams::Agent::MultiAgent },
              nil?: true
            )

            # @!attribute name
            #   Ignored when passing an agent returned by GET.
            #
            #   @return [String, nil]
            optional :name, String, nil?: true

            # @!attribute object
            #   Always `agent` when passing an agent returned by GET.
            #
            #   @return [Symbol, OpenAI::Models::Beta::Agents::SessionCreateParams::Agent::Object, nil]
            optional :object, enum: -> { OpenAI::Beta::Agents::SessionCreateParams::Agent::Object }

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

            # @!attribute updated_at
            #   Ignored when passing an agent returned by GET.
            #
            #   @return [Integer, nil]
            optional :updated_at, Integer

            # @!method initialize(id: nil, compaction: nil, created_at: nil, default_environment: nil, experimental: nil, instructions: nil, metadata: nil, model: nil, multi_agent: nil, name: nil, object: nil, reasoning: nil, service_tier: nil, text: nil, tools: nil, updated_at: nil)
            #   Pass an inline agent with a model, overrides alongside `agent_id`, or an edited
            #   agent returned by GET. Changes apply only to this session.
            #
            #   @param id [String]
            #     The ID returned by GET. Include `object` and omit `agent_id` when using this
            #     form.
            #
            #   @param compaction [OpenAI::Models::Beta::Agents::SessionCreateParams::Agent::Compaction, nil]
            #     Context compaction settings.
            #
            #   @param created_at [Integer]
            #     Ignored when passing an agent returned by GET.
            #
            #   @param default_environment [OpenAI::Models::Beta::Agents::SessionCreateParams::Agent::DefaultEnvironment::None, OpenAI::Models::Beta::Agents::SessionCreateParams::Agent::DefaultEnvironment::OpenAIHosted, nil]
            #     Settings for this session. Omit or pass null to use the agent's defaults. With
            #     the same environment type, omitted or null fields keep their saved values. Each
            #     supplied value replaces the whole field, including all packages or all
            #     environment variables. Changing the type replaces the whole environment.
            #
            #   @param experimental [OpenAI::Models::Beta::Agents::SessionCreateParams::Agent::Experimental]
            #     Experimental settings to merge by key. Omitted settings keep their current
            #     values.
            #
            #   @param instructions [String, nil]
            #     Additional instructions appended to the agent's default base instructions. Omit
            #     to leave unchanged.
            #
            #   @param metadata [Hash{Symbol=>String}]
            #     Agent metadata is ignored. Pass session metadata at the top level.
            #
            #   @param model [String]
            #     The model to use for the agent. The requested model name is preserved.
            #
            #   @param multi_agent [OpenAI::Models::Beta::MultiAgentConfigParam, OpenAI::Models::Beta::MultiAgentConfig, nil]
            #     Configuration for creating and coordinating subagents.
            #
            #   @param name [String, nil]
            #     Ignored when passing an agent returned by GET.
            #
            #   @param object [Symbol, OpenAI::Models::Beta::Agents::SessionCreateParams::Agent::Object]
            #     Always `agent` when passing an agent returned by GET.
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
            #
            #   @param updated_at [Integer]
            #     Ignored when passing an agent returned by GET.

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

            # Settings for this session. Omit or pass null to use the agent's defaults. With
            # the same environment type, omitted or null fields keep their saved values. Each
            # supplied value replaces the whole field, including all packages or all
            # environment variables. Changing the type replaces the whole environment.
            #
            # @see OpenAI::Models::Beta::Agents::SessionCreateParams::Agent#default_environment
            module DefaultEnvironment
              extend OpenAI::Internal::Type::Union

              discriminator :type

              # Run without a sandbox.
              variant :none, -> { OpenAI::Beta::Agents::SessionCreateParams::Agent::DefaultEnvironment::None }

              # Provision a new OpenAI-hosted sandbox for each session.
              variant(
                :openai_hosted,
                -> { OpenAI::Beta::Agents::SessionCreateParams::Agent::DefaultEnvironment::OpenAIHosted }
              )

              class None < OpenAI::Internal::Type::BaseModel
                # @!attribute type
                #   The type of the object. Always `none`.
                #
                #   @return [Symbol, :none]
                required :type, const: :none

                # @!method initialize(type: :none)
                #   Run without a sandbox.
                #
                #   @param type [Symbol, :none]
                #     The type of the object. Always `none`.
              end

              class OpenAIHosted < OpenAI::Internal::Type::BaseModel
                # @!attribute type
                #   The type of the object. Always `openai_hosted`.
                #
                #   @return [Symbol, :openai_hosted]
                required :type, const: :openai_hosted

                # @!attribute capability_directories
                #   Directories that contain capabilities exposed to the agent. Defaults to an empty
                #   list.
                #
                #   @return [Array<String>, nil]
                optional :capability_directories, OpenAI::Internal::Type::ArrayOf[String], nil?: true

                # @!attribute container_size
                #   The container size. Omit or pass null to inherit the saved size or use the
                #   project default.
                #
                #   @return [Symbol, OpenAI::Models::Beta::Agents::SessionCreateParams::Agent::DefaultEnvironment::OpenAIHosted::ContainerSize, nil]
                optional(
                  :container_size,
                  enum: -> {
                    OpenAI::Beta::Agents::SessionCreateParams::Agent::DefaultEnvironment::OpenAIHosted::ContainerSize
                  },
                  nil?: true
                )

                # @!attribute desktop
                #   Desktop provisioning. Omission or null inherits the template setting, or
                #   defaults to disabled.
                #
                #   @return [OpenAI::Models::Beta::Agents::SessionCreateParams::Agent::DefaultEnvironment::OpenAIHosted::Desktop, nil]
                optional(
                  :desktop,
                  -> {
                    OpenAI::Beta::Agents::SessionCreateParams::Agent::DefaultEnvironment::OpenAIHosted::Desktop
                  },
                  nil?: true
                )

                # @!attribute env
                #   Environment variables made available to the agent.
                #
                #   @return [Hash{Symbol=>String}, nil]
                optional :env, OpenAI::Internal::Type::HashOf[String], nil?: true

                # @!attribute files
                #   Files available before the agent starts. Defaults to an empty list.
                #
                #   @return [Array<OpenAI::Models::Beta::HostedEnvironmentFileParam::FileID, OpenAI::Models::Beta::HostedEnvironmentFileParam::Inline>, nil]
                optional(
                  :files,
                  -> {
                    OpenAI::Internal::Type::ArrayOf[union: OpenAI::Beta::HostedEnvironmentFileParam]
                  },
                  nil?: true
                )

                # @!attribute network
                #   Network access policy for the environment. If omitted, the API version
                #   determines whether network access is enabled or disabled.
                #
                #   @return [OpenAI::Models::Beta::Agents::SessionCreateParams::Agent::DefaultEnvironment::OpenAIHosted::Network, nil]
                optional(
                  :network,
                  -> {
                    OpenAI::Beta::Agents::SessionCreateParams::Agent::DefaultEnvironment::OpenAIHosted::Network
                  },
                  nil?: true
                )

                # @!attribute packages
                #   Packages to install in the environment. Defaults to empty package lists.
                #
                #   @return [OpenAI::Models::Beta::Agents::SessionCreateParams::Agent::DefaultEnvironment::OpenAIHosted::Packages, nil]
                optional(
                  :packages,
                  -> {
                    OpenAI::Beta::Agents::SessionCreateParams::Agent::DefaultEnvironment::OpenAIHosted::Packages
                  },
                  nil?: true
                )

                # @!attribute plugins
                #   Plugins provided as inline ZIP archives. Defaults to an empty list.
                #
                #   @return [Array<OpenAI::Models::Beta::HostedPluginParam>, nil]
                optional(
                  :plugins,
                  -> {
                    OpenAI::Internal::Type::ArrayOf[OpenAI::Beta::HostedPluginParam]
                  },
                  nil?: true
                )

                # @!attribute setup_commands
                #   Ordered, confidential setup commands. Command bodies are never returned.
                #
                #   @return [Array<OpenAI::Models::Beta::SetupCommandParam>, nil]
                optional(
                  :setup_commands,
                  -> { OpenAI::Internal::Type::ArrayOf[OpenAI::Beta::SetupCommandParam] },
                  nil?: true
                )

                # @!attribute skills
                #   Skills referenced by ID or provided as inline ZIP archives. Defaults to an empty
                #   list.
                #
                #   @return [Array<OpenAI::Models::Beta::HostedSkillParam::SkillReference, OpenAI::Models::Beta::HostedSkillParam::Inline>, nil]
                optional(
                  :skills,
                  -> { OpenAI::Internal::Type::ArrayOf[union: OpenAI::Beta::HostedSkillParam] },
                  nil?: true
                )

                # @!method initialize(capability_directories: nil, container_size: nil, desktop: nil, env: nil, files: nil, network: nil, packages: nil, plugins: nil, setup_commands: nil, skills: nil, type: :openai_hosted)
                #   Provision a new OpenAI-hosted sandbox for each session.
                #
                #   @param capability_directories [Array<String>, nil]
                #     Directories that contain capabilities exposed to the agent. Defaults to an empty
                #     list.
                #
                #   @param container_size [Symbol, OpenAI::Models::Beta::Agents::SessionCreateParams::Agent::DefaultEnvironment::OpenAIHosted::ContainerSize, nil]
                #     The container size. Omit or pass null to inherit the saved size or use the
                #     project default.
                #
                #   @param desktop [OpenAI::Models::Beta::Agents::SessionCreateParams::Agent::DefaultEnvironment::OpenAIHosted::Desktop, nil]
                #     Desktop provisioning. Omission or null inherits the template setting, or
                #     defaults to disabled.
                #
                #   @param env [Hash{Symbol=>String}, nil]
                #     Environment variables made available to the agent.
                #
                #   @param files [Array<OpenAI::Models::Beta::HostedEnvironmentFileParam::FileID, OpenAI::Models::Beta::HostedEnvironmentFileParam::Inline>, nil]
                #     Files available before the agent starts. Defaults to an empty list.
                #
                #   @param network [OpenAI::Models::Beta::Agents::SessionCreateParams::Agent::DefaultEnvironment::OpenAIHosted::Network, nil]
                #     Network access policy for the environment. If omitted, the API version
                #     determines whether network access is enabled or disabled.
                #
                #   @param packages [OpenAI::Models::Beta::Agents::SessionCreateParams::Agent::DefaultEnvironment::OpenAIHosted::Packages, nil]
                #     Packages to install in the environment. Defaults to empty package lists.
                #
                #   @param plugins [Array<OpenAI::Models::Beta::HostedPluginParam>, nil]
                #     Plugins provided as inline ZIP archives. Defaults to an empty list.
                #
                #   @param setup_commands [Array<OpenAI::Models::Beta::SetupCommandParam>, nil]
                #     Ordered, confidential setup commands. Command bodies are never returned.
                #
                #   @param skills [Array<OpenAI::Models::Beta::HostedSkillParam::SkillReference, OpenAI::Models::Beta::HostedSkillParam::Inline>, nil]
                #     Skills referenced by ID or provided as inline ZIP archives. Defaults to an empty
                #     list.
                #
                #   @param type [Symbol, :openai_hosted]
                #     The type of the object. Always `openai_hosted`.

                # The container size. Omit or pass null to inherit the saved size or use the
                # project default.
                #
                # @see OpenAI::Models::Beta::Agents::SessionCreateParams::Agent::DefaultEnvironment::OpenAIHosted#container_size
                module ContainerSize
                  extend OpenAI::Internal::Type::Enum

                  SMALL = :small
                  MEDIUM = :medium
                  LARGE = :large

                  # @!method self.values
                  #   @return [Array<Symbol>]
                end

                # @see OpenAI::Models::Beta::Agents::SessionCreateParams::Agent::DefaultEnvironment::OpenAIHosted#desktop
                class Desktop < OpenAI::Internal::Type::BaseModel
                  # @!attribute enabled
                  #   Whether to provision the desktop and its browser proxy.
                  #
                  #   @return [Boolean]
                  required :enabled, OpenAI::Internal::Type::Boolean

                  # @!method initialize(enabled:)
                  #   Desktop provisioning. Omission or null inherits the template setting, or
                  #   defaults to disabled.
                  #
                  #   @param enabled [Boolean]
                  #     Whether to provision the desktop and its browser proxy.
                end

                # @see OpenAI::Models::Beta::Agents::SessionCreateParams::Agent::DefaultEnvironment::OpenAIHosted#network
                class Network < OpenAI::Internal::Type::BaseModel
                  # @!attribute access
                  #   The environment's network access mode.
                  #
                  #   @return [Symbol, OpenAI::Models::Beta::Agents::SessionCreateParams::Agent::DefaultEnvironment::OpenAIHosted::Network::Access]
                  required(
                    :access,
                    enum: -> {
                      OpenAI::Beta::Agents::SessionCreateParams::Agent::DefaultEnvironment::OpenAIHosted::Network::Access
                    }
                  )

                  # @!attribute allowed_domains
                  #   Domains the environment may access when network access is restricted.
                  #
                  #   @return [Array<String>, nil]
                  optional :allowed_domains, OpenAI::Internal::Type::ArrayOf[String], nil?: true

                  # @!attribute blocked_domains
                  #   Domains blocked for both executor and browser when access is restricted. A
                  #   nonempty list requires `access: restricted` and cannot be combined with nonempty
                  #   `allowed_domains`. Wildcard domains are not supported.
                  #
                  #   @return [Array<String>, nil]
                  optional :blocked_domains, OpenAI::Internal::Type::ArrayOf[String], nil?: true

                  # @!method initialize(access:, allowed_domains: nil, blocked_domains: nil)
                  #   Network access policy for the environment. If omitted, the API version
                  #   determines whether network access is enabled or disabled.
                  #
                  #   @param access [Symbol, OpenAI::Models::Beta::Agents::SessionCreateParams::Agent::DefaultEnvironment::OpenAIHosted::Network::Access]
                  #     The environment's network access mode.
                  #
                  #   @param allowed_domains [Array<String>, nil]
                  #     Domains the environment may access when network access is restricted.
                  #
                  #   @param blocked_domains [Array<String>, nil]
                  #     Domains blocked for both executor and browser when access is restricted. A
                  #     nonempty list requires `access: restricted` and cannot be combined with nonempty
                  #     `allowed_domains`. Wildcard domains are not supported.

                  # The environment's network access mode.
                  #
                  # @see OpenAI::Models::Beta::Agents::SessionCreateParams::Agent::DefaultEnvironment::OpenAIHosted::Network#access
                  module Access
                    extend OpenAI::Internal::Type::Enum

                    # Allows unrestricted network access.
                    ENABLED = :enabled

                    # Disables network access.
                    DISABLED = :disabled

                    # Applies the configured domain restrictions.
                    RESTRICTED = :restricted

                    # @!method self.values
                    #   @return [Array<Symbol>]
                  end
                end

                # @see OpenAI::Models::Beta::Agents::SessionCreateParams::Agent::DefaultEnvironment::OpenAIHosted#packages
                class Packages < OpenAI::Internal::Type::BaseModel
                  # @!attribute npm
                  #   npm packages to install globally. Defaults to an empty list.
                  #
                  #   @return [Array<String>, nil]
                  optional :npm, OpenAI::Internal::Type::ArrayOf[String], nil?: true

                  # @!attribute python
                  #   Python packages to install. Defaults to an empty list.
                  #
                  #   @return [Array<String>, nil]
                  optional :python, OpenAI::Internal::Type::ArrayOf[String], nil?: true

                  # @!attribute system_
                  #   System packages to install. Defaults to an empty list.
                  #
                  #   @return [Array<String>, nil]
                  optional :system_, OpenAI::Internal::Type::ArrayOf[String], api_name: :system, nil?: true

                  # @!method initialize(npm: nil, python: nil, system_: nil)
                  #   Packages to install in the environment. Defaults to empty package lists.
                  #
                  #   @param npm [Array<String>, nil]
                  #     npm packages to install globally. Defaults to an empty list.
                  #
                  #   @param python [Array<String>, nil]
                  #     Python packages to install. Defaults to an empty list.
                  #
                  #   @param system_ [Array<String>, nil]
                  #     System packages to install. Defaults to an empty list.
                end
              end

              # @!method self.variants
              #   @return [Array(OpenAI::Models::Beta::Agents::SessionCreateParams::Agent::DefaultEnvironment::None, OpenAI::Models::Beta::Agents::SessionCreateParams::Agent::DefaultEnvironment::OpenAIHosted)]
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

            # Configuration for creating and coordinating subagents.
            #
            # @see OpenAI::Models::Beta::Agents::SessionCreateParams::Agent#multi_agent
            module MultiAgent
              extend OpenAI::Internal::Type::Union

              # Explicit configuration for creating and coordinating subagents.
              variant -> { OpenAI::Beta::MultiAgentConfigParam }

              # The resolved configuration for creating and coordinating subagents.
              variant -> { OpenAI::Beta::MultiAgentConfig }

              # @!method self.variants
              #   @return [Array(OpenAI::Models::Beta::MultiAgentConfigParam, OpenAI::Models::Beta::MultiAgentConfig)]
            end

            # Always `agent` when passing an agent returned by GET.
            #
            # @see OpenAI::Models::Beta::Agents::SessionCreateParams::Agent#object
            module Object
              extend OpenAI::Internal::Type::Enum

              AGENT = :agent

              # @!method self.values
              #   @return [Array<Symbol>]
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

            variant -> { OpenAI::Models::Beta::Agents::SessionCreateParams::Input::UnionMember1Array }

            # A user message submitted to a session.
            module UnionMember1
              extend OpenAI::Internal::Type::Union

              # A user message submitted to a session.
              variant -> { OpenAI::Beta::AgentSessionInputMessageParam }

              # A user message with text or structured content.
              variant -> { OpenAI::Beta::Agents::SessionCreateParams::Input::UnionMember1::User }

              variant -> { OpenAI::Beta::Agents::SessionCreateParams::Input::UnionMember1::Developer }

              variant -> { OpenAI::Beta::Agents::SessionCreateParams::Input::UnionMember1::Assistant }

              # A historical call. If a result is supplied, it must follow the call and use its ID.
              variant -> { OpenAI::Beta::Agents::SessionCreateParams::Input::UnionMember1::FunctionCall }

              variant -> { OpenAI::Beta::Agents::SessionCreateParams::Input::UnionMember1::FunctionCallOutput }

              class User < OpenAI::Internal::Type::BaseModel
                # @!attribute content
                #   The content of the message.
                #
                #   @return [String, Array<OpenAI::Models::Beta::InputContentParam::InputText, OpenAI::Models::Beta::InputContentParam::InputImage>]
                required(
                  :content,
                  union: -> { OpenAI::Beta::Agents::SessionCreateParams::Input::UnionMember1::User::Content }
                )

                # @!attribute role
                #   The type of the object. Always `user`.
                #
                #   @return [Symbol, :user]
                required :role, const: :user

                # @!attribute type
                #   The type of a message item.
                #
                #   @return [Symbol, OpenAI::Models::Beta::Agents::SessionCreateParams::Input::UnionMember1::User::Type, nil]
                optional :type, enum: -> { OpenAI::Beta::Agents::SessionCreateParams::Input::UnionMember1::User::Type }

                # @!method initialize(content:, type: nil, role: :user)
                #   A user message with text or structured content.
                #
                #   @param content [String, Array<OpenAI::Models::Beta::InputContentParam::InputText, OpenAI::Models::Beta::InputContentParam::InputImage>]
                #     The content of the message.
                #
                #   @param type [Symbol, OpenAI::Models::Beta::Agents::SessionCreateParams::Input::UnionMember1::User::Type]
                #     The type of a message item.
                #
                #   @param role [Symbol, :user]
                #     The type of the object. Always `user`.

                # The content of the message.
                #
                # @see OpenAI::Models::Beta::Agents::SessionCreateParams::Input::UnionMember1::User#content
                module Content
                  extend OpenAI::Internal::Type::Union

                  variant String

                  # The content of the message.
                  variant(
                    -> {
                      OpenAI::Models::Beta::Agents::SessionCreateParams::Input::UnionMember1::User::Content::InputContentParamArray
                    }
                  )

                  # @!method self.variants
                  #   @return [Array(String, Array<OpenAI::Models::Beta::InputContentParam::InputText, OpenAI::Models::Beta::InputContentParam::InputImage>)]

                  # @type [OpenAI::Internal::Type::Converter]
                  InputContentParamArray = OpenAI::Internal::Type::ArrayOf[
                    union: -> { OpenAI::Beta::InputContentParam }
                  ]
                end

                # The type of a message item.
                #
                # @see OpenAI::Models::Beta::Agents::SessionCreateParams::Input::UnionMember1::User#type
                module Type
                  extend OpenAI::Internal::Type::Enum

                  MESSAGE = :message

                  # @!method self.values
                  #   @return [Array<Symbol>]
                end
              end

              class Developer < OpenAI::Internal::Type::BaseModel
                # @!attribute content
                #
                #   @return [String, Array<OpenAI::Models::Beta::Agents::SessionCreateParams::Input::UnionMember1::Developer::Content::InputTextPart>]
                required(
                  :content,
                  union: -> { OpenAI::Beta::Agents::SessionCreateParams::Input::UnionMember1::Developer::Content }
                )

                # @!attribute role
                #   The type of the object. Always `developer`.
                #
                #   @return [Symbol, :developer]
                required :role, const: :developer

                # @!attribute type
                #   The type of a message item.
                #
                #   @return [Symbol, OpenAI::Models::Beta::Agents::SessionCreateParams::Input::UnionMember1::Developer::Type, nil]
                optional(
                  :type,
                  enum: -> { OpenAI::Beta::Agents::SessionCreateParams::Input::UnionMember1::Developer::Type }
                )

                # @!method initialize(content:, type: nil, role: :developer)
                #   @param content [String, Array<OpenAI::Models::Beta::Agents::SessionCreateParams::Input::UnionMember1::Developer::Content::InputTextPart>]
                #
                #   @param type [Symbol, OpenAI::Models::Beta::Agents::SessionCreateParams::Input::UnionMember1::Developer::Type]
                #     The type of a message item.
                #
                #   @param role [Symbol, :developer]
                #     The type of the object. Always `developer`.

                # @see OpenAI::Models::Beta::Agents::SessionCreateParams::Input::UnionMember1::Developer#content
                module Content
                  extend OpenAI::Internal::Type::Union

                  variant String

                  variant(
                    -> {
                      OpenAI::Models::Beta::Agents::SessionCreateParams::Input::UnionMember1::Developer::Content::InputTextPartsArray
                    }
                  )

                  class InputTextPart < OpenAI::Internal::Type::BaseModel
                    # @!attribute text
                    #
                    #   @return [String]
                    required :text, String

                    # @!attribute type
                    #   The type of the object. Always `input_text`.
                    #
                    #   @return [Symbol, :input_text]
                    required :type, const: :input_text

                    # @!method initialize(text:, type: :input_text)
                    #   @param text [String]
                    #
                    #   @param type [Symbol, :input_text]
                    #     The type of the object. Always `input_text`.
                  end

                  # @!method self.variants
                  #   @return [Array(String, Array<OpenAI::Models::Beta::Agents::SessionCreateParams::Input::UnionMember1::Developer::Content::InputTextPart>)]

                  # @type [OpenAI::Internal::Type::Converter]
                  InputTextPartsArray = OpenAI::Internal::Type::ArrayOf[
                    -> {
                      OpenAI::Beta::Agents::SessionCreateParams::Input::UnionMember1::Developer::Content::InputTextPart
                    }
                  ]
                end

                # The type of a message item.
                #
                # @see OpenAI::Models::Beta::Agents::SessionCreateParams::Input::UnionMember1::Developer#type
                module Type
                  extend OpenAI::Internal::Type::Enum

                  MESSAGE = :message

                  # @!method self.values
                  #   @return [Array<Symbol>]
                end
              end

              class Assistant < OpenAI::Internal::Type::BaseModel
                # @!attribute content
                #
                #   @return [String, Array<OpenAI::Models::Beta::Agents::SessionCreateParams::Input::UnionMember1::Assistant::Content::InputTextPart>, Array<OpenAI::Models::Beta::Agents::SessionCreateParams::Input::UnionMember1::Assistant::Content::OutputTextPart>]
                required(
                  :content,
                  union: -> { OpenAI::Beta::Agents::SessionCreateParams::Input::UnionMember1::Assistant::Content }
                )

                # @!attribute role
                #   The type of the object. Always `assistant`.
                #
                #   @return [Symbol, :assistant]
                required :role, const: :assistant

                # @!attribute phase
                #   The phase of an assistant message.
                #
                #   @return [Symbol, OpenAI::Models::Beta::Agents::SessionCreateParams::Input::UnionMember1::Assistant::Phase, nil]
                optional(
                  :phase,
                  enum: -> {
                    OpenAI::Beta::Agents::SessionCreateParams::Input::UnionMember1::Assistant::Phase
                  },
                  nil?: true
                )

                # @!attribute type
                #   The type of a message item.
                #
                #   @return [Symbol, OpenAI::Models::Beta::Agents::SessionCreateParams::Input::UnionMember1::Assistant::Type, nil]
                optional(
                  :type,
                  enum: -> { OpenAI::Beta::Agents::SessionCreateParams::Input::UnionMember1::Assistant::Type }
                )

                # @!method initialize(content:, phase: nil, type: nil, role: :assistant)
                #   @param content [String, Array<OpenAI::Models::Beta::Agents::SessionCreateParams::Input::UnionMember1::Assistant::Content::InputTextPart>, Array<OpenAI::Models::Beta::Agents::SessionCreateParams::Input::UnionMember1::Assistant::Content::OutputTextPart>]
                #
                #   @param phase [Symbol, OpenAI::Models::Beta::Agents::SessionCreateParams::Input::UnionMember1::Assistant::Phase, nil]
                #     The phase of an assistant message.
                #
                #   @param type [Symbol, OpenAI::Models::Beta::Agents::SessionCreateParams::Input::UnionMember1::Assistant::Type]
                #     The type of a message item.
                #
                #   @param role [Symbol, :assistant]
                #     The type of the object. Always `assistant`.

                # @see OpenAI::Models::Beta::Agents::SessionCreateParams::Input::UnionMember1::Assistant#content
                module Content
                  extend OpenAI::Internal::Type::Union

                  variant String

                  variant(
                    -> {
                      OpenAI::Models::Beta::Agents::SessionCreateParams::Input::UnionMember1::Assistant::Content::InputTextPartsArray
                    }
                  )

                  variant(
                    -> {
                      OpenAI::Models::Beta::Agents::SessionCreateParams::Input::UnionMember1::Assistant::Content::OutputTextPartsArray
                    }
                  )

                  class InputTextPart < OpenAI::Internal::Type::BaseModel
                    # @!attribute text
                    #
                    #   @return [String]
                    required :text, String

                    # @!attribute type
                    #   The type of the object. Always `input_text`.
                    #
                    #   @return [Symbol, :input_text]
                    required :type, const: :input_text

                    # @!method initialize(text:, type: :input_text)
                    #   @param text [String]
                    #
                    #   @param type [Symbol, :input_text]
                    #     The type of the object. Always `input_text`.
                  end

                  class OutputTextPart < OpenAI::Internal::Type::BaseModel
                    # @!attribute text
                    #
                    #   @return [String]
                    required :text, String

                    # @!attribute type
                    #   The type of the object. Always `output_text`.
                    #
                    #   @return [Symbol, :output_text]
                    required :type, const: :output_text

                    # @!method initialize(text:, type: :output_text)
                    #   @param text [String]
                    #
                    #   @param type [Symbol, :output_text]
                    #     The type of the object. Always `output_text`.
                  end

                  # @!method self.variants
                  #   @return [Array(String, Array<OpenAI::Models::Beta::Agents::SessionCreateParams::Input::UnionMember1::Assistant::Content::InputTextPart>, Array<OpenAI::Models::Beta::Agents::SessionCreateParams::Input::UnionMember1::Assistant::Content::OutputTextPart>)]

                  # @type [OpenAI::Internal::Type::Converter]
                  InputTextPartsArray = OpenAI::Internal::Type::ArrayOf[
                    -> {
                      OpenAI::Beta::Agents::SessionCreateParams::Input::UnionMember1::Assistant::Content::InputTextPart
                    }
                  ]

                  # @type [OpenAI::Internal::Type::Converter]
                  OutputTextPartsArray = OpenAI::Internal::Type::ArrayOf[
                    -> {
                      OpenAI::Beta::Agents::SessionCreateParams::Input::UnionMember1::Assistant::Content::OutputTextPart
                    }
                  ]
                end

                # The phase of an assistant message.
                #
                # @see OpenAI::Models::Beta::Agents::SessionCreateParams::Input::UnionMember1::Assistant#phase
                module Phase
                  extend OpenAI::Internal::Type::Enum

                  # Commentary produced while the agent works.
                  COMMENTARY = :commentary

                  # The agent's final answer.
                  FINAL_ANSWER = :final_answer

                  # @!method self.values
                  #   @return [Array<Symbol>]
                end

                # The type of a message item.
                #
                # @see OpenAI::Models::Beta::Agents::SessionCreateParams::Input::UnionMember1::Assistant#type
                module Type
                  extend OpenAI::Internal::Type::Enum

                  MESSAGE = :message

                  # @!method self.values
                  #   @return [Array<Symbol>]
                end
              end

              class FunctionCall < OpenAI::Internal::Type::BaseModel
                # @!attribute arguments
                #
                #   @return [String]
                required :arguments, String

                # @!attribute call_id
                #
                #   @return [String]
                required :call_id, String

                # @!attribute name
                #
                #   @return [String]
                required :name, String

                # @!attribute type
                #   The type of the object. Always `function_call`.
                #
                #   @return [Symbol, :function_call]
                required :type, const: :function_call

                # @!method initialize(arguments:, call_id:, name:, type: :function_call)
                #   A historical call. If a result is supplied, it must follow the call and use its
                #   ID.
                #
                #   @param arguments [String]
                #
                #   @param call_id [String]
                #
                #   @param name [String]
                #
                #   @param type [Symbol, :function_call]
                #     The type of the object. Always `function_call`.
              end

              class FunctionCallOutput < OpenAI::Internal::Type::BaseModel
                # @!attribute call_id
                #
                #   @return [String]
                required :call_id, String

                # @!attribute output
                #
                #   @return [String]
                required :output, String

                # @!attribute type
                #   The type of the object. Always `function_call_output`.
                #
                #   @return [Symbol, :function_call_output]
                required :type, const: :function_call_output

                # @!method initialize(call_id:, output:, type: :function_call_output)
                #   @param call_id [String]
                #
                #   @param output [String]
                #
                #   @param type [Symbol, :function_call_output]
                #     The type of the object. Always `function_call_output`.
              end

              # @!method self.variants
              #   @return [Array(OpenAI::Models::Beta::AgentSessionInputMessageParam, OpenAI::Models::Beta::Agents::SessionCreateParams::Input::UnionMember1::User, OpenAI::Models::Beta::Agents::SessionCreateParams::Input::UnionMember1::Developer, OpenAI::Models::Beta::Agents::SessionCreateParams::Input::UnionMember1::Assistant, OpenAI::Models::Beta::Agents::SessionCreateParams::Input::UnionMember1::FunctionCall, OpenAI::Models::Beta::Agents::SessionCreateParams::Input::UnionMember1::FunctionCallOutput)]
            end

            # @!method self.variants
            #   @return [Array(String, Array<OpenAI::Models::Beta::AgentSessionInputMessageParam, OpenAI::Models::Beta::Agents::SessionCreateParams::Input::UnionMember1::User, OpenAI::Models::Beta::Agents::SessionCreateParams::Input::UnionMember1::Developer, OpenAI::Models::Beta::Agents::SessionCreateParams::Input::UnionMember1::Assistant, OpenAI::Models::Beta::Agents::SessionCreateParams::Input::UnionMember1::FunctionCall, OpenAI::Models::Beta::Agents::SessionCreateParams::Input::UnionMember1::FunctionCallOutput>)]

            # @type [OpenAI::Internal::Type::Converter]
            UnionMember1Array = OpenAI::Internal::Type::ArrayOf[
              union: -> { OpenAI::Beta::Agents::SessionCreateParams::Input::UnionMember1 }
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
