# frozen_string_literal: true

module OpenAI
  module Models
    module Beta
      class BetaResponseConfigurationUpdateItem < OpenAI::Internal::Type::BaseModel
        # @!attribute id
        #   The unique ID of the configuration update item.
        #
        #   @return [String]
        required :id, String

        # @!attribute type
        #   The item type. Always `configuration_update`.
        #
        #   @return [Symbol, :configuration_update]
        required :type, const: :configuration_update

        # @!attribute agent
        #   The agent that produced this item.
        #
        #   @return [OpenAI::Models::Beta::BetaResponseConfigurationUpdateItem::Agent, nil]
        optional :agent, -> { OpenAI::Beta::BetaResponseConfigurationUpdateItem::Agent }

        # @!attribute reasoning
        #   The reasoning configuration applied by this update.
        #
        #   @return [OpenAI::Models::Beta::BetaResponseConfigurationUpdateItem::Reasoning, nil]
        optional :reasoning, -> { OpenAI::Beta::BetaResponseConfigurationUpdateItem::Reasoning }

        # @!attribute text
        #   The text output configuration for subsequent responses.
        #
        #   @return [OpenAI::Models::Beta::BetaResponseConfigurationUpdateItem::Text, nil]
        optional :text, -> { OpenAI::Beta::BetaResponseConfigurationUpdateItem::Text }

        # @!attribute tools
        #   The tool changes made by this update.
        #
        #   @return [OpenAI::Models::Beta::BetaReplaceToolUpdate, OpenAI::Models::Beta::BetaIncrementalToolUpdate, nil]
        optional :tools, union: -> { OpenAI::Beta::BetaToolUpdate }

        # @!method initialize(id:, agent: nil, reasoning: nil, text: nil, tools: nil, type: :configuration_update)
        #   A configuration update for subsequent responses. Each setting stays in effect
        #   until a later update changes it.
        #
        #   @param id [String]
        #     The unique ID of the configuration update item.
        #
        #   @param agent [OpenAI::Models::Beta::BetaResponseConfigurationUpdateItem::Agent]
        #     The agent that produced this item.
        #
        #   @param reasoning [OpenAI::Models::Beta::BetaResponseConfigurationUpdateItem::Reasoning]
        #     The reasoning configuration applied by this update.
        #
        #   @param text [OpenAI::Models::Beta::BetaResponseConfigurationUpdateItem::Text]
        #     The text output configuration for subsequent responses.
        #
        #   @param tools [OpenAI::Models::Beta::BetaReplaceToolUpdate, OpenAI::Models::Beta::BetaIncrementalToolUpdate]
        #     The tool changes made by this update.
        #
        #   @param type [Symbol, :configuration_update]
        #     The item type. Always `configuration_update`.

        # @see OpenAI::Models::Beta::BetaResponseConfigurationUpdateItem#agent
        class Agent < OpenAI::Internal::Type::BaseModel
          # @!attribute agent_name
          #   The canonical name of the agent that produced this item.
          #
          #   @return [String]
          required :agent_name, String

          # @!method initialize(agent_name:)
          #   The agent that produced this item.
          #
          #   @param agent_name [String]
          #     The canonical name of the agent that produced this item.
        end

        # @see OpenAI::Models::Beta::BetaResponseConfigurationUpdateItem#reasoning
        class Reasoning < OpenAI::Internal::Type::BaseModel
          # @!attribute effort
          #   The reasoning effort used for subsequent responses until another configuration
          #   update replaces it.
          #
          #   @return [Symbol, OpenAI::Models::Beta::BetaResponseConfigurationUpdateItem::Reasoning::Effort, nil]
          optional(
            :effort,
            enum: -> { OpenAI::Beta::BetaResponseConfigurationUpdateItem::Reasoning::Effort },
            nil?: true
          )

          # @!attribute experimental
          #
          #   @return [OpenAI::Models::Beta::BetaResponseConfigurationUpdateItem::Reasoning::Experimental, nil]
          optional :experimental, -> { OpenAI::Beta::BetaResponseConfigurationUpdateItem::Reasoning::Experimental }

          # @!method initialize(effort: nil, experimental: nil)
          #   The reasoning configuration applied by this update.
          #
          #   @param effort [Symbol, OpenAI::Models::Beta::BetaResponseConfigurationUpdateItem::Reasoning::Effort, nil]
          #     The reasoning effort used for subsequent responses until another configuration
          #     update replaces it.
          #
          #   @param experimental [OpenAI::Models::Beta::BetaResponseConfigurationUpdateItem::Reasoning::Experimental]

          # The reasoning effort used for subsequent responses until another configuration
          # update replaces it.
          #
          # @see OpenAI::Models::Beta::BetaResponseConfigurationUpdateItem::Reasoning#effort
          module Effort
            extend OpenAI::Internal::Type::Enum

            NONE = :none
            MINIMAL = :minimal
            LOW = :low
            MEDIUM = :medium
            HIGH = :high
            XHIGH = :xhigh
            MAX = :max

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # @see OpenAI::Models::Beta::BetaResponseConfigurationUpdateItem::Reasoning#experimental
          class Experimental < OpenAI::Internal::Type::BaseModel
            # @!attribute persistent
            #   The active deadline setting is `"24h"`. The latest `reasoning_deadline` item in
            #   the conversation gives the exact UTC cutoff.
            #
            #   @return [OpenAI::Models::Beta::BetaResponseConfigurationUpdateItem::Reasoning::Experimental::Persistent]
            required(
              :persistent,
              -> { OpenAI::Beta::BetaResponseConfigurationUpdateItem::Reasoning::Experimental::Persistent }
            )

            # @!method initialize(persistent:)
            #   @param persistent [OpenAI::Models::Beta::BetaResponseConfigurationUpdateItem::Reasoning::Experimental::Persistent]
            #     The active deadline setting is `"24h"`. The latest `reasoning_deadline` item in
            #     the conversation gives the exact UTC cutoff.

            # @see OpenAI::Models::Beta::BetaResponseConfigurationUpdateItem::Reasoning::Experimental#persistent
            class Persistent < OpenAI::Internal::Type::BaseModel
              # @!attribute deadline
              #
              #   @return [Symbol, OpenAI::Models::Beta::BetaResponseConfigurationUpdateItem::Reasoning::Experimental::Persistent::Deadline]
              required(
                :deadline,
                enum: -> {
                  OpenAI::Beta::BetaResponseConfigurationUpdateItem::Reasoning::Experimental::Persistent::Deadline
                }
              )

              # @!method initialize(deadline:)
              #   The active deadline setting is `"24h"`. The latest `reasoning_deadline` item in
              #   the conversation gives the exact UTC cutoff.
              #
              #   @param deadline [Symbol, OpenAI::Models::Beta::BetaResponseConfigurationUpdateItem::Reasoning::Experimental::Persistent::Deadline]

              # @see OpenAI::Models::Beta::BetaResponseConfigurationUpdateItem::Reasoning::Experimental::Persistent#deadline
              module Deadline
                extend OpenAI::Internal::Type::Enum

                DEADLINE_24H = :"24h"

                # @!method self.values
                #   @return [Array<Symbol>]
              end
            end
          end
        end

        # @see OpenAI::Models::Beta::BetaResponseConfigurationUpdateItem#text
        class Text < OpenAI::Internal::Type::BaseModel
          # @!attribute format_
          #   Use a JSON schema for structured output or text to return to plain text.
          #
          #   @return [OpenAI::Models::Beta::BetaResponseConfigurationUpdateItem::Text::Format::Text, OpenAI::Models::Beta::BetaResponseFormatTextJSONSchemaConfig]
          required(
            :format_,
            union: -> { OpenAI::Beta::BetaResponseConfigurationUpdateItem::Text::Format },
            api_name: :format
          )

          # @!method initialize(format_:)
          #   The text output configuration for subsequent responses.
          #
          #   @param format_ [OpenAI::Models::Beta::BetaResponseConfigurationUpdateItem::Text::Format::Text, OpenAI::Models::Beta::BetaResponseFormatTextJSONSchemaConfig]
          #     Use a JSON schema for structured output or text to return to plain text.

          # Use a JSON schema for structured output or text to return to plain text.
          #
          # @see OpenAI::Models::Beta::BetaResponseConfigurationUpdateItem::Text#format_
          module Format
            extend OpenAI::Internal::Type::Union

            discriminator :type

            # Default response format. Used to generate text responses.
            variant :text, -> { OpenAI::Beta::BetaResponseConfigurationUpdateItem::Text::Format::Text }

            # JSON Schema response format. Used to generate structured JSON responses.
            # Learn more about [Structured Outputs](https://developers.openai.com/api/docs/guides/structured-outputs).
            variant :json_schema, -> { OpenAI::Beta::BetaResponseFormatTextJSONSchemaConfig }

            class Text < OpenAI::Internal::Type::BaseModel
              # @!attribute type
              #   The type of response format being defined. Always `text`.
              #
              #   @return [Symbol, :text]
              required :type, const: :text

              # @!method initialize(type: :text)
              #   Default response format. Used to generate text responses.
              #
              #   @param type [Symbol, :text]
              #     The type of response format being defined. Always `text`.
            end

            # @!method self.variants
            #   @return [Array(OpenAI::Models::Beta::BetaResponseConfigurationUpdateItem::Text::Format::Text, OpenAI::Models::Beta::BetaResponseFormatTextJSONSchemaConfig)]
          end
        end
      end
    end

    BetaResponseConfigurationUpdateItem = Beta::BetaResponseConfigurationUpdateItem
  end
end
