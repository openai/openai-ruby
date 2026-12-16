# frozen_string_literal: true

module OpenAI
  module Models
    module Admin
      module Organization
        # @see OpenAI::Resources::Admin::Organization::Webhooks#delete
        class OrganizationWebhookDeletion < OpenAI::Internal::Type::BaseModel
          # @!attribute id
          #   The ID of the deleted webhook endpoint.
          #
          #   @return [String]
          required :id, String

          # @!attribute deleted
          #   Always true after deletion.
          #
          #   @return [Boolean]
          required :deleted, OpenAI::Internal::Type::Boolean

          # @!attribute object
          #   The object type, which is always webhook_endpoint.deleted.
          #
          #   @return [Symbol, :"webhook_endpoint.deleted"]
          required :object, const: :"webhook_endpoint.deleted"

          # @!method initialize(id:, deleted:, object: :"webhook_endpoint.deleted")
          #   Confirmation that the organization webhook endpoint was deleted.
          #
          #   @param id [String]
          #     The ID of the deleted webhook endpoint.
          #
          #   @param deleted [Boolean]
          #     Always true after deletion.
          #
          #   @param object [Symbol, :"webhook_endpoint.deleted"]
          #     The object type, which is always webhook_endpoint.deleted.
        end
      end

      OrganizationWebhookDeletion = Organization::OrganizationWebhookDeletion
    end
  end
end
