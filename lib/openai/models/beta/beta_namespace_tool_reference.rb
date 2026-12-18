# frozen_string_literal: true

module OpenAI
  module Models
    module Beta
      class BetaNamespaceToolReference < OpenAI::Internal::Type::BaseModel
        # @!attribute name
        #
        #   @return [String]
        required :name, String

        # @!attribute type
        #
        #   @return [Symbol, :namespace]
        required :type, const: :namespace

        # @!method initialize(name:, type: :namespace)
        #   @param name [String]
        #   @param type [Symbol, :namespace]
      end
    end

    BetaNamespaceToolReference = Beta::BetaNamespaceToolReference
  end
end
