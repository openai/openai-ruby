# frozen_string_literal: true

module OpenAI
  module Models
    module Admin
      module Organization
        module Health
          # @see OpenAI::Resources::Admin::Organization::Health::Alerts#retrieve
          class AlertRetrieveParams < OpenAI::Internal::Type::BaseModel
            extend OpenAI::Internal::Type::RequestParameters::Converter
            include OpenAI::Internal::Type::RequestParameters

            # @!attribute alert_id
            #   The notification ID from the webhook's data.id.
            #
            #   @return [String]
            required :alert_id, String

            # @!method initialize(alert_id:, request_options: {})
            #   @param alert_id [String]
            #     The notification ID from the webhook's data.id.
            #
            #   @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}]
          end
        end
      end
    end
  end
end
