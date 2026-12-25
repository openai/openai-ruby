# frozen_string_literal: true

module OpenAI
  module Models
    class Reasoning < OpenAI::Internal::Type::BaseModel
      # @!attribute context
      #   Controls which reasoning items are rendered back to the model on later turns. If
      #   omitted or set to `auto`, the model determines the context mode. The `gpt-5.6`
      #   model family defaults to `all_turns`; earlier models default to `current_turn`.
      #
      #   When returned on a response, this is the effective reasoning context mode used
      #   for the response.
      #
      #   @return [Symbol, OpenAI::Models::Reasoning::Context, nil]
      optional :context, enum: -> { OpenAI::Reasoning::Context }, nil?: true

      # @!attribute effort
      #   Controls how much the model reasons. Lower effort can reduce latency and
      #   reasoning token use. Supported values and defaults depend on the model and API.
      #   Values can include `none`, `minimal`, `low`, `medium`, `high`, `xhigh`, and
      #   `max`.
      #
      #   The schema lists `medium` as the default. If you omit this field, the model's
      #   default can be `none`. If you need `medium`, set it explicitly when supported. A
      #   client that inserts `medium` can enable reasoning and cause the API to reject a
      #   custom `temperature` or `top_p`.
      #
      #   When creating a response, use `reasoning.effort`. In Chat Completions, use
      #   `reasoning_effort`. The same model can accept `max` on Responses and reject it
      #   on Chat Completions. Chat Completions can reject an explicit `null`. See the
      #   [reasoning effort examples](https://developers.openai.com/api/docs/guides/reasoning#reasoning-effort).
      #
      #   @return [Symbol, OpenAI::Models::ReasoningEffort, nil]
      optional :effort, enum: -> { OpenAI::ReasoningEffort }, nil?: true

      # @!attribute experimental
      #   Experimental reasoning capabilities.
      #
      #   @return [OpenAI::Models::Reasoning::Experimental, nil]
      optional :experimental, -> { OpenAI::Reasoning::Experimental }

      # @!attribute generate_summary
      #   @deprecated
      #
      #   **Deprecated:** use `summary` instead.
      #
      #   A summary of the reasoning performed by the model. This can be useful for
      #   debugging and understanding the model's reasoning process. One of `auto`,
      #   `concise`, or `detailed`.
      #
      #   @return [Symbol, OpenAI::Models::Reasoning::GenerateSummary, nil]
      optional :generate_summary, enum: -> { OpenAI::Reasoning::GenerateSummary }, nil?: true

      # @!attribute mode
      #   Controls the reasoning execution mode for the request. Some models support only
      #   `standard`. With those models, omit `reasoning.mode` to use the default. See
      #   [reasoning modes](https://developers.openai.com/api/docs/guides/reasoning#reasoning-mode).
      #
      #   When returned on a response, this is the effective execution mode.
      #
      #   @return [String, Symbol, OpenAI::Models::Reasoning::Mode, nil]
      optional :mode, union: -> { OpenAI::Reasoning::Mode }

      # @!attribute summary
      #   A summary of the reasoning performed by the model. This can be useful for
      #   debugging and understanding the model's reasoning process. One of `auto`,
      #   `concise`, or `detailed`.
      #
      #   Summary formats vary by model. Use `auto` to select the most detailed supported
      #   summary.
      #
      #   @return [Symbol, OpenAI::Models::Reasoning::Summary, nil]
      optional :summary, enum: -> { OpenAI::Reasoning::Summary }, nil?: true

      # @!method initialize(context: nil, effort: nil, experimental: nil, generate_summary: nil, mode: nil, summary: nil)
      #   Configuration options for
      #   [reasoning models](https://developers.openai.com/api/docs/guides/reasoning).
      #
      #   @param context [Symbol, OpenAI::Models::Reasoning::Context, nil]
      #     Controls which reasoning items are rendered back to the model on later turns. If
      #     omitted or set to `auto`, the model determines the context mode. The `gpt-5.6`
      #     model family defaults to `all_turns`; earlier models default to `current_turn`.
      #
      #     When returned on a response, this is the effective reasoning context mode used
      #     for the response.
      #
      #   @param effort [Symbol, OpenAI::Models::ReasoningEffort, nil]
      #     Controls how much the model reasons. Lower effort can reduce latency and
      #     reasoning token use. Supported values and defaults depend on the model and API.
      #     Values can include `none`, `minimal`, `low`, `medium`, `high`, `xhigh`, and
      #     `max`.
      #
      #     The schema lists `medium` as the default. If you omit this field, the model's
      #     default can be `none`. If you need `medium`, set it explicitly when supported. A
      #     client that inserts `medium` can enable reasoning and cause the API to reject a
      #     custom `temperature` or `top_p`.
      #
      #     When creating a response, use `reasoning.effort`. In Chat Completions, use
      #     `reasoning_effort`. The same model can accept `max` on Responses and reject it
      #     on Chat Completions. Chat Completions can reject an explicit `null`. See the
      #     [reasoning effort examples](https://developers.openai.com/api/docs/guides/reasoning#reasoning-effort).
      #
      #   @param experimental [OpenAI::Models::Reasoning::Experimental]
      #     Experimental reasoning capabilities.
      #
      #   @param generate_summary [Symbol, OpenAI::Models::Reasoning::GenerateSummary, nil]
      #     **Deprecated:** use `summary` instead.
      #
      #     A summary of the reasoning performed by the model. This can be useful for
      #     debugging and understanding the model's reasoning process. One of `auto`,
      #     `concise`, or `detailed`.
      #
      #   @param mode [String, Symbol, OpenAI::Models::Reasoning::Mode]
      #     Controls the reasoning execution mode for the request. Some models support only
      #     `standard`. With those models, omit `reasoning.mode` to use the default. See
      #     [reasoning modes](https://developers.openai.com/api/docs/guides/reasoning#reasoning-mode).
      #
      #     When returned on a response, this is the effective execution mode.
      #
      #   @param summary [Symbol, OpenAI::Models::Reasoning::Summary, nil]
      #     A summary of the reasoning performed by the model. This can be useful for
      #     debugging and understanding the model's reasoning process. One of `auto`,
      #     `concise`, or `detailed`.
      #
      #     Summary formats vary by model. Use `auto` to select the most detailed supported
      #     summary.

      # Controls which reasoning items are rendered back to the model on later turns. If
      # omitted or set to `auto`, the model determines the context mode. The `gpt-5.6`
      # model family defaults to `all_turns`; earlier models default to `current_turn`.
      #
      # When returned on a response, this is the effective reasoning context mode used
      # for the response.
      #
      # @see OpenAI::Models::Reasoning#context
      module Context
        extend OpenAI::Internal::Type::Enum

        AUTO = :auto
        CURRENT_TURN = :current_turn
        ALL_TURNS = :all_turns

        # @!method self.values
        #   @return [Array<Symbol>]
      end

      # @see OpenAI::Models::Reasoning#experimental
      class Experimental < OpenAI::Internal::Type::BaseModel
        # @!attribute persistent
        #   To enable persistent reasoning, set `deadline` to `"24h"`, enable the `clock`
        #   tool, and omit `reasoning.effort` or set it to null. Tool results and mid-turn
        #   instructions keep the existing deadline. A new user turn after a final answer
        #   starts another 24 hours.
        #
        #   @return [OpenAI::Models::Reasoning::Experimental::Persistent, nil]
        optional :persistent, -> { OpenAI::Reasoning::Experimental::Persistent }

        # @!method initialize(persistent: nil)
        #   Experimental reasoning capabilities.
        #
        #   @param persistent [OpenAI::Models::Reasoning::Experimental::Persistent]
        #     To enable persistent reasoning, set `deadline` to `"24h"`, enable the `clock`
        #     tool, and omit `reasoning.effort` or set it to null. Tool results and mid-turn
        #     instructions keep the existing deadline. A new user turn after a final answer
        #     starts another 24 hours.

        # @see OpenAI::Models::Reasoning::Experimental#persistent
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

      # @deprecated
      #
      # **Deprecated:** use `summary` instead.
      #
      # A summary of the reasoning performed by the model. This can be useful for
      # debugging and understanding the model's reasoning process. One of `auto`,
      # `concise`, or `detailed`.
      #
      # @see OpenAI::Models::Reasoning#generate_summary
      module GenerateSummary
        extend OpenAI::Internal::Type::Enum

        AUTO = :auto
        CONCISE = :concise
        DETAILED = :detailed

        # @!method self.values
        #   @return [Array<Symbol>]
      end

      # Controls the reasoning execution mode for the request. Some models support only
      # `standard`. With those models, omit `reasoning.mode` to use the default. See
      # [reasoning modes](https://developers.openai.com/api/docs/guides/reasoning#reasoning-mode).
      #
      # When returned on a response, this is the effective execution mode.
      #
      # @see OpenAI::Models::Reasoning#mode
      module Mode
        extend OpenAI::Internal::Type::Union

        variant String

        variant const: -> { OpenAI::Models::Reasoning::Mode::STANDARD }

        variant const: -> { OpenAI::Models::Reasoning::Mode::PRO }

        # @!method self.variants
        #   @return [Array(String, Symbol)]

        define_sorbet_constant!(:Variants) do
          T.type_alias { T.any(String, OpenAI::Reasoning::Mode::TaggedSymbol) }
        end

        # @!group

        STANDARD = :standard
        PRO = :pro

        # @!endgroup
      end

      # A summary of the reasoning performed by the model. This can be useful for
      # debugging and understanding the model's reasoning process. One of `auto`,
      # `concise`, or `detailed`.
      #
      # Summary formats vary by model. Use `auto` to select the most detailed supported
      # summary.
      #
      # @see OpenAI::Models::Reasoning#summary
      module Summary
        extend OpenAI::Internal::Type::Enum

        AUTO = :auto
        CONCISE = :concise
        DETAILED = :detailed

        # @!method self.values
        #   @return [Array<Symbol>]
      end
    end
  end
end
