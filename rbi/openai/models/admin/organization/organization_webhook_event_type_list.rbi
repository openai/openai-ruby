# typed: strong

module OpenAI
  module Models

    module Admin

      OrganizationWebhookEventTypeList = Organization::OrganizationWebhookEventTypeList

      module Organization

        class OrganizationWebhookEventTypeList < OpenAI::Internal::Type::BaseModel

          OrHash = T.type_alias do
            T.any(
              OpenAI::Admin::Organization::OrganizationWebhookEventTypeList,
              OpenAI::Internal::AnyHash
            )
          end

          # The webhook event types available to the authenticated organization.
          sig { returns(T::Array[String]) }
          attr_accessor :data

          # The object type, which is always list.
          sig { returns(Symbol) }
          attr_accessor :object

          # Webhook event types available to the authenticated organization.
          sig do
            params(

              data: T::Array[String],

              object: Symbol
            )
              .returns(T.attached_class)
          end
          def self.new(

            # The webhook event types available to the authenticated organization.
            data:,

            # The object type, which is always list.

            object: :list
          )
          end

          sig do
            override.returns(
              {data: T::Array[String], object: Symbol}
            )
          end
          def to_hash
          end

        end

      end

    end

  end
end
