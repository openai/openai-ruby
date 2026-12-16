# typed: strong

module OpenAI
  module Models

    module Admin

      module Organization

        class WebhookUpdateParams < OpenAI::Internal::Type::BaseModel

          extend OpenAI::Internal::Type::RequestParameters::Converter
          include OpenAI::Internal::Type::RequestParameters

          OrHash = T.type_alias do
            T.any(
              OpenAI::Admin::Organization::WebhookUpdateParams,
              OpenAI::Internal::AnyHash
            )
          end

          sig { returns(String) }
          attr_accessor :webhook_endpoint_id

          # The complete set of event types that should trigger deliveries.
          sig { returns(T.nilable(T::Array[String])) }
          attr_reader :event_types

          sig { params(event_types: T::Array[String]).void }
          attr_writer :event_types

          # A new human-readable name for the webhook endpoint.
          sig { returns(T.nilable(String)) }
          attr_reader :name

          sig { params(name: String).void }
          attr_writer :name

          # A new HTTPS URL that receives webhook deliveries.
          sig { returns(T.nilable(String)) }
          attr_reader :url

          sig { params(url: String).void }
          attr_writer :url

          sig do
            params(

              webhook_endpoint_id: String,

              event_types: T::Array[String],

              name: String,

              url: String,

              request_options: OpenAI::RequestOptions::OrHash
            )
              .returns(T.attached_class)
          end
          def self.new(

            webhook_endpoint_id:,

            # The complete set of event types that should trigger deliveries.
            event_types: nil,

            # A new human-readable name for the webhook endpoint.
            name: nil,

            # A new HTTPS URL that receives webhook deliveries.
            url: nil,

            request_options: {}
          )
          end

          sig do
            override.returns(
              {
                webhook_endpoint_id: String,
                event_types: T::Array[String],
                name: String,
                url: String,
                request_options: OpenAI::RequestOptions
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
