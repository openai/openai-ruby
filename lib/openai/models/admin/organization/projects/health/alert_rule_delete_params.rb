# frozen_string_literal: true

module OpenAI
  module Models
    module Admin
      module Organization
        module Projects
          module Health
            # @see OpenAI::Resources::Admin::Organization::Projects::Health::AlertRules#delete
            class AlertRuleDeleteParams < OpenAI::Internal::Type::BaseModel
              extend OpenAI::Internal::Type::RequestParameters::Converter
              include OpenAI::Internal::Type::RequestParameters

              # @!attribute project_id
              #
              #   @return [String]
              required :project_id, String

              # @!attribute alert_rule_id
              #
              #   @return [String]
              required :alert_rule_id, String

              # @!attribute expected_version
              #
              #   @return [Integer]
              required :expected_version, Integer

              # @!method initialize(project_id:, alert_rule_id:, expected_version:, request_options: {})
              #   @param project_id [String]
              #   @param alert_rule_id [String]
              #   @param expected_version [Integer]
              #   @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}]
            end
          end
        end
      end
    end
  end
end
