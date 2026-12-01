# frozen_string_literal: true

module OpenAI
  module Models
    module Admin
      module Organization
        module Health
          # @see OpenAI::Resources::Admin::Organization::Health::AlertRules#delete
          class AlertRuleDeleteParams < OpenAI::Internal::Type::BaseModel
            extend OpenAI::Internal::Type::RequestParameters::Converter
            include OpenAI::Internal::Type::RequestParameters

            # @!attribute alert_rule_id
            #
            #   @return [String]
            required :alert_rule_id, String

            # @!attribute expected_version
            #
            #   @return [Integer]
            required :expected_version, Integer

            # @!method initialize(alert_rule_id:, expected_version:, request_options: {})
            #   @param alert_rule_id [String]
            #   @param expected_version [Integer]
            #   @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}]
          end
        end
      end
    end
  end
end
