# frozen_string_literal: true

module OpenAI
  module Models
    module Admin
      module Organization
        module Projects
          module Health
            # @see OpenAI::Resources::Admin::Organization::Projects::Health::Alerts#retrieve
            class AlertRetrieveParams < OpenAI::Internal::Type::BaseModel
              extend OpenAI::Internal::Type::RequestParameters::Converter
              include OpenAI::Internal::Type::RequestParameters

              # @!attribute project_id
              #
              #   @return [String]
              required :project_id, String

              # @!attribute alert_id
              #   The notification ID from the webhook's data.id.
              #
              #   @return [String]
              required :alert_id, String

              # @!method initialize(project_id:, alert_id:, request_options: {})
              #   @param project_id [String]
              #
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
end
