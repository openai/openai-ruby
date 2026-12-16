# typed: strong

module OpenAI
  module Models

    module Admin

      module Organization

        class WebhookCreateParams < OpenAI::Internal::Type::BaseModel

          extend OpenAI::Internal::Type::RequestParameters::Converter
          include OpenAI::Internal::Type::RequestParameters

          OrHash = T.type_alias do
            T.any(
              OpenAI::Admin::Organization::WebhookCreateParams,
              OpenAI::Internal::AnyHash
            )
          end

          # The event types that trigger deliveries to this endpoint.
          sig { returns(T::Array[String]) }
          attr_accessor :event_types

          # A human-readable name for the webhook endpoint.
          sig { returns(String) }
          attr_accessor :name

          # The HTTPS URL that receives webhook deliveries.
          sig { returns(String) }
          attr_accessor :url

          sig do
            params(

              event_types: T::Array[String],

              name: String,

              url: String,

              request_options: OpenAI::RequestOptions::OrHash
            )
              .returns(T.attached_class)
          end
          def self.new(

            # The event types that trigger deliveries to this endpoint.
            event_types:,

            # A human-readable name for the webhook endpoint.
            name:,

            # The HTTPS URL that receives webhook deliveries.
            url:,

            request_options: {}
          )
          end

          sig do
            override.returns(
              {event_types: T::Array[String], name: String, url: String, request_options: OpenAI::RequestOptions}
            )
          end
          def to_hash
          end

        end

      end

    end

  end
end
