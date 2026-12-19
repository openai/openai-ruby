# frozen_string_literal: true

module OpenAI
  module Models
    module Admin
      module Organization
        # @see OpenAI::Resources::Admin::Organization::APIKeyExpiryPolicy#retrieve
        class OrganizationAPIKeyExpiryPolicy < OpenAI::Internal::Type::BaseModel
          # @!attribute max_expiry_seconds
          #   When you create a key or update its expiration, the key must expire within this
          #   many seconds. If null, this policy does not require expiration. Changing the
          #   limit does not change existing expiration dates.
          #
          #   @return [Integer, nil]
          required :max_expiry_seconds, Integer, nil?: true

          # @!attribute object
          #
          #   @return [Symbol, :"organization.api_key_expiry_policy"]
          required :object, const: :"organization.api_key_expiry_policy"

          # @!method initialize(max_expiry_seconds:, object: :"organization.api_key_expiry_policy")
          #   @param max_expiry_seconds [Integer, nil]
          #     When you create a key or update its expiration, the key must expire within this
          #     many seconds. If null, this policy does not require expiration. Changing the
          #     limit does not change existing expiration dates.
          #
          #   @param object [Symbol, :"organization.api_key_expiry_policy"]
        end
      end

      OrganizationAPIKeyExpiryPolicy = Organization::OrganizationAPIKeyExpiryPolicy
    end
  end
end
