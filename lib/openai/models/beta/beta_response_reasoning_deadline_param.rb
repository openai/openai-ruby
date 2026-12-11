# frozen_string_literal: true

module OpenAI
  module Models
    module Beta
      class BetaResponseReasoningDeadlineParam < OpenAI::Internal::Type::BaseModel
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
        #
        #   @return [Symbol, OpenAI::Models::Beta::BetaResponseReasoningDeadlineParam::Reason]
        required :reason, enum: -> { OpenAI::Beta::BetaResponseReasoningDeadlineParam::Reason }

        # @!attribute type
        #
        #   @return [Symbol, :reasoning_deadline]
        required :type, const: :reasoning_deadline

        # @!method initialize(id:, deadline:, reason:, type: :reasoning_deadline)
        #   @param id [String]
        #
        #   @param deadline [String]
        #     RFC 3339 timestamp in UTC.
        #
        #   @param reason [Symbol, OpenAI::Models::Beta::BetaResponseReasoningDeadlineParam::Reason]
        #
        #   @param type [Symbol, :reasoning_deadline]

        # @see OpenAI::Models::Beta::BetaResponseReasoningDeadlineParam#reason
        module Reason
          extend OpenAI::Internal::Type::Enum

          ACTIVATED = :activated
          TURN_START = :turn_start
          UPDATED = :updated

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end
    end

    BetaResponseReasoningDeadlineParam = Beta::BetaResponseReasoningDeadlineParam
  end
end
