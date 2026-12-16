# frozen_string_literal: true

module OpenAI
  module Models
    module Admin
      module Organization
        class OrganizationWebhookEventTypeList < OpenAI::Internal::Type::BaseModel
          # @!attribute data
          #   The webhook event types available to the authenticated organization.
          #
          #   @return [Array<String>]
          required :data, OpenAI::Internal::Type::ArrayOf[String]

          # @!attribute object
          #   The object type, which is always list.
          #
          #   @return [Symbol, :list]
          required :object, const: :list

          # @!method initialize(data:, object: :list)
          #   Webhook event types available to the authenticated organization.
          #
          #   @param data [Array<String>]
          #     The webhook event types available to the authenticated organization.
          #
          #   @param object [Symbol, :list]
          #     The object type, which is always list.
        end
      end

      OrganizationWebhookEventTypeList = Organization::OrganizationWebhookEventTypeList
    end
  end
end
