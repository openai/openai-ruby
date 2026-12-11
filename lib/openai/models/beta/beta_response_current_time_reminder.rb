# frozen_string_literal: true

module OpenAI
  module Models
    module Beta
      class BetaResponseCurrentTimeReminder < OpenAI::Internal::Type::BaseModel
        # @!attribute id
        #
        #   @return [String]
        required :id, String

        # @!attribute current_time
        #   RFC 3339 timestamp in UTC.
        #
        #   @return [String]
        required :current_time, String

        # @!attribute type
        #
        #   @return [Symbol, :current_time_reminder]
        required :type, const: :current_time_reminder

        # @!attribute agent
        #   The agent that produced this item.
        #
        #   @return [OpenAI::Models::Beta::BetaResponseCurrentTimeReminder::Agent, nil]
        optional :agent, -> { OpenAI::Beta::BetaResponseCurrentTimeReminder::Agent }

        # @!method initialize(id:, current_time:, agent: nil, type: :current_time_reminder)
        #   A reminder of the current UTC time that the server supplied to the model.
        #
        #   @param id [String]
        #
        #   @param current_time [String]
        #     RFC 3339 timestamp in UTC.
        #
        #   @param agent [OpenAI::Models::Beta::BetaResponseCurrentTimeReminder::Agent]
        #     The agent that produced this item.
        #
        #   @param type [Symbol, :current_time_reminder]

        # @see OpenAI::Models::Beta::BetaResponseCurrentTimeReminder#agent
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
      end
    end

    BetaResponseCurrentTimeReminder = Beta::BetaResponseCurrentTimeReminder
  end
end
