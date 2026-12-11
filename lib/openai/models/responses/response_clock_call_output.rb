# frozen_string_literal: true

module OpenAI
  module Models
    module Responses
      class ResponseClockCallOutput < OpenAI::Internal::Type::BaseModel
        # @!attribute id
        #
        #   @return [String]
        required :id, String

        # @!attribute call_id
        #
        #   @return [String]
        required :call_id, String

        # @!attribute output
        #   RFC 3339 timestamp in UTC.
        #
        #   @return [String]
        required :output, String

        # @!attribute type
        #
        #   @return [Symbol, :clock_call_output]
        required :type, const: :clock_call_output

        # @!method initialize(id:, call_id:, output:, type: :clock_call_output)
        #   The UTC time returned by the hosted clock for the matching `call_id`.
        #
        #   @param id [String]
        #
        #   @param call_id [String]
        #
        #   @param output [String]
        #     RFC 3339 timestamp in UTC.
        #
        #   @param type [Symbol, :clock_call_output]
      end
    end
  end
end
