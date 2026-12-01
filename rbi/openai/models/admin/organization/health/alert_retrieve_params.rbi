# typed: strong

module OpenAI
  module Models

    module Admin

      module Organization

        module Health

          class AlertRetrieveParams < OpenAI::Internal::Type::BaseModel

            extend OpenAI::Internal::Type::RequestParameters::Converter
            include OpenAI::Internal::Type::RequestParameters

            OrHash = T.type_alias do
              T.any(
                OpenAI::Admin::Organization::Health::AlertRetrieveParams,
                OpenAI::Internal::AnyHash
              )
            end

            # The notification ID from the webhook's data.id.
            sig { returns(String) }
            attr_accessor :alert_id

            sig do
              params(

                alert_id: String,

                request_options: OpenAI::RequestOptions::OrHash
              )
                .returns(T.attached_class)
            end
            def self.new(

              # The notification ID from the webhook's data.id.
              alert_id:,

              request_options: {}
            )
            end

            sig do
              override.returns(
                {alert_id: String, request_options: OpenAI::RequestOptions}
              )
            end
            def to_hash
            end

          end

        end

      end

    end

  end
end
