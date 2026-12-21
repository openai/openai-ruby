# typed: strong

module OpenAI
  module Models

    module Admin

      OrganizationAPIKeyExpiryPolicy = Organization::OrganizationAPIKeyExpiryPolicy

      module Organization

        class OrganizationAPIKeyExpiryPolicy < OpenAI::Internal::Type::BaseModel

          OrHash = T.type_alias do
            T.any(
              OpenAI::Admin::Organization::OrganizationAPIKeyExpiryPolicy,
              OpenAI::Internal::AnyHash
            )
          end

          # When you create a key or update its expiration, the key must expire within this
          # many seconds. If null, this policy does not require expiration. Changing the
          # limit does not change existing expiration dates.
          sig { returns(T.nilable(Integer)) }
          attr_accessor :max_expiry_seconds

          sig { returns(Symbol) }
          attr_accessor :object

          sig do
            params(

              max_expiry_seconds: T.nilable(Integer),

              object: Symbol
            )
              .returns(T.attached_class)
          end
          def self.new(

            # When you create a key or update its expiration, the key must expire within this
            # many seconds. If null, this policy does not require expiration. Changing the
            # limit does not change existing expiration dates.
            max_expiry_seconds:,

            object: :"organization.api_key_expiry_policy"
          )
          end

          sig do
            override.returns(
              {max_expiry_seconds: T.nilable(Integer), object: Symbol}
            )
          end
          def to_hash
          end

        end

      end

    end

  end
end
