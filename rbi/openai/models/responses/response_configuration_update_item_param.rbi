# typed: strong

module OpenAI
  module Models

    module Responses

      class ResponseConfigurationUpdateItemParam < OpenAI::Internal::Type::BaseModel

        OrHash = T.type_alias do
          T.any(
            OpenAI::Responses::ResponseConfigurationUpdateItemParam,
            OpenAI::Internal::AnyHash
          )
        end

        # The item type. Always `configuration_update`.
        sig { returns(Symbol) }
        attr_accessor :type

        # The unique ID of the configuration update item.
        sig { returns(T.nilable(String)) }
        attr_accessor :id

        # Update the reasoning settings.
        sig { returns(T.nilable(OpenAI::Responses::ResponseConfigurationUpdateItemParam::Reasoning)) }
        attr_reader :reasoning

        sig { params(reasoning: OpenAI::Responses::ResponseConfigurationUpdateItemParam::Reasoning::OrHash).void }
        attr_writer :reasoning

        # The text output configuration for subsequent responses.
        sig { returns(T.nilable(OpenAI::Responses::ResponseConfigurationUpdateItemParam::Text)) }
        attr_reader :text

        sig { params(text: OpenAI::Responses::ResponseConfigurationUpdateItemParam::Text::OrHash).void }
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
              T.any(OpenAI::Responses::ReplaceToolUpdate::OrHash, OpenAI::Responses::IncrementalToolUpdate::OrHash)
            )
          )
        }
        attr_reader :tools

        sig {
          params(
            tools: T.any(OpenAI::Responses::ReplaceToolUpdate::OrHash, OpenAI::Responses::IncrementalToolUpdate::OrHash)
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

            reasoning: OpenAI::Responses::ResponseConfigurationUpdateItemParam::Reasoning::OrHash,

            text: OpenAI::Responses::ResponseConfigurationUpdateItemParam::Text::OrHash,

            tools: T.any(OpenAI::Responses::ReplaceToolUpdate::OrHash, OpenAI::Responses::IncrementalToolUpdate::OrHash),

            type: Symbol
          )
            .returns(T.attached_class)
        end
        def self.new(

          # The unique ID of the configuration update item.
          id: nil,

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
              reasoning: OpenAI::Responses::ResponseConfigurationUpdateItemParam::Reasoning,
              text: OpenAI::Responses::ResponseConfigurationUpdateItemParam::Text,
              tools: T.any(
                OpenAI::Responses::ReplaceToolUpdate::OrHash,
                OpenAI::Responses::IncrementalToolUpdate::OrHash
              )
            }
          )
        end
        def to_hash
        end

        class Reasoning < OpenAI::Internal::Type::BaseModel
          OrHash = T.type_alias do
            T.any(
              OpenAI::Responses::ResponseConfigurationUpdateItemParam::Reasoning,
              OpenAI::Internal::AnyHash
            )
          end

          # The reasoning effort to use for subsequent responses until another configuration
          # update replaces it.
          sig { returns(T.nilable(OpenAI::ReasoningEffort::OrSymbol)) }
          attr_accessor :effort

          sig { returns(T.nilable(OpenAI::Responses::ResponseConfigurationUpdateItemParam::Reasoning::Experimental)) }
          attr_reader :experimental

          sig {
            params(
              experimental: OpenAI::Responses::ResponseConfigurationUpdateItemParam::Reasoning::Experimental::OrHash
            )
              .void
          }
          attr_writer :experimental

          # Update the reasoning settings.
          sig do
            params(

              effort: T.nilable(OpenAI::ReasoningEffort::OrSymbol),

              experimental: OpenAI::Responses::ResponseConfigurationUpdateItemParam::Reasoning::Experimental::OrHash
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
                effort: T.nilable(OpenAI::ReasoningEffort::OrSymbol),
                experimental: OpenAI::Responses::ResponseConfigurationUpdateItemParam::Reasoning::Experimental
              }
            )
          end
          def to_hash
          end

          class Experimental < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Responses::ResponseConfigurationUpdateItemParam::Reasoning::Experimental,
                OpenAI::Internal::AnyHash
              )
            end

            # To enable persistent reasoning, set `deadline` to `"24h"`, enable the `clock`
            # tool, and omit `reasoning.effort` or set it to null. Tool results and mid-turn
            # instructions keep the existing deadline. A new user turn after a final answer
            # starts another 24 hours.
            sig {
              returns(
                T.nilable(OpenAI::Responses::ResponseConfigurationUpdateItemParam::Reasoning::Experimental::Persistent)
              )
            }
            attr_reader :persistent

            sig {
              params(
                persistent: OpenAI::Responses::ResponseConfigurationUpdateItemParam::Reasoning::Experimental::Persistent::OrHash
              )
                .void
            }
            attr_writer :persistent

            sig do
              params(

                persistent: OpenAI::Responses::ResponseConfigurationUpdateItemParam::Reasoning::Experimental::Persistent::OrHash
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
                  persistent: OpenAI::Responses::ResponseConfigurationUpdateItemParam::Reasoning::Experimental::Persistent
                }
              )
            end
            def to_hash
            end

            class Persistent < OpenAI::Internal::Type::BaseModel
              OrHash = T.type_alias do
                T.any(
                  OpenAI::Responses::ResponseConfigurationUpdateItemParam::Reasoning::Experimental::Persistent,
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
              OpenAI::Responses::ResponseConfigurationUpdateItemParam::Text,
              OpenAI::Internal::AnyHash
            )
          end

          # Use a JSON schema for structured output or text to return to plain text.
          sig { returns(T.any(OpenAI::ResponseFormatText, OpenAI::Responses::ResponseFormatTextJSONSchemaConfig)) }
          attr_accessor :format_

          # The text output configuration for subsequent responses.
          sig do
            params(

              format_: T.any(
                OpenAI::ResponseFormatText::OrHash,
                OpenAI::Responses::ResponseFormatTextJSONSchemaConfig::OrHash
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
              {format_: T.any(OpenAI::ResponseFormatText, OpenAI::Responses::ResponseFormatTextJSONSchemaConfig)}
            )
          end
          def to_hash
          end

          # Use a JSON schema for structured output or text to return to plain text.
          module Format
            extend OpenAI::Internal::Type::Union

            Variants = T.type_alias {
              T.any(OpenAI::ResponseFormatText, OpenAI::Responses::ResponseFormatTextJSONSchemaConfig)
            }

            sig {
              override.returns(
                T::Array[OpenAI::Responses::ResponseConfigurationUpdateItemParam::Text::Format::Variants]
              )
            }
            def self.variants
            end

          end
        end

      end

    end

  end
end
