# frozen_string_literal: true

module OpenAI
  module Models
    module Responses
      class ResponseConfigurationUpdateItemParam < OpenAI::Internal::Type::BaseModel
        # @!attribute type
        #   The item type. Always `configuration_update`.
        #
        #   @return [Symbol, :configuration_update]
        required :type, const: :configuration_update

        # @!attribute id
        #   The unique ID of the configuration update item.
        #
        #   @return [String, nil]
        optional :id, String, nil?: true

        # @!attribute reasoning
        #   Update the reasoning settings.
        #
        #   @return [OpenAI::Models::Responses::ResponseConfigurationUpdateItemParam::Reasoning, nil]
        optional :reasoning, -> { OpenAI::Responses::ResponseConfigurationUpdateItemParam::Reasoning }

        # @!attribute text
        #   The text output configuration for subsequent responses.
        #
        #   @return [OpenAI::Models::Responses::ResponseConfigurationUpdateItemParam::Text, nil]
        optional :text, -> { OpenAI::Responses::ResponseConfigurationUpdateItemParam::Text }

        # @!attribute tools
        #   On supported models, change which tools are available from this point in the
        #   conversation. Use `add` or `remove`, or both for different tools. Use `replace`
        #   on its own. For an existing MCP server, use references to enable or disable
        #   methods. To change the server configuration, declare a new `server_label`. Keep
        #   the top-level `tools` and earlier input items unchanged so the API can reuse the
        #   cached prompt prefix.
        #
        #   @return [OpenAI::Models::Responses::ReplaceToolUpdate, OpenAI::Models::Responses::IncrementalToolUpdate, nil]
        optional :tools, union: -> { OpenAI::Responses::ToolUpdate }

        # @!method initialize(id: nil, reasoning: nil, text: nil, tools: nil, type: :configuration_update)
        #   An update to the conversation's response configuration. Supply one or more of
        #   `reasoning`, `text`, and `tools`. Each setting stays in effect until a later
        #   update changes it.
        #
        #   @param id [String, nil]
        #     The unique ID of the configuration update item.
        #
        #   @param reasoning [OpenAI::Models::Responses::ResponseConfigurationUpdateItemParam::Reasoning]
        #     Update the reasoning settings.
        #
        #   @param text [OpenAI::Models::Responses::ResponseConfigurationUpdateItemParam::Text]
        #     The text output configuration for subsequent responses.
        #
        #   @param tools [OpenAI::Models::Responses::ReplaceToolUpdate, OpenAI::Models::Responses::IncrementalToolUpdate]
        #     On supported models, change which tools are available from this point in the
        #     conversation. Use `add` or `remove`, or both for different tools. Use `replace`
        #     on its own. For an existing MCP server, use references to enable or disable
        #     methods. To change the server configuration, declare a new `server_label`. Keep
        #     the top-level `tools` and earlier input items unchanged so the API can reuse the
        #     cached prompt prefix.
        #
        #   @param type [Symbol, :configuration_update]
        #     The item type. Always `configuration_update`.

        # @see OpenAI::Models::Responses::ResponseConfigurationUpdateItemParam#reasoning
        class Reasoning < OpenAI::Internal::Type::BaseModel
          # @!attribute effort
          #   The reasoning effort to use for subsequent responses until another configuration
          #   update replaces it.
          #
          #   @return [Symbol, OpenAI::Models::ReasoningEffort, nil]
          optional :effort, enum: -> { OpenAI::ReasoningEffort }, nil?: true

          # @!attribute experimental
          #
          #   @return [OpenAI::Models::Responses::ResponseConfigurationUpdateItemParam::Reasoning::Experimental, nil]
          optional(
            :experimental,
            -> { OpenAI::Responses::ResponseConfigurationUpdateItemParam::Reasoning::Experimental }
          )

          # @!method initialize(effort: nil, experimental: nil)
          #   Update the reasoning settings.
          #
          #   @param effort [Symbol, OpenAI::Models::ReasoningEffort, nil]
          #     The reasoning effort to use for subsequent responses until another configuration
          #     update replaces it.
          #
          #   @param experimental [OpenAI::Models::Responses::ResponseConfigurationUpdateItemParam::Reasoning::Experimental]

          # @see OpenAI::Models::Responses::ResponseConfigurationUpdateItemParam::Reasoning#experimental
          class Experimental < OpenAI::Internal::Type::BaseModel
            # @!attribute persistent
            #   To enable persistent reasoning, set `deadline` to `"24h"`, enable the `clock`
            #   tool, and omit `reasoning.effort` or set it to null. Tool results and mid-turn
            #   instructions keep the existing deadline. A new user turn after a final answer
            #   starts another 24 hours.
            #
            #   @return [OpenAI::Models::Responses::ResponseConfigurationUpdateItemParam::Reasoning::Experimental::Persistent, nil]
            optional(
              :persistent,
              -> { OpenAI::Responses::ResponseConfigurationUpdateItemParam::Reasoning::Experimental::Persistent }
            )

            # @!method initialize(persistent: nil)
            #   @param persistent [OpenAI::Models::Responses::ResponseConfigurationUpdateItemParam::Reasoning::Experimental::Persistent]
            #     To enable persistent reasoning, set `deadline` to `"24h"`, enable the `clock`
            #     tool, and omit `reasoning.effort` or set it to null. Tool results and mid-turn
            #     instructions keep the existing deadline. A new user turn after a final answer
            #     starts another 24 hours.

            # @see OpenAI::Models::Responses::ResponseConfigurationUpdateItemParam::Reasoning::Experimental#persistent
            class Persistent < OpenAI::Internal::Type::BaseModel
              # @!attribute deadline
              #   Allow up to 24 hours for the turn, including time spent waiting for tools. The
              #   `reasoning_deadline` item records the exact UTC cutoff.
              #
              #   @return [Symbol, :"24h"]
              required :deadline, const: :"24h"

              # @!method initialize(deadline: :"24h")
              #   To enable persistent reasoning, set `deadline` to `"24h"`, enable the `clock`
              #   tool, and omit `reasoning.effort` or set it to null. Tool results and mid-turn
              #   instructions keep the existing deadline. A new user turn after a final answer
              #   starts another 24 hours.
              #
              #   @param deadline [Symbol, :"24h"]
              #     Allow up to 24 hours for the turn, including time spent waiting for tools. The
              #     `reasoning_deadline` item records the exact UTC cutoff.
            end
          end
        end

        # @see OpenAI::Models::Responses::ResponseConfigurationUpdateItemParam#text
        class Text < OpenAI::Internal::Type::BaseModel
          # @!attribute format_
          #   Use a JSON schema for structured output or text to return to plain text.
          #
          #   @return [OpenAI::Models::ResponseFormatText, OpenAI::Models::Responses::ResponseFormatTextJSONSchemaConfig]
          required(
            :format_,
            union: -> { OpenAI::Responses::ResponseConfigurationUpdateItemParam::Text::Format },
            api_name: :format
          )

          # @!method initialize(format_:)
          #   The text output configuration for subsequent responses.
          #
          #   @param format_ [OpenAI::Models::ResponseFormatText, OpenAI::Models::Responses::ResponseFormatTextJSONSchemaConfig]
          #     Use a JSON schema for structured output or text to return to plain text.

          # Use a JSON schema for structured output or text to return to plain text.
          #
          # @see OpenAI::Models::Responses::ResponseConfigurationUpdateItemParam::Text#format_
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
