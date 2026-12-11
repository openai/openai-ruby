# frozen_string_literal: true

module OpenAI
  module Models
    module Responses
      class ResponseCurrentTimeReminder < OpenAI::Internal::Type::BaseModel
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

        # @!method initialize(id:, current_time:, type: :current_time_reminder)
        #   A reminder of the current UTC time that the server supplied to the model.
        #
        #   @param id [String]
        #
        #   @param current_time [String]
        #     RFC 3339 timestamp in UTC.
        #
        #   @param type [Symbol, :current_time_reminder]
      end
    end
  end
end
