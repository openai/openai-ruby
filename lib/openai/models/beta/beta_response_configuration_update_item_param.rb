# frozen_string_literal: true

module OpenAI
  module Models
    module Beta
      class BetaResponseConfigurationUpdateItemParam < OpenAI::Internal::Type::BaseModel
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

        # @!attribute agent
        #   The agent that produced this item.
        #
        #   @return [OpenAI::Models::Beta::BetaResponseConfigurationUpdateItemParam::Agent, nil]
        optional :agent, -> { OpenAI::Beta::BetaResponseConfigurationUpdateItemParam::Agent }, nil?: true

        # @!attribute reasoning
        #   Update the reasoning settings.
        #
        #   @return [OpenAI::Models::Beta::BetaResponseConfigurationUpdateItemParam::Reasoning, nil]
        optional :reasoning, -> { OpenAI::Beta::BetaResponseConfigurationUpdateItemParam::Reasoning }

        # @!attribute text
        #   The text output configuration for subsequent responses.
        #
        #   @return [OpenAI::Models::Beta::BetaResponseConfigurationUpdateItemParam::Text, nil]
        optional :text, -> { OpenAI::Beta::BetaResponseConfigurationUpdateItemParam::Text }

        # @!attribute tools
        #   On supported models, change which tools are available from this point in the
        #   conversation. Use `add` or `remove`, or both for different tools. Use `replace`
        #   on its own. For an existing MCP server, use references to enable or disable
        #   methods. To change the server configuration, declare a new `server_label`. Keep
        #   the top-level `tools` and earlier input items unchanged so the API can reuse the
        #   cached prompt prefix.
        #
        #   @return [OpenAI::Models::Beta::BetaReplaceToolUpdate, OpenAI::Models::Beta::BetaIncrementalToolUpdate, nil]
        optional :tools, union: -> { OpenAI::Beta::BetaToolUpdate }

        # @!method initialize(id: nil, agent: nil, reasoning: nil, text: nil, tools: nil, type: :configuration_update)
        #   An update to the conversation's response configuration. Supply one or more of
        #   `reasoning`, `text`, and `tools`. Each setting stays in effect until a later
        #   update changes it.
        #
        #   @param id [String, nil]
        #     The unique ID of the configuration update item.
        #
        #   @param agent [OpenAI::Models::Beta::BetaResponseConfigurationUpdateItemParam::Agent, nil]
        #     The agent that produced this item.
        #
        #   @param reasoning [OpenAI::Models::Beta::BetaResponseConfigurationUpdateItemParam::Reasoning]
        #     Update the reasoning settings.
        #
        #   @param text [OpenAI::Models::Beta::BetaResponseConfigurationUpdateItemParam::Text]
        #     The text output configuration for subsequent responses.
        #
        #   @param tools [OpenAI::Models::Beta::BetaReplaceToolUpdate, OpenAI::Models::Beta::BetaIncrementalToolUpdate]
        #     On supported models, change which tools are available from this point in the
        #     conversation. Use `add` or `remove`, or both for different tools. Use `replace`
        #     on its own. For an existing MCP server, use references to enable or disable
        #     methods. To change the server configuration, declare a new `server_label`. Keep
        #     the top-level `tools` and earlier input items unchanged so the API can reuse the
        #     cached prompt prefix.
        #
        #   @param type [Symbol, :configuration_update]
        #     The item type. Always `configuration_update`.

        # @see OpenAI::Models::Beta::BetaResponseConfigurationUpdateItemParam#agent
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

        # @see OpenAI::Models::Beta::BetaResponseConfigurationUpdateItemParam#reasoning
        class Reasoning < OpenAI::Internal::Type::BaseModel
          # @!attribute effort
          #   The reasoning effort to use for subsequent responses until another configuration
          #   update replaces it.
          #
          #   @return [Symbol, OpenAI::Models::Beta::BetaResponseConfigurationUpdateItemParam::Reasoning::Effort, nil]
          optional(
            :effort,
            enum: -> { OpenAI::Beta::BetaResponseConfigurationUpdateItemParam::Reasoning::Effort },
            nil?: true
          )

          # @!attribute experimental
          #
          #   @return [OpenAI::Models::Beta::BetaResponseConfigurationUpdateItemParam::Reasoning::Experimental, nil]
          optional(
            :experimental,
            -> { OpenAI::Beta::BetaResponseConfigurationUpdateItemParam::Reasoning::Experimental }
          )

          # @!method initialize(effort: nil, experimental: nil)
          #   Update the reasoning settings.
          #
          #   @param effort [Symbol, OpenAI::Models::Beta::BetaResponseConfigurationUpdateItemParam::Reasoning::Effort, nil]
          #     The reasoning effort to use for subsequent responses until another configuration
          #     update replaces it.
          #
          #   @param experimental [OpenAI::Models::Beta::BetaResponseConfigurationUpdateItemParam::Reasoning::Experimental]

          # The reasoning effort to use for subsequent responses until another configuration
          # update replaces it.
          #
          # @see OpenAI::Models::Beta::BetaResponseConfigurationUpdateItemParam::Reasoning#effort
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

          # @see OpenAI::Models::Beta::BetaResponseConfigurationUpdateItemParam::Reasoning#experimental
          class Experimental < OpenAI::Internal::Type::BaseModel
            # @!attribute persistent
            #   To enable persistent reasoning, set `deadline` to `"24h"`, enable the `clock`
            #   tool, and omit `reasoning.effort` or set it to null. Tool results and mid-turn
            #   instructions keep the existing deadline. A new user turn after a final answer
            #   starts another 24 hours.
            #
            #   @return [OpenAI::Models::Beta::BetaResponseConfigurationUpdateItemParam::Reasoning::Experimental::Persistent, nil]
            optional(
              :persistent,
              -> { OpenAI::Beta::BetaResponseConfigurationUpdateItemParam::Reasoning::Experimental::Persistent }
            )

            # @!method initialize(persistent: nil)
            #   @param persistent [OpenAI::Models::Beta::BetaResponseConfigurationUpdateItemParam::Reasoning::Experimental::Persistent]
            #     To enable persistent reasoning, set `deadline` to `"24h"`, enable the `clock`
            #     tool, and omit `reasoning.effort` or set it to null. Tool results and mid-turn
            #     instructions keep the existing deadline. A new user turn after a final answer
            #     starts another 24 hours.

            # @see OpenAI::Models::Beta::BetaResponseConfigurationUpdateItemParam::Reasoning::Experimental#persistent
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

        # @see OpenAI::Models::Beta::BetaResponseConfigurationUpdateItemParam#text
        class Text < OpenAI::Internal::Type::BaseModel
          # @!attribute format_
          #   Use a JSON schema for structured output or text to return to plain text.
          #
          #   @return [OpenAI::Models::Beta::BetaResponseConfigurationUpdateItemParam::Text::Format::Text, OpenAI::Models::Beta::BetaResponseFormatTextJSONSchemaConfig]
          required(
            :format_,
            union: -> { OpenAI::Beta::BetaResponseConfigurationUpdateItemParam::Text::Format },
            api_name: :format
          )

          # @!method initialize(format_:)
          #   The text output configuration for subsequent responses.
          #
          #   @param format_ [OpenAI::Models::Beta::BetaResponseConfigurationUpdateItemParam::Text::Format::Text, OpenAI::Models::Beta::BetaResponseFormatTextJSONSchemaConfig]
          #     Use a JSON schema for structured output or text to return to plain text.

          # Use a JSON schema for structured output or text to return to plain text.
          #
          # @see OpenAI::Models::Beta::BetaResponseConfigurationUpdateItemParam::Text#format_
          module Format
            extend OpenAI::Internal::Type::Union

            discriminator :type

            # Default response format. Used to generate text responses.
            variant :text, -> { OpenAI::Beta::BetaResponseConfigurationUpdateItemParam::Text::Format::Text }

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
            #   @return [Array(OpenAI::Models::Beta::BetaResponseConfigurationUpdateItemParam::Text::Format::Text, OpenAI::Models::Beta::BetaResponseFormatTextJSONSchemaConfig)]
          end
        end
      end
    end

    BetaResponseConfigurationUpdateItemParam = Beta::BetaResponseConfigurationUpdateItemParam
  end
end
