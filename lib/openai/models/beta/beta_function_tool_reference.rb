# frozen_string_literal: true

module OpenAI
  module Models
    module Beta
      class BetaFunctionToolReference < OpenAI::Internal::Type::BaseModel
        # @!attribute name
        #
        #   @return [String]
        required :name, String

        # @!attribute type
        #
        #   @return [Symbol, :function]
        required :type, const: :function

        # @!attribute namespace
        #
        #   @return [String, nil]
        optional :namespace, String

        # @!method initialize(name:, namespace: nil, type: :function)
        #   @param name [String]
        #   @param namespace [String]
        #   @param type [Symbol, :function]
      end
    end

    BetaFunctionToolReference = Beta::BetaFunctionToolReference
  end
end
