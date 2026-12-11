# frozen_string_literal: true

module OpenAI
  module Models
    module Beta
      class BetaResponseClockCallParam < OpenAI::Internal::Type::BaseModel
        # @!attribute id
        #
        #   @return [String]
        required :id, String

        # @!attribute call_id
        #
        #   @return [String]
        required :call_id, String

        # @!attribute type
        #
        #   @return [Symbol, :clock_call]
        required :type, const: :clock_call

        # @!method initialize(id:, call_id:, type: :clock_call)
        #   @param id [String]
        #   @param call_id [String]
        #   @param type [Symbol, :clock_call]
      end
    end

    BetaResponseClockCallParam = Beta::BetaResponseClockCallParam
  end
end
