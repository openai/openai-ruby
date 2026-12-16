# frozen_string_literal: true

module OpenAI
  module Models
    module Beta
      class AgentSessionBudgetConsumedPercentageEvent < OpenAI::Internal::Type::BaseModel
        # @!attribute event_id
        #   The unique event ID. Retries of this crossing retain the same ID.
        #
        #   @return [String]
        required :event_id, String

        # @!attribute session_id
        #   The session whose spending crossed the threshold.
        #
        #   @return [String]
        required :session_id, String

        # @!attribute spend_control
        #   The limit used for this crossing, unaffected by later budget edits.
        #
        #   @return [OpenAI::Models::Beta::AgentSessionBudgetConsumedPercentageEvent::SpendControl]
        required :spend_control, -> { OpenAI::Beta::AgentSessionBudgetConsumedPercentageEvent::SpendControl }

        # @!attribute threshold_percentage
        #   The highest newly crossed integer percentage. Additional values may be enabled.
        #
        #   @return [Integer]
        required :threshold_percentage, Integer

        # @!attribute type
        #   The type of the object. Always `agent.session.budget_consumed_percentage`.
        #
        #   @return [Symbol, :"agent.session.budget_consumed_percentage"]
        required :type, const: :"agent.session.budget_consumed_percentage"

        # @!attribute obfuscation
        #   Random alphanumeric padding. Present when stream obfuscation is enabled.
        #
        #   @return [String, nil]
        optional :obfuscation, String

        # @!method initialize(event_id:, session_id:, spend_control:, threshold_percentage:, obfuscation: nil, type: :"agent.session.budget_consumed_percentage")
        #   Emitted when recorded spend crosses an OpenAI-defined percentage of the session
        #   limit. A jump across several thresholds emits only the highest newly crossed
        #   threshold.
        #
        #   @param event_id [String]
        #     The unique event ID. Retries of this crossing retain the same ID.
        #
        #   @param session_id [String]
        #     The session whose spending crossed the threshold.
        #
        #   @param spend_control [OpenAI::Models::Beta::AgentSessionBudgetConsumedPercentageEvent::SpendControl]
        #     The limit used for this crossing, unaffected by later budget edits.
        #
        #   @param threshold_percentage [Integer]
        #     The highest newly crossed integer percentage. Additional values may be enabled.
        #
        #   @param obfuscation [String]
        #     Random alphanumeric padding. Present when stream obfuscation is enabled.
        #
        #   @param type [Symbol, :"agent.session.budget_consumed_percentage"]
        #     The type of the object. Always `agent.session.budget_consumed_percentage`.

        # @see OpenAI::Models::Beta::AgentSessionBudgetConsumedPercentageEvent#spend_control
        class SpendControl < OpenAI::Internal::Type::BaseModel
          # @!attribute currency
          #   The currency of the limit, always USD.
          #
          #   @return [Symbol, :usd]
          required :currency, const: :usd

          # @!attribute limit
          #   The positive limit in USD cents at the time of this event.
          #
          #   @return [Integer]
          required :limit, Integer

          # @!method initialize(limit:, currency: :usd)
          #   The limit used for this crossing, unaffected by later budget edits.
          #
          #   @param limit [Integer]
          #     The positive limit in USD cents at the time of this event.
          #
          #   @param currency [Symbol, :usd]
          #     The currency of the limit, always USD.
        end
      end
    end
  end
end
