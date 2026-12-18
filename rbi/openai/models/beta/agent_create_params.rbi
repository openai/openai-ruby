# typed: strong

module OpenAI
  module Models

    module Beta

      class AgentCreateParams < OpenAI::Internal::Type::BaseModel

        extend OpenAI::Internal::Type::RequestParameters::Converter
        include OpenAI::Internal::Type::RequestParameters

        OrHash = T.type_alias do
          T.any(
            OpenAI::Beta::AgentCreateParams,
            OpenAI::Internal::AnyHash
          )
        end

        # The model to use for the agent. The requested model name is preserved.
        sig { returns(String) }
        attr_accessor :model

        # Context compaction settings.
        sig { returns(T.nilable(OpenAI::Beta::AgentCreateParams::Compaction)) }
        attr_reader :compaction

        sig { params(compaction: T.nilable(OpenAI::Beta::AgentCreateParams::Compaction::OrHash)).void }
        attr_writer :compaction

        # The default environment for new sessions. Omit it to choose an environment at
        # session creation.
        sig {
          returns(
            T.nilable(
              T.any(
                OpenAI::Beta::AgentCreateParams::DefaultEnvironment::None::OrHash,
                OpenAI::Beta::AgentCreateParams::DefaultEnvironment::OpenAIHosted::OrHash
              )
            )
          )
        }
        attr_accessor :default_environment

        # Experimental agent settings. All experimental features default to disabled.
        sig { returns(T.nilable(OpenAI::Beta::AgentCreateParams::Experimental)) }
        attr_reader :experimental

        sig { params(experimental: OpenAI::Beta::AgentCreateParams::Experimental::OrHash).void }
        attr_writer :experimental

        # Additional instructions appended to the agent's default base instructions. Omit
        # or set to null to add no custom instructions.
        sig { returns(T.nilable(String)) }
        attr_accessor :instructions

        # Up to 16 string key-value pairs, with keys up to 64 and values up to 512
        # characters. Omission or null defaults to an empty map.
        sig { returns(T.nilable(T::Hash[Symbol, String])) }
        attr_accessor :metadata

        # Configuration for creating and coordinating subagents. Subagent tools are
        # disabled by default.
        sig { returns(T.nilable(OpenAI::Beta::MultiAgentConfigParam)) }
        attr_reader :multi_agent

        sig { params(multi_agent: T.nilable(OpenAI::Beta::MultiAgentConfigParam::OrHash)).void }
        attr_writer :multi_agent

        # A human-readable name for the agent. Omission or null leaves the agent unnamed.
        sig { returns(T.nilable(String)) }
        attr_accessor :name

        # Configuration for model reasoning. Omission uses the model's default effort.
        sig { returns(T.nilable(OpenAI::Beta::AgentReasoningParam)) }
        attr_reader :reasoning

        sig { params(reasoning: T.nilable(OpenAI::Beta::AgentReasoningParam::OrHash)).void }
        attr_writer :reasoning

        # The service tier used for model requests. Defaults to `auto`.
        sig { returns(T.nilable(OpenAI::Beta::AgentCreateParams::ServiceTier::OrSymbol)) }
        attr_accessor :service_tier

        # Configuration for generated text. Defaults to the `text` format and medium
        # verbosity.
        sig { returns(T.nilable(OpenAI::Beta::AgentTextParam)) }
        attr_reader :text

        sig { params(text: T.nilable(OpenAI::Beta::AgentTextParam::OrHash)).void }
        attr_writer :text

        # Tools available to the agent. Defaults to an empty list. The tool list must fit
        # within 3 MiB (3,145,728 bytes) of compact UTF-8 JSON.
        sig {
          returns(
            T.nilable(
              T::Array[
                T.any(
                  OpenAI::Beta::PersistedAgentToolParam::Function,
                  OpenAI::Beta::PersistedAgentToolParam::ToolSearch,
                  OpenAI::Beta::PersistedAgentToolParam::ProgrammaticToolCalling,
                  OpenAI::Beta::PersistedAgentToolParam::Mcp,
                  OpenAI::Beta::PersistedAgentToolParam::WebSearch,
                  OpenAI::Beta::PersistedAgentToolParam::ComputerUse,
                  OpenAI::Beta::PersistedAgentToolParam::Automations,
                  OpenAI::Beta::PersistedAgentToolParam::Memory,
                  OpenAI::Beta::PersistedAgentToolParam::History
                )
              ]
            )
          )
        }
        attr_accessor :tools

        sig do
          params(

            model: String,

            compaction: T.nilable(OpenAI::Beta::AgentCreateParams::Compaction::OrHash),

            default_environment: T.nilable(
              T.any(
                OpenAI::Beta::AgentCreateParams::DefaultEnvironment::None::OrHash,
                OpenAI::Beta::AgentCreateParams::DefaultEnvironment::OpenAIHosted::OrHash
              )
            ),

            experimental: OpenAI::Beta::AgentCreateParams::Experimental::OrHash,

            instructions: T.nilable(String),

            metadata: T.nilable(T::Hash[Symbol, String]),

            multi_agent: T.nilable(OpenAI::Beta::MultiAgentConfigParam::OrHash),

            name: T.nilable(String),

            reasoning: T.nilable(OpenAI::Beta::AgentReasoningParam::OrHash),

            service_tier: T.nilable(OpenAI::Beta::AgentCreateParams::ServiceTier::OrSymbol),

            text: T.nilable(OpenAI::Beta::AgentTextParam::OrHash),

            tools: T.nilable(
              T::Array[
                T.any(
                  OpenAI::Beta::PersistedAgentToolParam::Function::OrHash,
                  OpenAI::Beta::PersistedAgentToolParam::ToolSearch::OrHash,
                  OpenAI::Beta::PersistedAgentToolParam::ProgrammaticToolCalling::OrHash,
                  OpenAI::Beta::PersistedAgentToolParam::Mcp::OrHash,
                  OpenAI::Beta::PersistedAgentToolParam::WebSearch::OrHash,
                  OpenAI::Beta::PersistedAgentToolParam::ComputerUse::OrHash,
                  OpenAI::Beta::PersistedAgentToolParam::Automations::OrHash,
                  OpenAI::Beta::PersistedAgentToolParam::Memory::OrHash,
                  OpenAI::Beta::PersistedAgentToolParam::History::OrHash
                )
              ]
            ),

            request_options: OpenAI::RequestOptions::OrHash
          )
            .returns(T.attached_class)
        end
        def self.new(

          # The model to use for the agent. The requested model name is preserved.
          model:,

          # Context compaction settings.
          compaction: nil,

          # The default environment for new sessions. Omit it to choose an environment at
          # session creation.
          default_environment: nil,

          # Experimental agent settings. All experimental features default to disabled.
          experimental: nil,

          # Additional instructions appended to the agent's default base instructions. Omit
          # or set to null to add no custom instructions.
          instructions: nil,

          # Up to 16 string key-value pairs, with keys up to 64 and values up to 512
          # characters. Omission or null defaults to an empty map.
          metadata: nil,

          # Configuration for creating and coordinating subagents. Subagent tools are
          # disabled by default.
          multi_agent: nil,

          # A human-readable name for the agent. Omission or null leaves the agent unnamed.
          name: nil,

          # Configuration for model reasoning. Omission uses the model's default effort.
          reasoning: nil,

          # The service tier used for model requests. Defaults to `auto`.
          service_tier: nil,

          # Configuration for generated text. Defaults to the `text` format and medium
          # verbosity.
          text: nil,

          # Tools available to the agent. Defaults to an empty list. The tool list must fit
          # within 3 MiB (3,145,728 bytes) of compact UTF-8 JSON.
          tools: nil,

          request_options: {}
        )
        end

        sig do
          override.returns(
            {
              model: String,
              compaction: T.nilable(OpenAI::Beta::AgentCreateParams::Compaction),
              default_environment: T.nilable(
                T.any(
                  OpenAI::Beta::AgentCreateParams::DefaultEnvironment::None::OrHash,
                  OpenAI::Beta::AgentCreateParams::DefaultEnvironment::OpenAIHosted::OrHash
                )
              ),
              experimental: OpenAI::Beta::AgentCreateParams::Experimental,
              instructions: T.nilable(String),
              metadata: T.nilable(T::Hash[Symbol, String]),
              multi_agent: T.nilable(OpenAI::Beta::MultiAgentConfigParam),
              name: T.nilable(String),
              reasoning: T.nilable(OpenAI::Beta::AgentReasoningParam),
              service_tier: T.nilable(OpenAI::Beta::AgentCreateParams::ServiceTier::OrSymbol),
              text: T.nilable(OpenAI::Beta::AgentTextParam),
              tools: T.nilable(
                T::Array[
                  T.any(
                    OpenAI::Beta::PersistedAgentToolParam::Function,
                    OpenAI::Beta::PersistedAgentToolParam::ToolSearch,
                    OpenAI::Beta::PersistedAgentToolParam::ProgrammaticToolCalling,
                    OpenAI::Beta::PersistedAgentToolParam::Mcp,
                    OpenAI::Beta::PersistedAgentToolParam::WebSearch,
                    OpenAI::Beta::PersistedAgentToolParam::ComputerUse,
                    OpenAI::Beta::PersistedAgentToolParam::Automations,
                    OpenAI::Beta::PersistedAgentToolParam::Memory,
                    OpenAI::Beta::PersistedAgentToolParam::History
                  )
                ]
              ),
              request_options: OpenAI::RequestOptions
            }
          )
        end
        def to_hash
        end

        class Compaction < OpenAI::Internal::Type::BaseModel
          OrHash = T.type_alias do
            T.any(
              OpenAI::Beta::AgentCreateParams::Compaction,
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

        # The default environment for new sessions. Omit it to choose an environment at
        # session creation.
        module DefaultEnvironment
          extend OpenAI::Internal::Type::Union

          Variants = T.type_alias {
            T.any(
              OpenAI::Beta::AgentCreateParams::DefaultEnvironment::None,
              OpenAI::Beta::AgentCreateParams::DefaultEnvironment::OpenAIHosted
            )
          }

          class None < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Beta::AgentCreateParams::DefaultEnvironment::None,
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
                OpenAI::Beta::AgentCreateParams::DefaultEnvironment::OpenAIHosted,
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
                T.nilable(OpenAI::Beta::AgentCreateParams::DefaultEnvironment::OpenAIHosted::ContainerSize::OrSymbol)
              )
            }
            attr_accessor :container_size

            # Desktop provisioning. Omission or null inherits the template setting, or
            # defaults to disabled.
            sig { returns(T.nilable(OpenAI::Beta::AgentCreateParams::DefaultEnvironment::OpenAIHosted::Desktop)) }
            attr_reader :desktop

            sig {
              params(
                desktop: T.nilable(OpenAI::Beta::AgentCreateParams::DefaultEnvironment::OpenAIHosted::Desktop::OrHash)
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
            sig { returns(T.nilable(OpenAI::Beta::AgentCreateParams::DefaultEnvironment::OpenAIHosted::Network)) }
            attr_reader :network

            sig {
              params(
                network: T.nilable(OpenAI::Beta::AgentCreateParams::DefaultEnvironment::OpenAIHosted::Network::OrHash)
              )
                .void
            }
            attr_writer :network

            # Packages to install in the environment. Defaults to empty package lists.
            sig { returns(T.nilable(OpenAI::Beta::AgentCreateParams::DefaultEnvironment::OpenAIHosted::Packages)) }
            attr_reader :packages

            sig {
              params(
                packages: T.nilable(OpenAI::Beta::AgentCreateParams::DefaultEnvironment::OpenAIHosted::Packages::OrHash)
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
                  OpenAI::Beta::AgentCreateParams::DefaultEnvironment::OpenAIHosted::ContainerSize::OrSymbol
                ),

                desktop: T.nilable(OpenAI::Beta::AgentCreateParams::DefaultEnvironment::OpenAIHosted::Desktop::OrHash),

                env: T.nilable(T::Hash[Symbol, String]),

                files: T.nilable(
                  T::Array[
                    T.any(
                      OpenAI::Beta::HostedEnvironmentFileParam::FileID::OrHash,
                      OpenAI::Beta::HostedEnvironmentFileParam::Inline::OrHash
                    )
                  ]
                ),

                network: T.nilable(OpenAI::Beta::AgentCreateParams::DefaultEnvironment::OpenAIHosted::Network::OrHash),

                packages: T.nilable(OpenAI::Beta::AgentCreateParams::DefaultEnvironment::OpenAIHosted::Packages::OrHash),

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
                    OpenAI::Beta::AgentCreateParams::DefaultEnvironment::OpenAIHosted::ContainerSize::OrSymbol
                  ),
                  desktop: T.nilable(OpenAI::Beta::AgentCreateParams::DefaultEnvironment::OpenAIHosted::Desktop),
                  env: T.nilable(T::Hash[Symbol, String]),
                  files: T.nilable(
                    T::Array[
                      T.any(
                        OpenAI::Beta::HostedEnvironmentFileParam::FileID::OrHash,
                        OpenAI::Beta::HostedEnvironmentFileParam::Inline::OrHash
                      )
                    ]
                  ),
                  network: T.nilable(OpenAI::Beta::AgentCreateParams::DefaultEnvironment::OpenAIHosted::Network),
                  packages: T.nilable(OpenAI::Beta::AgentCreateParams::DefaultEnvironment::OpenAIHosted::Packages),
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
                T.all(Symbol, OpenAI::Beta::AgentCreateParams::DefaultEnvironment::OpenAIHosted::ContainerSize)
              }
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              SMALL = T.let(
                :small,
                OpenAI::Beta::AgentCreateParams::DefaultEnvironment::OpenAIHosted::ContainerSize::TaggedSymbol
              )
              MEDIUM = T.let(
                :medium,
                OpenAI::Beta::AgentCreateParams::DefaultEnvironment::OpenAIHosted::ContainerSize::TaggedSymbol
              )
              LARGE = T.let(
                :large,
                OpenAI::Beta::AgentCreateParams::DefaultEnvironment::OpenAIHosted::ContainerSize::TaggedSymbol
              )

              sig {
                override.returns(
                  T::Array[
                    OpenAI::Beta::AgentCreateParams::DefaultEnvironment::OpenAIHosted::ContainerSize::TaggedSymbol
                  ]
                )
              }
              def self.values
              end
            end

            class Desktop < OpenAI::Internal::Type::BaseModel
              OrHash = T.type_alias do
                T.any(
                  OpenAI::Beta::AgentCreateParams::DefaultEnvironment::OpenAIHosted::Desktop,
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
                  OpenAI::Beta::AgentCreateParams::DefaultEnvironment::OpenAIHosted::Network,
                  OpenAI::Internal::AnyHash
                )
              end

              # The environment's network access mode.
              sig {
                returns(OpenAI::Beta::AgentCreateParams::DefaultEnvironment::OpenAIHosted::Network::Access::OrSymbol)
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

                  access: OpenAI::Beta::AgentCreateParams::DefaultEnvironment::OpenAIHosted::Network::Access::OrSymbol,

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
                    access: OpenAI::Beta::AgentCreateParams::DefaultEnvironment::OpenAIHosted::Network::Access::OrSymbol,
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
                  T.all(Symbol, OpenAI::Beta::AgentCreateParams::DefaultEnvironment::OpenAIHosted::Network::Access)
                }
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                # Allows unrestricted network access.
                ENABLED = T.let(
                  :enabled,
                  OpenAI::Beta::AgentCreateParams::DefaultEnvironment::OpenAIHosted::Network::Access::TaggedSymbol
                )

                # Disables network access.
                DISABLED = T.let(
                  :disabled,
                  OpenAI::Beta::AgentCreateParams::DefaultEnvironment::OpenAIHosted::Network::Access::TaggedSymbol
                )

                # Applies the configured domain restrictions.
                RESTRICTED = T.let(
                  :restricted,
                  OpenAI::Beta::AgentCreateParams::DefaultEnvironment::OpenAIHosted::Network::Access::TaggedSymbol
                )

                sig {
                  override.returns(
                    T::Array[
                      OpenAI::Beta::AgentCreateParams::DefaultEnvironment::OpenAIHosted::Network::Access::TaggedSymbol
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
                  OpenAI::Beta::AgentCreateParams::DefaultEnvironment::OpenAIHosted::Packages,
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

          sig { override.returns(T::Array[OpenAI::Beta::AgentCreateParams::DefaultEnvironment::Variants]) }
          def self.variants
          end

        end

        class Experimental < OpenAI::Internal::Type::BaseModel
          OrHash = T.type_alias do
            T.any(
              OpenAI::Beta::AgentCreateParams::Experimental,
              OpenAI::Internal::AnyHash
            )
          end

          # Whether to give the model periodic current-time reminders. Defaults to false.
          sig { returns(T.nilable(T::Boolean)) }
          attr_reader :time_awareness

          sig { params(time_awareness: T::Boolean).void }
          attr_writer :time_awareness

          # Experimental agent settings. All experimental features default to disabled.
          sig do
            params(

              time_awareness: T::Boolean
            )
              .returns(T.attached_class)
          end
          def self.new(

            # Whether to give the model periodic current-time reminders. Defaults to false.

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

        # The service tier used for model requests. Defaults to `auto`.
        module ServiceTier
          extend OpenAI::Internal::Type::Enum

          TaggedSymbol = T.type_alias { T.all(Symbol, OpenAI::Beta::AgentCreateParams::ServiceTier) }
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          # Selects the service tier automatically.
          AUTO = T.let(:auto, OpenAI::Beta::AgentCreateParams::ServiceTier::TaggedSymbol)

          # Uses the default service tier.
          DEFAULT = T.let(:default, OpenAI::Beta::AgentCreateParams::ServiceTier::TaggedSymbol)

          # Uses the flex service tier.
          FLEX = T.let(:flex, OpenAI::Beta::AgentCreateParams::ServiceTier::TaggedSymbol)

          # Uses the priority service tier.
          PRIORITY = T.let(:priority, OpenAI::Beta::AgentCreateParams::ServiceTier::TaggedSymbol)

          # Uses the fast service tier.
          FAST = T.let(:fast, OpenAI::Beta::AgentCreateParams::ServiceTier::TaggedSymbol)

          # Uses the ultrafast service tier.
          ULTRAFAST = T.let(:ultrafast, OpenAI::Beta::AgentCreateParams::ServiceTier::TaggedSymbol)

          sig { override.returns(T::Array[OpenAI::Beta::AgentCreateParams::ServiceTier::TaggedSymbol]) }
          def self.values
          end
        end

      end

    end

  end
end
