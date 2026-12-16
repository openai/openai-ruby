# typed: strong

module OpenAI
  module Models

    module Admin

      module Organization

        class WebhookTestParams < OpenAI::Internal::Type::BaseModel

          extend OpenAI::Internal::Type::RequestParameters::Converter
          include OpenAI::Internal::Type::RequestParameters

          OrHash = T.type_alias do
            T.any(
              OpenAI::Admin::Organization::WebhookTestParams,
              OpenAI::Internal::AnyHash
            )
          end

          sig { returns(String) }
          attr_accessor :webhook_endpoint_id

          # The event type to send as a sample delivery.
          sig { returns(String) }
          attr_accessor :event_type

          sig do
            params(

              webhook_endpoint_id: String,

              event_type: String,

              request_options: OpenAI::RequestOptions::OrHash
            )
              .returns(T.attached_class)
          end
          def self.new(

            webhook_endpoint_id:,

            # The event type to send as a sample delivery.
            event_type:,

            request_options: {}
          )
          end

          sig do
            override.returns(
              {webhook_endpoint_id: String, event_type: String, request_options: OpenAI::RequestOptions}
            )
          end
          def to_hash
          end

        end

      end

    end

  end
end
