# frozen_string_literal: true

module OpenAI
  module Models
    module Beta
      class BetaResponseReasoningDeadline < OpenAI::Internal::Type::BaseModel
        # @!attribute id
        #
        #   @return [String]
        required :id, String

        # @!attribute deadline
        #   RFC 3339 timestamp in UTC.
        #
        #   @return [String]
        required :deadline, String

        # @!attribute reason
        #   `activated` starts persistent reasoning, `turn_start` renews it for a new user
        #   turn after a final answer, and `updated` records an explicit renewal.
        #
        #   @return [Symbol, OpenAI::Models::Beta::BetaResponseReasoningDeadline::Reason]
        required :reason, enum: -> { OpenAI::Beta::BetaResponseReasoningDeadline::Reason }

        # @!attribute type
        #
        #   @return [Symbol, :reasoning_deadline]
        required :type, const: :reasoning_deadline

        # @!attribute agent
        #   The agent that produced this item.
        #
        #   @return [OpenAI::Models::Beta::BetaResponseReasoningDeadline::Agent, nil]
        optional :agent, -> { OpenAI::Beta::BetaResponseReasoningDeadline::Agent }

        # @!method initialize(id:, deadline:, reason:, agent: nil, type: :reasoning_deadline)
        #   The UTC deadline for the current turn of persistent reasoning.
        #
        #   @param id [String]
        #
        #   @param deadline [String]
        #     RFC 3339 timestamp in UTC.
        #
        #   @param reason [Symbol, OpenAI::Models::Beta::BetaResponseReasoningDeadline::Reason]
        #     `activated` starts persistent reasoning, `turn_start` renews it for a new user
        #     turn after a final answer, and `updated` records an explicit renewal.
        #
        #   @param agent [OpenAI::Models::Beta::BetaResponseReasoningDeadline::Agent]
        #     The agent that produced this item.
        #
        #   @param type [Symbol, :reasoning_deadline]

        # `activated` starts persistent reasoning, `turn_start` renews it for a new user
        # turn after a final answer, and `updated` records an explicit renewal.
        #
        # @see OpenAI::Models::Beta::BetaResponseReasoningDeadline#reason
        module Reason
          extend OpenAI::Internal::Type::Enum

          ACTIVATED = :activated
          TURN_START = :turn_start
          UPDATED = :updated

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # @see OpenAI::Models::Beta::BetaResponseReasoningDeadline#agent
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

    BetaResponseReasoningDeadline = Beta::BetaResponseReasoningDeadline
  end
end
