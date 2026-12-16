# typed: strong

module OpenAI
  module Models

    module Admin

      OrganizationWebhookEndpointWithSecret = Organization::OrganizationWebhookEndpointWithSecret

      module Organization

        class OrganizationWebhookEndpointWithSecret < OpenAI::Internal::Type::BaseModel

          OrHash = T.type_alias do
            T.any(
              OpenAI::Admin::Organization::OrganizationWebhookEndpointWithSecret,
              OpenAI::Internal::AnyHash
            )
          end

          # The unique ID of the webhook endpoint.
          sig { returns(String) }
          attr_accessor :id

          # The Unix timestamp when the endpoint was created.
          sig { returns(Integer) }
          attr_accessor :created_at

          # The event types that trigger deliveries to this endpoint.
          sig { returns(T::Array[String]) }
          attr_accessor :event_types

          # The human-readable name of the endpoint.
          sig { returns(String) }
          attr_accessor :name

          # The object type, which is always webhook_endpoint.
          sig { returns(Symbol) }
          attr_accessor :object

          # The endpoint's signing secret. This is returned only when the endpoint is
          # created or the secret is rotated.
          sig { returns(String) }
          attr_accessor :signing_secret

          # A masked hint for the endpoint's signing secret.
          sig { returns(T.nilable(String)) }
          attr_accessor :signing_secret_hint

          # Last configuration or signing-secret change. Null for legacy endpoints without a
          # timestamp.
          sig { returns(T.nilable(Integer)) }
          attr_accessor :updated_at

          # The HTTPS URL that receives webhook deliveries.
          sig { returns(String) }
          attr_accessor :url

          sig do
            params(

              id: String,

              created_at: Integer,

              event_types: T::Array[String],

              name: String,

              signing_secret: String,

              signing_secret_hint: T.nilable(String),

              updated_at: T.nilable(Integer),

              url: String,

              object: Symbol
            )
              .returns(T.attached_class)
          end
          def self.new(

            # The unique ID of the webhook endpoint.
            id:,

            # The Unix timestamp when the endpoint was created.
            created_at:,

            # The event types that trigger deliveries to this endpoint.
            event_types:,

            # The human-readable name of the endpoint.
            name:,

            # The endpoint's signing secret. This is returned only when the endpoint is
            # created or the secret is rotated.
            signing_secret:,

            # A masked hint for the endpoint's signing secret.
            signing_secret_hint:,

            # Last configuration or signing-secret change. Null for legacy endpoints without a
            # timestamp.
            updated_at:,

            # The HTTPS URL that receives webhook deliveries.
            url:,

            # The object type, which is always webhook_endpoint.

            object: :webhook_endpoint
          )
          end

          sig do
            override.returns(
              {
                id: String,
                created_at: Integer,
                event_types: T::Array[String],
                name: String,
                object: Symbol,
                signing_secret: String,
                signing_secret_hint: T.nilable(String),
                updated_at: T.nilable(Integer),
                url: String
              }
            )
          end
          def to_hash
          end

        end

      end

    end

  end
end
