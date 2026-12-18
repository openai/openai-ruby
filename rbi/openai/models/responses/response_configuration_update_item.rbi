# typed: strong

module OpenAI
  module Models

    module Responses

      class ResponseConfigurationUpdateItem < OpenAI::Internal::Type::BaseModel

        OrHash = T.type_alias do
          T.any(
            OpenAI::Responses::ResponseConfigurationUpdateItem,
            OpenAI::Internal::AnyHash
          )
        end

        # The unique ID of the configuration update item.
        sig { returns(String) }
        attr_accessor :id

        # The item type. Always `configuration_update`.
        sig { returns(Symbol) }
        attr_accessor :type

        # The reasoning configuration applied by this update.
        sig { returns(T.nilable(OpenAI::Responses::ResponseConfigurationUpdateItem::Reasoning)) }
        attr_reader :reasoning

        sig { params(reasoning: OpenAI::Responses::ResponseConfigurationUpdateItem::Reasoning::OrHash).void }
        attr_writer :reasoning

        # The text output configuration for subsequent responses.
        sig { returns(T.nilable(OpenAI::Responses::ResponseConfigurationUpdateItem::Text)) }
        attr_reader :text

        sig { params(text: OpenAI::Responses::ResponseConfigurationUpdateItem::Text::OrHash).void }
        attr_writer :text

        # The tool changes made by this update.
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

        # A configuration update for subsequent responses. Each setting stays in effect
        # until a later update changes it.
        sig do
          params(

            id: String,

            reasoning: OpenAI::Responses::ResponseConfigurationUpdateItem::Reasoning::OrHash,

            text: OpenAI::Responses::ResponseConfigurationUpdateItem::Text::OrHash,

            tools: T.any(OpenAI::Responses::ReplaceToolUpdate::OrHash, OpenAI::Responses::IncrementalToolUpdate::OrHash),

            type: Symbol
          )
            .returns(T.attached_class)
        end
        def self.new(

          # The unique ID of the configuration update item.
          id:,

          # The reasoning configuration applied by this update.
          reasoning: nil,

          # The text output configuration for subsequent responses.
          text: nil,

          # The tool changes made by this update.
          tools: nil,

          # The item type. Always `configuration_update`.

          type: :configuration_update
        )
        end

        sig do
          override.returns(
            {
              id: String,
              type: Symbol,
              reasoning: OpenAI::Responses::ResponseConfigurationUpdateItem::Reasoning,
              text: OpenAI::Responses::ResponseConfigurationUpdateItem::Text,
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
              OpenAI::Responses::ResponseConfigurationUpdateItem::Reasoning,
              OpenAI::Internal::AnyHash
            )
          end

          # The reasoning effort used for subsequent responses until another configuration
          # update replaces it.
          sig { returns(T.nilable(OpenAI::ReasoningEffort::OrSymbol)) }
          attr_accessor :effort

          sig { returns(T.nilable(OpenAI::Responses::ResponseConfigurationUpdateItem::Reasoning::Experimental)) }
          attr_reader :experimental

          sig {
            params(experimental: OpenAI::Responses::ResponseConfigurationUpdateItem::Reasoning::Experimental::OrHash)
              .void
          }
          attr_writer :experimental

          # The reasoning configuration applied by this update.
          sig do
            params(

              effort: T.nilable(OpenAI::ReasoningEffort::OrSymbol),

              experimental: OpenAI::Responses::ResponseConfigurationUpdateItem::Reasoning::Experimental::OrHash
            )
              .returns(T.attached_class)
          end
          def self.new(

            # The reasoning effort used for subsequent responses until another configuration
            # update replaces it.
            effort: nil,

            experimental: nil
          )
          end

          sig do
            override.returns(
              {
                effort: T.nilable(OpenAI::ReasoningEffort::OrSymbol),
                experimental: OpenAI::Responses::ResponseConfigurationUpdateItem::Reasoning::Experimental
              }
            )
          end
          def to_hash
          end

          class Experimental < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Responses::ResponseConfigurationUpdateItem::Reasoning::Experimental,
                OpenAI::Internal::AnyHash
              )
            end

            # The active deadline setting is `"24h"`. The latest `reasoning_deadline` item in
            # the conversation gives the exact UTC cutoff.
            sig { returns(OpenAI::Responses::ResponseConfigurationUpdateItem::Reasoning::Experimental::Persistent) }
            attr_reader :persistent

            sig {
              params(
                persistent: OpenAI::Responses::ResponseConfigurationUpdateItem::Reasoning::Experimental::Persistent::OrHash
              )
                .void
            }
            attr_writer :persistent

            sig do
              params(

                persistent: OpenAI::Responses::ResponseConfigurationUpdateItem::Reasoning::Experimental::Persistent::OrHash
              )
                .returns(T.attached_class)
            end
            def self.new(

              # The active deadline setting is `"24h"`. The latest `reasoning_deadline` item in
              # the conversation gives the exact UTC cutoff.

              persistent:
            )
            end

            sig do
              override.returns(
                {persistent: OpenAI::Responses::ResponseConfigurationUpdateItem::Reasoning::Experimental::Persistent}
              )
            end
            def to_hash
            end

            class Persistent < OpenAI::Internal::Type::BaseModel
              OrHash = T.type_alias do
                T.any(
                  OpenAI::Responses::ResponseConfigurationUpdateItem::Reasoning::Experimental::Persistent,
                  OpenAI::Internal::AnyHash
                )
              end

              sig {
                returns(
                  OpenAI::Responses::ResponseConfigurationUpdateItem::Reasoning::Experimental::Persistent::Deadline::TaggedSymbol
                )
              }
              attr_accessor :deadline

              # The active deadline setting is `"24h"`. The latest `reasoning_deadline` item in
              # the conversation gives the exact UTC cutoff.
              sig do
                params(

                  deadline: OpenAI::Responses::ResponseConfigurationUpdateItem::Reasoning::Experimental::Persistent::Deadline::OrSymbol
                )
                  .returns(T.attached_class)
              end
              def self.new(

                deadline:
              )
              end

              sig do
                override.returns(
                  {
                    deadline: OpenAI::Responses::ResponseConfigurationUpdateItem::Reasoning::Experimental::Persistent::Deadline::TaggedSymbol
                  }
                )
              end
              def to_hash
              end

              module Deadline
                extend OpenAI::Internal::Type::Enum

                TaggedSymbol = T.type_alias {
                  T.all(
                    Symbol,
                    OpenAI::Responses::ResponseConfigurationUpdateItem::Reasoning::Experimental::Persistent::Deadline
                  )
                }
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                DEADLINE_24H = T.let(
                  :"24h",
                  OpenAI::Responses::ResponseConfigurationUpdateItem::Reasoning::Experimental::Persistent::Deadline::TaggedSymbol
                )

                sig {
                  override.returns(
                    T::Array[
                      OpenAI::Responses::ResponseConfigurationUpdateItem::Reasoning::Experimental::Persistent::Deadline::TaggedSymbol
                    ]
                  )
                }
                def self.values
                end
              end
            end
          end
        end

        class Text < OpenAI::Internal::Type::BaseModel
          OrHash = T.type_alias do
            T.any(
              OpenAI::Responses::ResponseConfigurationUpdateItem::Text,
              OpenAI::Internal::AnyHash
            )
          end

          # Use a JSON schema for structured output or text to return to plain text.
          sig { returns(OpenAI::Responses::ResponseConfigurationUpdateItem::Text::Format::Variants) }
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
              {format_: OpenAI::Responses::ResponseConfigurationUpdateItem::Text::Format::Variants}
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
              override.returns(T::Array[OpenAI::Responses::ResponseConfigurationUpdateItem::Text::Format::Variants])
            }
            def self.variants
            end

          end
        end

      end

    end

  end
end
