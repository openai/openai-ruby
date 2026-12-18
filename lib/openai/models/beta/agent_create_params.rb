# frozen_string_literal: true

module OpenAI
  module Models
    module Beta
      # @see OpenAI::Resources::Beta::Agents#create
      class AgentCreateParams < OpenAI::Internal::Type::BaseModel
        extend OpenAI::Internal::Type::RequestParameters::Converter
        include OpenAI::Internal::Type::RequestParameters

        # @!attribute model
        #   The model to use for the agent. The requested model name is preserved.
        #
        #   @return [String]
        required :model, String

        # @!attribute compaction
        #   Context compaction settings.
        #
        #   @return [OpenAI::Models::Beta::AgentCreateParams::Compaction, nil]
        optional :compaction, -> { OpenAI::Beta::AgentCreateParams::Compaction }, nil?: true

        # @!attribute default_environment
        #   The default environment for new sessions. Omit it to choose an environment at
        #   session creation.
        #
        #   @return [OpenAI::Models::Beta::AgentCreateParams::DefaultEnvironment::None, OpenAI::Models::Beta::AgentCreateParams::DefaultEnvironment::OpenAIHosted, nil]
        optional(
          :default_environment,
          union: -> { OpenAI::Beta::AgentCreateParams::DefaultEnvironment },
          nil?: true
        )

        # @!attribute experimental
        #   Experimental agent settings. All experimental features default to disabled.
        #
        #   @return [OpenAI::Models::Beta::AgentCreateParams::Experimental, nil]
        optional :experimental, -> { OpenAI::Beta::AgentCreateParams::Experimental }

        # @!attribute instructions
        #   Additional instructions appended to the agent's default base instructions. Omit
        #   or set to null to add no custom instructions.
        #
        #   @return [String, nil]
        optional :instructions, String, nil?: true

        # @!attribute metadata
        #   Up to 16 string key-value pairs, with keys up to 64 and values up to 512
        #   characters. Omission or null defaults to an empty map.
        #
        #   @return [Hash{Symbol=>String}, nil]
        optional :metadata, OpenAI::Internal::Type::HashOf[String], nil?: true

        # @!attribute multi_agent
        #   Configuration for creating and coordinating subagents. Subagent tools are
        #   disabled by default.
        #
        #   @return [OpenAI::Models::Beta::MultiAgentConfigParam, nil]
        optional :multi_agent, -> { OpenAI::Beta::MultiAgentConfigParam }, nil?: true

        # @!attribute name
        #   A human-readable name for the agent. Omission or null leaves the agent unnamed.
        #
        #   @return [String, nil]
        optional :name, String, nil?: true

        # @!attribute reasoning
        #   Configuration for model reasoning. Omission uses the model's default effort.
        #
        #   @return [OpenAI::Models::Beta::AgentReasoningParam, nil]
        optional :reasoning, -> { OpenAI::Beta::AgentReasoningParam }, nil?: true

        # @!attribute service_tier
        #   The service tier used for model requests. Defaults to `auto`.
        #
        #   @return [Symbol, OpenAI::Models::Beta::AgentCreateParams::ServiceTier, nil]
        optional :service_tier, enum: -> { OpenAI::Beta::AgentCreateParams::ServiceTier }, nil?: true

        # @!attribute text
        #   Configuration for generated text. Defaults to the `text` format and medium
        #   verbosity.
        #
        #   @return [OpenAI::Models::Beta::AgentTextParam, nil]
        optional :text, -> { OpenAI::Beta::AgentTextParam }, nil?: true

        # @!attribute tools
        #   Tools available to the agent. Defaults to an empty list. The tool list must fit
        #   within 3 MiB (3,145,728 bytes) of compact UTF-8 JSON.
        #
        #   @return [Array<OpenAI::Models::Beta::PersistedAgentToolParam::Function, OpenAI::Models::Beta::PersistedAgentToolParam::ToolSearch, OpenAI::Models::Beta::PersistedAgentToolParam::ProgrammaticToolCalling, OpenAI::Models::Beta::PersistedAgentToolParam::Mcp, OpenAI::Models::Beta::PersistedAgentToolParam::WebSearch, OpenAI::Models::Beta::PersistedAgentToolParam::ComputerUse, OpenAI::Models::Beta::PersistedAgentToolParam::Automations, OpenAI::Models::Beta::PersistedAgentToolParam::Memory, OpenAI::Models::Beta::PersistedAgentToolParam::History>, nil]
        optional(
          :tools,
          -> { OpenAI::Internal::Type::ArrayOf[union: OpenAI::Beta::PersistedAgentToolParam] },
          nil?: true
        )

        # @!method initialize(model:, compaction: nil, default_environment: nil, experimental: nil, instructions: nil, metadata: nil, multi_agent: nil, name: nil, reasoning: nil, service_tier: nil, text: nil, tools: nil, request_options: {})
        #   @param model [String]
        #     The model to use for the agent. The requested model name is preserved.
        #
        #   @param compaction [OpenAI::Models::Beta::AgentCreateParams::Compaction, nil]
        #     Context compaction settings.
        #
        #   @param default_environment [OpenAI::Models::Beta::AgentCreateParams::DefaultEnvironment::None, OpenAI::Models::Beta::AgentCreateParams::DefaultEnvironment::OpenAIHosted, nil]
        #     The default environment for new sessions. Omit it to choose an environment at
        #     session creation.
        #
        #   @param experimental [OpenAI::Models::Beta::AgentCreateParams::Experimental]
        #     Experimental agent settings. All experimental features default to disabled.
        #
        #   @param instructions [String, nil]
        #     Additional instructions appended to the agent's default base instructions. Omit
        #     or set to null to add no custom instructions.
        #
        #   @param metadata [Hash{Symbol=>String}, nil]
        #     Up to 16 string key-value pairs, with keys up to 64 and values up to 512
        #     characters. Omission or null defaults to an empty map.
        #
        #   @param multi_agent [OpenAI::Models::Beta::MultiAgentConfigParam, nil]
        #     Configuration for creating and coordinating subagents. Subagent tools are
        #     disabled by default.
        #
        #   @param name [String, nil]
        #     A human-readable name for the agent. Omission or null leaves the agent unnamed.
        #
        #   @param reasoning [OpenAI::Models::Beta::AgentReasoningParam, nil]
        #     Configuration for model reasoning. Omission uses the model's default effort.
        #
        #   @param service_tier [Symbol, OpenAI::Models::Beta::AgentCreateParams::ServiceTier, nil]
        #     The service tier used for model requests. Defaults to `auto`.
        #
        #   @param text [OpenAI::Models::Beta::AgentTextParam, nil]
        #     Configuration for generated text. Defaults to the `text` format and medium
        #     verbosity.
        #
        #   @param tools [Array<OpenAI::Models::Beta::PersistedAgentToolParam::Function, OpenAI::Models::Beta::PersistedAgentToolParam::ToolSearch, OpenAI::Models::Beta::PersistedAgentToolParam::ProgrammaticToolCalling, OpenAI::Models::Beta::PersistedAgentToolParam::Mcp, OpenAI::Models::Beta::PersistedAgentToolParam::WebSearch, OpenAI::Models::Beta::PersistedAgentToolParam::ComputerUse, OpenAI::Models::Beta::PersistedAgentToolParam::Automations, OpenAI::Models::Beta::PersistedAgentToolParam::Memory, OpenAI::Models::Beta::PersistedAgentToolParam::History>, nil]
        #     Tools available to the agent. Defaults to an empty list. The tool list must fit
        #     within 3 MiB (3,145,728 bytes) of compact UTF-8 JSON.
        #
        #   @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}]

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

        # The default environment for new sessions. Omit it to choose an environment at
        # session creation.
        module DefaultEnvironment
          extend OpenAI::Internal::Type::Union

          discriminator :type

          # Run without a sandbox.
          variant :none, -> { OpenAI::Beta::AgentCreateParams::DefaultEnvironment::None }

          # Provision a new OpenAI-hosted sandbox for each session.
          variant :openai_hosted, -> { OpenAI::Beta::AgentCreateParams::DefaultEnvironment::OpenAIHosted }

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
            #   @return [Symbol, OpenAI::Models::Beta::AgentCreateParams::DefaultEnvironment::OpenAIHosted::ContainerSize, nil]
            optional(
              :container_size,
              enum: -> {
                OpenAI::Beta::AgentCreateParams::DefaultEnvironment::OpenAIHosted::ContainerSize
              },
              nil?: true
            )

            # @!attribute desktop
            #   Desktop provisioning. Omission or null inherits the template setting, or
            #   defaults to disabled.
            #
            #   @return [OpenAI::Models::Beta::AgentCreateParams::DefaultEnvironment::OpenAIHosted::Desktop, nil]
            optional(
              :desktop,
              -> { OpenAI::Beta::AgentCreateParams::DefaultEnvironment::OpenAIHosted::Desktop },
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
              -> { OpenAI::Internal::Type::ArrayOf[union: OpenAI::Beta::HostedEnvironmentFileParam] },
              nil?: true
            )

            # @!attribute network
            #   Network access policy for the environment. If omitted, the API version
            #   determines whether network access is enabled or disabled.
            #
            #   @return [OpenAI::Models::Beta::AgentCreateParams::DefaultEnvironment::OpenAIHosted::Network, nil]
            optional(
              :network,
              -> { OpenAI::Beta::AgentCreateParams::DefaultEnvironment::OpenAIHosted::Network },
              nil?: true
            )

            # @!attribute packages
            #   Packages to install in the environment. Defaults to empty package lists.
            #
            #   @return [OpenAI::Models::Beta::AgentCreateParams::DefaultEnvironment::OpenAIHosted::Packages, nil]
            optional(
              :packages,
              -> { OpenAI::Beta::AgentCreateParams::DefaultEnvironment::OpenAIHosted::Packages },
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
            #   @param container_size [Symbol, OpenAI::Models::Beta::AgentCreateParams::DefaultEnvironment::OpenAIHosted::ContainerSize, nil]
            #     The container size. Omit or pass null to inherit the saved size or use the
            #     project default.
            #
            #   @param desktop [OpenAI::Models::Beta::AgentCreateParams::DefaultEnvironment::OpenAIHosted::Desktop, nil]
            #     Desktop provisioning. Omission or null inherits the template setting, or
            #     defaults to disabled.
            #
            #   @param env [Hash{Symbol=>String}, nil]
            #     Environment variables made available to the agent.
            #
            #   @param files [Array<OpenAI::Models::Beta::HostedEnvironmentFileParam::FileID, OpenAI::Models::Beta::HostedEnvironmentFileParam::Inline>, nil]
            #     Files available before the agent starts. Defaults to an empty list.
            #
            #   @param network [OpenAI::Models::Beta::AgentCreateParams::DefaultEnvironment::OpenAIHosted::Network, nil]
            #     Network access policy for the environment. If omitted, the API version
            #     determines whether network access is enabled or disabled.
            #
            #   @param packages [OpenAI::Models::Beta::AgentCreateParams::DefaultEnvironment::OpenAIHosted::Packages, nil]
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
            # @see OpenAI::Models::Beta::AgentCreateParams::DefaultEnvironment::OpenAIHosted#container_size
            module ContainerSize
              extend OpenAI::Internal::Type::Enum

              SMALL = :small
              MEDIUM = :medium
              LARGE = :large

              # @!method self.values
              #   @return [Array<Symbol>]
            end

            # @see OpenAI::Models::Beta::AgentCreateParams::DefaultEnvironment::OpenAIHosted#desktop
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

            # @see OpenAI::Models::Beta::AgentCreateParams::DefaultEnvironment::OpenAIHosted#network
            class Network < OpenAI::Internal::Type::BaseModel
              # @!attribute access
              #   The environment's network access mode.
              #
              #   @return [Symbol, OpenAI::Models::Beta::AgentCreateParams::DefaultEnvironment::OpenAIHosted::Network::Access]
              required(
                :access,
                enum: -> { OpenAI::Beta::AgentCreateParams::DefaultEnvironment::OpenAIHosted::Network::Access }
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
              #   @param access [Symbol, OpenAI::Models::Beta::AgentCreateParams::DefaultEnvironment::OpenAIHosted::Network::Access]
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
              # @see OpenAI::Models::Beta::AgentCreateParams::DefaultEnvironment::OpenAIHosted::Network#access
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

            # @see OpenAI::Models::Beta::AgentCreateParams::DefaultEnvironment::OpenAIHosted#packages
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
          #   @return [Array(OpenAI::Models::Beta::AgentCreateParams::DefaultEnvironment::None, OpenAI::Models::Beta::AgentCreateParams::DefaultEnvironment::OpenAIHosted)]
        end

        class Experimental < OpenAI::Internal::Type::BaseModel
          # @!attribute time_awareness
          #   Whether to give the model periodic current-time reminders. Defaults to false.
          #
          #   @return [Boolean, nil]
          optional :time_awareness, OpenAI::Internal::Type::Boolean

          # @!method initialize(time_awareness: nil)
          #   Experimental agent settings. All experimental features default to disabled.
          #
          #   @param time_awareness [Boolean]
          #     Whether to give the model periodic current-time reminders. Defaults to false.
        end

        # The service tier used for model requests. Defaults to `auto`.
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
    end
  end
end
