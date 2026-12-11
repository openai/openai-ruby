# frozen_string_literal: true

module OpenAI
  module Models
    module Responses
      class ResponseReasoningDeadline < OpenAI::Internal::Type::BaseModel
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
        #   @return [Symbol, OpenAI::Models::Responses::ResponseReasoningDeadline::Reason]
        required :reason, enum: -> { OpenAI::Responses::ResponseReasoningDeadline::Reason }

        # @!attribute type
        #
        #   @return [Symbol, :reasoning_deadline]
        required :type, const: :reasoning_deadline

        # @!method initialize(id:, deadline:, reason:, type: :reasoning_deadline)
        #   The UTC deadline for the current turn of persistent reasoning.
        #
        #   @param id [String]
        #
        #   @param deadline [String]
        #     RFC 3339 timestamp in UTC.
        #
        #   @param reason [Symbol, OpenAI::Models::Responses::ResponseReasoningDeadline::Reason]
        #     `activated` starts persistent reasoning, `turn_start` renews it for a new user
        #     turn after a final answer, and `updated` records an explicit renewal.
        #
        #   @param type [Symbol, :reasoning_deadline]

        # `activated` starts persistent reasoning, `turn_start` renews it for a new user
        # turn after a final answer, and `updated` records an explicit renewal.
        #
        # @see OpenAI::Models::Responses::ResponseReasoningDeadline#reason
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
  end
end
