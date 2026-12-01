# frozen_string_literal: true

require_relative "../../../../test_helper"

class OpenAI::Test::Resources::Admin::Organization::Health::AlertsTest < OpenAI::Test::ResourceTest
  def test_retrieve
    response = @openai.admin.organization.health.alerts.retrieve("alert_id")

    assert_pattern do
      response => OpenAI::Admin::Organization::Health::HealthAlert
    end

    assert_pattern do
      response => {
          id: String,
          alert_rule_id: String,
          created_at: Integer,
          dimensions: OpenAI::Admin::Organization::Health::HealthAlert::Dimensions,
          measurement: OpenAI::Admin::Organization::Health::HealthAlert::Measurement,
          object: OpenAI::Admin::Organization::Health::HealthAlert::Object,
          occurred_at: Integer,
          type: OpenAI::Admin::Organization::Health::HealthAlert::Type,
          window: OpenAI::Admin::Organization::Health::HealthAlert::Window,
          group_by: ^(OpenAI::Internal::Type::ArrayOf[String]) | nil
        }
    end
  end
end
