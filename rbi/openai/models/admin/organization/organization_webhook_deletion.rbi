# typed: strong

module OpenAI
  module Models

    module Admin

      OrganizationWebhookDeletion = Organization::OrganizationWebhookDeletion

      module Organization

        class OrganizationWebhookDeletion < OpenAI::Internal::Type::BaseModel

          OrHash = T.type_alias do
            T.any(
              OpenAI::Admin::Organization::OrganizationWebhookDeletion,
              OpenAI::Internal::AnyHash
            )
          end

          # The ID of the deleted webhook endpoint.
          sig { returns(String) }
          attr_accessor :id

          # Always true after deletion.
          sig { returns(T::Boolean) }
          attr_accessor :deleted

          # The object type, which is always webhook_endpoint.deleted.
          sig { returns(Symbol) }
          attr_accessor :object

          # Confirmation that the organization webhook endpoint was deleted.
          sig do
            params(

              id: String,

              deleted: T::Boolean,

              object: Symbol
            )
              .returns(T.attached_class)
          end
          def self.new(

            # The ID of the deleted webhook endpoint.
            id:,

            # Always true after deletion.
            deleted:,

            # The object type, which is always webhook_endpoint.deleted.

            object: :"webhook_endpoint.deleted"
          )
          end

          sig do
            override.returns(
              {id: String, deleted: T::Boolean, object: Symbol}
            )
          end
          def to_hash
          end

        end

      end

    end

  end
end
