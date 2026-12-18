# frozen_string_literal: true

module OpenAI
  module Models
    module Responses
      class NamespaceToolReference < OpenAI::Internal::Type::BaseModel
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
  end
end
