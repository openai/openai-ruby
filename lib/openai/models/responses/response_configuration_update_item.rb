# frozen_string_literal: true

module OpenAI
  module Models
    module Responses
      class ResponseConfigurationUpdateItem < OpenAI::Internal::Type::BaseModel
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

        # @!attribute reasoning
        #   The reasoning configuration applied by this update.
        #
        #   @return [OpenAI::Models::Responses::ResponseConfigurationUpdateItem::Reasoning, nil]
        optional :reasoning, -> { OpenAI::Responses::ResponseConfigurationUpdateItem::Reasoning }

        # @!attribute text
        #   The text output configuration for subsequent responses.
        #
        #   @return [OpenAI::Models::Responses::ResponseConfigurationUpdateItem::Text, nil]
        optional :text, -> { OpenAI::Responses::ResponseConfigurationUpdateItem::Text }

        # @!attribute tools
        #   The tool changes made by this update.
        #
        #   @return [OpenAI::Models::Responses::ReplaceToolUpdate, OpenAI::Models::Responses::IncrementalToolUpdate, nil]
        optional :tools, union: -> { OpenAI::Responses::ToolUpdate }

        # @!method initialize(id:, reasoning: nil, text: nil, tools: nil, type: :configuration_update)
        #   A configuration update for subsequent responses. Each setting stays in effect
        #   until a later update changes it.
        #
        #   @param id [String]
        #     The unique ID of the configuration update item.
        #
        #   @param reasoning [OpenAI::Models::Responses::ResponseConfigurationUpdateItem::Reasoning]
        #     The reasoning configuration applied by this update.
        #
        #   @param text [OpenAI::Models::Responses::ResponseConfigurationUpdateItem::Text]
        #     The text output configuration for subsequent responses.
        #
        #   @param tools [OpenAI::Models::Responses::ReplaceToolUpdate, OpenAI::Models::Responses::IncrementalToolUpdate]
        #     The tool changes made by this update.
        #
        #   @param type [Symbol, :configuration_update]
        #     The item type. Always `configuration_update`.

        # @see OpenAI::Models::Responses::ResponseConfigurationUpdateItem#reasoning
        class Reasoning < OpenAI::Internal::Type::BaseModel
          # @!attribute effort
          #   The reasoning effort used for subsequent responses until another configuration
          #   update replaces it.
          #
          #   @return [Symbol, OpenAI::Models::ReasoningEffort, nil]
          optional :effort, enum: -> { OpenAI::ReasoningEffort }, nil?: true

          # @!attribute experimental
          #
          #   @return [OpenAI::Models::Responses::ResponseConfigurationUpdateItem::Reasoning::Experimental, nil]
          optional :experimental, -> { OpenAI::Responses::ResponseConfigurationUpdateItem::Reasoning::Experimental }

          # @!method initialize(effort: nil, experimental: nil)
          #   The reasoning configuration applied by this update.
          #
          #   @param effort [Symbol, OpenAI::Models::ReasoningEffort, nil]
          #     The reasoning effort used for subsequent responses until another configuration
          #     update replaces it.
          #
          #   @param experimental [OpenAI::Models::Responses::ResponseConfigurationUpdateItem::Reasoning::Experimental]

          # @see OpenAI::Models::Responses::ResponseConfigurationUpdateItem::Reasoning#experimental
          class Experimental < OpenAI::Internal::Type::BaseModel
            # @!attribute persistent
            #   The active deadline setting is `"24h"`. The latest `reasoning_deadline` item in
            #   the conversation gives the exact UTC cutoff.
            #
            #   @return [OpenAI::Models::Responses::ResponseConfigurationUpdateItem::Reasoning::Experimental::Persistent]
            required(
              :persistent,
              -> { OpenAI::Responses::ResponseConfigurationUpdateItem::Reasoning::Experimental::Persistent }
            )

            # @!method initialize(persistent:)
            #   @param persistent [OpenAI::Models::Responses::ResponseConfigurationUpdateItem::Reasoning::Experimental::Persistent]
            #     The active deadline setting is `"24h"`. The latest `reasoning_deadline` item in
            #     the conversation gives the exact UTC cutoff.

            # @see OpenAI::Models::Responses::ResponseConfigurationUpdateItem::Reasoning::Experimental#persistent
            class Persistent < OpenAI::Internal::Type::BaseModel
              # @!attribute deadline
              #
              #   @return [Symbol, OpenAI::Models::Responses::ResponseConfigurationUpdateItem::Reasoning::Experimental::Persistent::Deadline]
              required(
                :deadline,
                enum: -> {
                  OpenAI::Responses::ResponseConfigurationUpdateItem::Reasoning::Experimental::Persistent::Deadline
                }
              )

              # @!method initialize(deadline:)
              #   The active deadline setting is `"24h"`. The latest `reasoning_deadline` item in
              #   the conversation gives the exact UTC cutoff.
              #
              #   @param deadline [Symbol, OpenAI::Models::Responses::ResponseConfigurationUpdateItem::Reasoning::Experimental::Persistent::Deadline]

              # @see OpenAI::Models::Responses::ResponseConfigurationUpdateItem::Reasoning::Experimental::Persistent#deadline
              module Deadline
                extend OpenAI::Internal::Type::Enum

                DEADLINE_24H = :"24h"

                # @!method self.values
                #   @return [Array<Symbol>]
              end
            end
          end
        end

        # @see OpenAI::Models::Responses::ResponseConfigurationUpdateItem#text
        class Text < OpenAI::Internal::Type::BaseModel
          # @!attribute format_
          #   Use a JSON schema for structured output or text to return to plain text.
          #
          #   @return [OpenAI::Models::ResponseFormatText, OpenAI::Models::Responses::ResponseFormatTextJSONSchemaConfig]
          required(
            :format_,
            union: -> { OpenAI::Responses::ResponseConfigurationUpdateItem::Text::Format },
            api_name: :format
          )

          # @!method initialize(format_:)
          #   The text output configuration for subsequent responses.
          #
          #   @param format_ [OpenAI::Models::ResponseFormatText, OpenAI::Models::Responses::ResponseFormatTextJSONSchemaConfig]
          #     Use a JSON schema for structured output or text to return to plain text.

          # Use a JSON schema for structured output or text to return to plain text.
          #
          # @see OpenAI::Models::Responses::ResponseConfigurationUpdateItem::Text#format_
          module Format
            extend OpenAI::Internal::Type::Union

            discriminator :type

            # Default response format. Used to generate text responses.
            variant :text, -> { OpenAI::ResponseFormatText }

            # JSON Schema response format. Used to generate structured JSON responses.
            # Learn more about [Structured Outputs](https://developers.openai.com/api/docs/guides/structured-outputs).
            variant :json_schema, -> { OpenAI::Responses::ResponseFormatTextJSONSchemaConfig }

            # @!method self.variants
            #   @return [Array(OpenAI::Models::ResponseFormatText, OpenAI::Models::Responses::ResponseFormatTextJSONSchemaConfig)]
          end
        end
      end
    end
  end
end
