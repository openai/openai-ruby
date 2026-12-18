# typed: strong

module OpenAI
  module Models

    BetaResponseConfigurationUpdateItemParam = Beta::BetaResponseConfigurationUpdateItemParam

    module Beta

      class BetaResponseConfigurationUpdateItemParam < OpenAI::Internal::Type::BaseModel

        OrHash = T.type_alias do
          T.any(
            OpenAI::Beta::BetaResponseConfigurationUpdateItemParam,
            OpenAI::Internal::AnyHash
          )
        end

        # The item type. Always `configuration_update`.
        sig { returns(Symbol) }
        attr_accessor :type

        # The unique ID of the configuration update item.
        sig { returns(T.nilable(String)) }
        attr_accessor :id

        # The agent that produced this item.
        sig { returns(T.nilable(OpenAI::Beta::BetaResponseConfigurationUpdateItemParam::Agent)) }
        attr_reader :agent

        sig { params(agent: T.nilable(OpenAI::Beta::BetaResponseConfigurationUpdateItemParam::Agent::OrHash)).void }
        attr_writer :agent

        # Update the reasoning settings.
        sig { returns(T.nilable(OpenAI::Beta::BetaResponseConfigurationUpdateItemParam::Reasoning)) }
        attr_reader :reasoning

        sig { params(reasoning: OpenAI::Beta::BetaResponseConfigurationUpdateItemParam::Reasoning::OrHash).void }
        attr_writer :reasoning

        # The text output configuration for subsequent responses.
        sig { returns(T.nilable(OpenAI::Beta::BetaResponseConfigurationUpdateItemParam::Text)) }
        attr_reader :text

        sig { params(text: OpenAI::Beta::BetaResponseConfigurationUpdateItemParam::Text::OrHash).void }
        attr_writer :text

        # On supported models, change which tools are available from this point in the
        # conversation. Use `add` or `remove`, or both for different tools. Use `replace`
        # on its own. For an existing MCP server, use references to enable or disable
        # methods. To change the server configuration, declare a new `server_label`. Keep
        # the top-level `tools` and earlier input items unchanged so the API can reuse the
        # cached prompt prefix.
        sig {
          returns(
            T.nilable(
              T.any(OpenAI::Beta::BetaReplaceToolUpdate::OrHash, OpenAI::Beta::BetaIncrementalToolUpdate::OrHash)
            )
          )
        }
        attr_reader :tools

        sig {
          params(
            tools: T.any(OpenAI::Beta::BetaReplaceToolUpdate::OrHash, OpenAI::Beta::BetaIncrementalToolUpdate::OrHash)
          )
            .void
        }
        attr_writer :tools

        # An update to the conversation's response configuration. Supply one or more of
        # `reasoning`, `text`, and `tools`. Each setting stays in effect until a later
        # update changes it.
        sig do
          params(

            id: T.nilable(String),

            agent: T.nilable(OpenAI::Beta::BetaResponseConfigurationUpdateItemParam::Agent::OrHash),

            reasoning: OpenAI::Beta::BetaResponseConfigurationUpdateItemParam::Reasoning::OrHash,

            text: OpenAI::Beta::BetaResponseConfigurationUpdateItemParam::Text::OrHash,

            tools: T.any(OpenAI::Beta::BetaReplaceToolUpdate::OrHash, OpenAI::Beta::BetaIncrementalToolUpdate::OrHash),

            type: Symbol
          )
            .returns(T.attached_class)
        end
        def self.new(

          # The unique ID of the configuration update item.
          id: nil,

          # The agent that produced this item.
          agent: nil,

          # Update the reasoning settings.
          reasoning: nil,

          # The text output configuration for subsequent responses.
          text: nil,

          # On supported models, change which tools are available from this point in the
          # conversation. Use `add` or `remove`, or both for different tools. Use `replace`
          # on its own. For an existing MCP server, use references to enable or disable
          # methods. To change the server configuration, declare a new `server_label`. Keep
          # the top-level `tools` and earlier input items unchanged so the API can reuse the
          # cached prompt prefix.
          tools: nil,

          # The item type. Always `configuration_update`.

          type: :configuration_update
        )
        end

        sig do
          override.returns(
            {
              type: Symbol,
              id: T.nilable(String),
              agent: T.nilable(OpenAI::Beta::BetaResponseConfigurationUpdateItemParam::Agent),
              reasoning: OpenAI::Beta::BetaResponseConfigurationUpdateItemParam::Reasoning,
              text: OpenAI::Beta::BetaResponseConfigurationUpdateItemParam::Text,
              tools: T.any(OpenAI::Beta::BetaReplaceToolUpdate::OrHash, OpenAI::Beta::BetaIncrementalToolUpdate::OrHash)
            }
          )
        end
        def to_hash
        end

        class Agent < OpenAI::Internal::Type::BaseModel
          OrHash = T.type_alias do
            T.any(
              OpenAI::Beta::BetaResponseConfigurationUpdateItemParam::Agent,
              OpenAI::Internal::AnyHash
            )
          end

          # The canonical name of the agent that produced this item.
          sig { returns(String) }
          attr_accessor :agent_name

          # The agent that produced this item.
          sig do
            params(

              agent_name: String
            )
              .returns(T.attached_class)
          end
          def self.new(

            # The canonical name of the agent that produced this item.

            agent_name:
          )
          end

          sig do
            override.returns(
              {agent_name: String}
            )
          end
          def to_hash
          end

        end

        class Reasoning < OpenAI::Internal::Type::BaseModel
          OrHash = T.type_alias do
            T.any(
              OpenAI::Beta::BetaResponseConfigurationUpdateItemParam::Reasoning,
              OpenAI::Internal::AnyHash
            )
          end

          # The reasoning effort to use for subsequent responses until another configuration
          # update replaces it.
          sig {
            returns(T.nilable(OpenAI::Beta::BetaResponseConfigurationUpdateItemParam::Reasoning::Effort::OrSymbol))
          }
          attr_accessor :effort

          sig { returns(T.nilable(OpenAI::Beta::BetaResponseConfigurationUpdateItemParam::Reasoning::Experimental)) }
          attr_reader :experimental

          sig {
            params(
              experimental: OpenAI::Beta::BetaResponseConfigurationUpdateItemParam::Reasoning::Experimental::OrHash
            )
              .void
          }
          attr_writer :experimental

          # Update the reasoning settings.
          sig do
            params(

              effort: T.nilable(OpenAI::Beta::BetaResponseConfigurationUpdateItemParam::Reasoning::Effort::OrSymbol),

              experimental: OpenAI::Beta::BetaResponseConfigurationUpdateItemParam::Reasoning::Experimental::OrHash
            )
              .returns(T.attached_class)
          end
          def self.new(

            # The reasoning effort to use for subsequent responses until another configuration
            # update replaces it.
            effort: nil,

            experimental: nil
          )
          end

          sig do
            override.returns(
              {
                effort: T.nilable(OpenAI::Beta::BetaResponseConfigurationUpdateItemParam::Reasoning::Effort::OrSymbol),
                experimental: OpenAI::Beta::BetaResponseConfigurationUpdateItemParam::Reasoning::Experimental
              }
            )
          end
          def to_hash
          end

          # The reasoning effort to use for subsequent responses until another configuration
          # update replaces it.
          module Effort
            extend OpenAI::Internal::Type::Enum

            TaggedSymbol = T.type_alias {
              T.all(Symbol, OpenAI::Beta::BetaResponseConfigurationUpdateItemParam::Reasoning::Effort)
            }
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            NONE = T.let(:none, OpenAI::Beta::BetaResponseConfigurationUpdateItemParam::Reasoning::Effort::TaggedSymbol)
            MINIMAL = T.let(
              :minimal,
              OpenAI::Beta::BetaResponseConfigurationUpdateItemParam::Reasoning::Effort::TaggedSymbol
            )
            LOW = T.let(:low, OpenAI::Beta::BetaResponseConfigurationUpdateItemParam::Reasoning::Effort::TaggedSymbol)
            MEDIUM = T.let(
              :medium,
              OpenAI::Beta::BetaResponseConfigurationUpdateItemParam::Reasoning::Effort::TaggedSymbol
            )
            HIGH = T.let(:high, OpenAI::Beta::BetaResponseConfigurationUpdateItemParam::Reasoning::Effort::TaggedSymbol)
            XHIGH = T.let(
              :xhigh,
              OpenAI::Beta::BetaResponseConfigurationUpdateItemParam::Reasoning::Effort::TaggedSymbol
            )
            MAX = T.let(:max, OpenAI::Beta::BetaResponseConfigurationUpdateItemParam::Reasoning::Effort::TaggedSymbol)

            sig {
              override.returns(
                T::Array[OpenAI::Beta::BetaResponseConfigurationUpdateItemParam::Reasoning::Effort::TaggedSymbol]
              )
            }
            def self.values
            end
          end

          class Experimental < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Beta::BetaResponseConfigurationUpdateItemParam::Reasoning::Experimental,
                OpenAI::Internal::AnyHash
              )
            end

            # To enable persistent reasoning, set `deadline` to `"24h"`, enable the `clock`
            # tool, and omit `reasoning.effort` or set it to null. Tool results and mid-turn
            # instructions keep the existing deadline. A new user turn after a final answer
            # starts another 24 hours.
            sig {
              returns(
                T.nilable(OpenAI::Beta::BetaResponseConfigurationUpdateItemParam::Reasoning::Experimental::Persistent)
              )
            }
            attr_reader :persistent

            sig {
              params(
                persistent: OpenAI::Beta::BetaResponseConfigurationUpdateItemParam::Reasoning::Experimental::Persistent::OrHash
              )
                .void
            }
            attr_writer :persistent

            sig do
              params(

                persistent: OpenAI::Beta::BetaResponseConfigurationUpdateItemParam::Reasoning::Experimental::Persistent::OrHash
              )
                .returns(T.attached_class)
            end
            def self.new(

              # To enable persistent reasoning, set `deadline` to `"24h"`, enable the `clock`
              # tool, and omit `reasoning.effort` or set it to null. Tool results and mid-turn
              # instructions keep the existing deadline. A new user turn after a final answer
              # starts another 24 hours.

              persistent: nil
            )
            end

            sig do
              override.returns(
                {
                  persistent: OpenAI::Beta::BetaResponseConfigurationUpdateItemParam::Reasoning::Experimental::Persistent
                }
              )
            end
            def to_hash
            end

            class Persistent < OpenAI::Internal::Type::BaseModel
              OrHash = T.type_alias do
                T.any(
                  OpenAI::Beta::BetaResponseConfigurationUpdateItemParam::Reasoning::Experimental::Persistent,
                  OpenAI::Internal::AnyHash
                )
              end

              # Allow up to 24 hours for the turn, including time spent waiting for tools. The
              # `reasoning_deadline` item records the exact UTC cutoff.
              sig { returns(Symbol) }
              attr_accessor :deadline

              # To enable persistent reasoning, set `deadline` to `"24h"`, enable the `clock`
              # tool, and omit `reasoning.effort` or set it to null. Tool results and mid-turn
              # instructions keep the existing deadline. A new user turn after a final answer
              # starts another 24 hours.
              sig do
                params(

                  deadline: Symbol
                )
                  .returns(T.attached_class)
              end
              def self.new(

                # Allow up to 24 hours for the turn, including time spent waiting for tools. The
                # `reasoning_deadline` item records the exact UTC cutoff.

                deadline: :"24h"
              )
              end

              sig do
                override.returns(
                  {deadline: Symbol}
                )
              end
              def to_hash
              end

            end
          end
        end

        class Text < OpenAI::Internal::Type::BaseModel
          OrHash = T.type_alias do
            T.any(
              OpenAI::Beta::BetaResponseConfigurationUpdateItemParam::Text,
              OpenAI::Internal::AnyHash
            )
          end

          # Use a JSON schema for structured output or text to return to plain text.
          sig {
            returns(
              T.any(
                OpenAI::Beta::BetaResponseConfigurationUpdateItemParam::Text::Format::Text,
                OpenAI::Beta::BetaResponseFormatTextJSONSchemaConfig
              )
            )
          }
          attr_accessor :format_

          # The text output configuration for subsequent responses.
          sig do
            params(

              format_: T.any(
                OpenAI::Beta::BetaResponseConfigurationUpdateItemParam::Text::Format::Text::OrHash,
                OpenAI::Beta::BetaResponseFormatTextJSONSchemaConfig::OrHash
              )
            )
              .returns(T.attached_class)
          end
          def self.new(

            # Use a JSON schema for structured output or text to return to plain text.

            format_:
          )
          end

          sig do
            override.returns(
              {
                format_: T.any(
                  OpenAI::Beta::BetaResponseConfigurationUpdateItemParam::Text::Format::Text,
                  OpenAI::Beta::BetaResponseFormatTextJSONSchemaConfig
                )
              }
            )
          end
          def to_hash
          end

          # Use a JSON schema for structured output or text to return to plain text.
          module Format
            extend OpenAI::Internal::Type::Union

            Variants = T.type_alias {
              T.any(
                OpenAI::Beta::BetaResponseConfigurationUpdateItemParam::Text::Format::Text,
                OpenAI::Beta::BetaResponseFormatTextJSONSchemaConfig
              )
            }

            class Text < OpenAI::Internal::Type::BaseModel
              OrHash = T.type_alias do
                T.any(
                  OpenAI::Beta::BetaResponseConfigurationUpdateItemParam::Text::Format::Text,
                  OpenAI::Internal::AnyHash
                )
              end

              # The type of response format being defined. Always `text`.
              sig { returns(Symbol) }
              attr_accessor :type

              # Default response format. Used to generate text responses.
              sig do
                params(

                  type: Symbol
                )
                  .returns(T.attached_class)
              end
              def self.new(

                # The type of response format being defined. Always `text`.

                type: :text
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

            sig {
              override.returns(T::Array[OpenAI::Beta::BetaResponseConfigurationUpdateItemParam::Text::Format::Variants])
            }
            def self.variants
            end

          end
        end

      end

    end

  end
end
