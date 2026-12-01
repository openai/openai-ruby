# frozen_string_literal: true

require_relative "../../../../../test_helper"

class OpenAI::Test::Resources::Admin::Organization::Projects::Health::AlertRulesTest < OpenAI::Test::ResourceTest
  def test_create_required_params
    response = @openai.admin.organization.projects.health.alert_rules.create(
      "x",
      condition: {threshold: 0, type: :error_rate, window_seconds: 300},
      name: "x"
    )

    assert_pattern do
      response => OpenAI::Admin::Organization::Health::HealthAlertRule
    end

    assert_pattern do
      response => {
          id: String,
          condition: OpenAI::Admin::Organization::Health::HealthAlertRule::Condition,
          created_at: Integer,
          enabled: OpenAI::Internal::Type::Boolean,
          filters: OpenAI::Admin::Organization::Health::HealthAlertRule::Filters,
          name: String,
          notifications: OpenAI::Admin::Organization::Health::HealthAlertRule::Notifications,
          object: Symbol,
          organization_id: String,
          updated_at: Integer,
          version: Integer
        }
    end
  end

  def test_retrieve_required_params
    response = @openai.admin.organization.projects.health.alert_rules.retrieve(
      "alertrule_ecc2efdd09bd231a9ad9bd2aada37aa7",
      project_id: "x"
    )

    assert_pattern do
      response => OpenAI::Admin::Organization::Health::HealthAlertRule
    end

    assert_pattern do
      response => {
          id: String,
          condition: OpenAI::Admin::Organization::Health::HealthAlertRule::Condition,
          created_at: Integer,
          enabled: OpenAI::Internal::Type::Boolean,
          filters: OpenAI::Admin::Organization::Health::HealthAlertRule::Filters,
          name: String,
          notifications: OpenAI::Admin::Organization::Health::HealthAlertRule::Notifications,
          object: Symbol,
          organization_id: String,
          updated_at: Integer,
          version: Integer
        }
    end
  end

  def test_update_required_params
    response = @openai.admin.organization.projects.health.alert_rules.update(
      "alertrule_ecc2efdd09bd231a9ad9bd2aada37aa7",
      project_id: "x",
      expected_version: 1
    )

    assert_pattern do
      response => OpenAI::Admin::Organization::Health::HealthAlertRule
    end

    assert_pattern do
      response => {
          id: String,
          condition: OpenAI::Admin::Organization::Health::HealthAlertRule::Condition,
          created_at: Integer,
          enabled: OpenAI::Internal::Type::Boolean,
          filters: OpenAI::Admin::Organization::Health::HealthAlertRule::Filters,
          name: String,
          notifications: OpenAI::Admin::Organization::Health::HealthAlertRule::Notifications,
          object: Symbol,
          organization_id: String,
          updated_at: Integer,
          version: Integer
        }
    end
  end

  def test_list
    response = @openai.admin.organization.projects.health.alert_rules.list("x")

    assert_pattern do
      response => OpenAI::Internal::TokenPage
    end

    # Validate this response only; pagination is covered with finite fixtures.
    row = response.data&.first
    return if row.nil?

    assert_pattern do
      row => OpenAI::Admin::Organization::Health::HealthAlertRule
    end

    assert_pattern do
      row => {
          id: String,
          condition: OpenAI::Admin::Organization::Health::HealthAlertRule::Condition,
          created_at: Integer,
          enabled: OpenAI::Internal::Type::Boolean,
          filters: OpenAI::Admin::Organization::Health::HealthAlertRule::Filters,
          name: String,
          notifications: OpenAI::Admin::Organization::Health::HealthAlertRule::Notifications,
          object: Symbol,
          organization_id: String,
          updated_at: Integer,
          version: Integer
        }
    end
  end

  def test_delete_required_params
    response = @openai.admin.organization.projects.health.alert_rules.delete(
      "alertrule_ecc2efdd09bd231a9ad9bd2aada37aa7",
      project_id: "x",
      expected_version: 1
    )

    assert_pattern do
      response => OpenAI::Admin::Organization::Health::DeletedHealthAlertRule
    end

    assert_pattern do
      response => {
          id: String,
          deleted: OpenAI::Internal::Type::Boolean,
          object: Symbol
        }
    end
  end
end
