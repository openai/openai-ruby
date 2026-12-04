# frozen_string_literal: true

module OpenAI
  module Models
    module Admin
      module Organization
        class CustomEndpointProvider < OpenAI::Internal::Type::BaseModel
          # @!attribute endpoint_url
          #
          #   @return [String]
          required :endpoint_url, String

          # @!attribute signing_secret_hint
          #
          #   @return [String]
          required :signing_secret_hint, String

          # @!attribute type
          #
          #   @return [Symbol, :custom_endpoint]
          required :type, const: :custom_endpoint

          # @!attribute signing_secret
          #   Returned only when creating a custom endpoint. Save it when you create the
          #   endpoint.
          #
          #   @return [String, nil]
          optional :signing_secret, String

          # @!method initialize(endpoint_url:, signing_secret_hint:, signing_secret: nil, type: :custom_endpoint)
          #   @param endpoint_url [String]
          #
          #   @param signing_secret_hint [String]
          #
          #   @param signing_secret [String]
          #     Returned only when creating a custom endpoint. Save it when you create the
          #     endpoint.
          #
          #   @param type [Symbol, :custom_endpoint]
        end
      end
    end
  end
end
