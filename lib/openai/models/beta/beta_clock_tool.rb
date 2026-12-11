# frozen_string_literal: true

module OpenAI
  module Models
    module Beta
      class BetaClockTool < OpenAI::Internal::Type::BaseModel
        # @!attribute type
        #   The tool type. Always `clock`.
        #
        #   @return [Symbol, :clock]
        required :type, const: :clock

        # @!method initialize(type: :clock)
        #   @param type [Symbol, :clock]
        #     The tool type. Always `clock`.
      end
    end

    BetaClockTool = Beta::BetaClockTool
  end
end
