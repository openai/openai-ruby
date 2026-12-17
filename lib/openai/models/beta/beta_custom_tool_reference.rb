# frozen_string_literal: true

module OpenAI
  module Models
    module Beta
      class BetaCustomToolReference < OpenAI::Internal::Type::BaseModel
        # @!attribute name
        #
        #   @return [String]
        required :name, String

        # @!attribute type
        #
        #   @return [Symbol, :custom]
        required :type, const: :custom

        # @!attribute namespace
        #
        #   @return [String, nil]
        optional :namespace, String

        # @!method initialize(name:, namespace: nil, type: :custom)
        #   @param name [String]
        #   @param namespace [String]
        #   @param type [Symbol, :custom]
      end
    end

    BetaCustomToolReference = Beta::BetaCustomToolReference
  end
end
