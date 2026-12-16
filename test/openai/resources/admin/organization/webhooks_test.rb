# frozen_string_literal: true

require_relative "../../../test_helper"

class OpenAI::Test::Resources::Admin::Organization::WebhooksTest < OpenAI::Test::ResourceTest
  def test_create_required_params
    response = @openai.admin.organization.webhooks.create(
      event_types: ["safety.warning_issued"],
      name: "Safety warnings",
      url: "https://example.com/openai/webhooks"
    )

    assert_pattern do
      response => OpenAI::Admin::Organization::OrganizationWebhookEndpointWithSecret
    end

    assert_pattern do
      response => {
          id: String,
          created_at: Integer,
          event_types: ^(OpenAI::Internal::Type::ArrayOf[String]),
          name: String,
          object: Symbol,
          signing_secret: String,
          signing_secret_hint: String | nil,
          updated_at: Integer | nil,
          url: String
        }
    end
  end

  def test_retrieve
    response = @openai.admin.organization.webhooks.retrieve("whe_123")

    assert_pattern do
      response => OpenAI::Admin::Organization::OrganizationWebhookEndpoint
    end

    assert_pattern do
      response => {
          id: String,
          created_at: Integer,
          event_types: ^(OpenAI::Internal::Type::ArrayOf[String]),
          name: String,
          object: Symbol,
          signing_secret_hint: String | nil,
          updated_at: Integer | nil,
          url: String
        }
    end
  end

  def test_update
    response = @openai.admin.organization.webhooks.update("whe_123")

    assert_pattern do
      response => OpenAI::Admin::Organization::OrganizationWebhookEndpoint
    end

    assert_pattern do
      response => {
          id: String,
          created_at: Integer,
          event_types: ^(OpenAI::Internal::Type::ArrayOf[String]),
          name: String,
          object: Symbol,
          signing_secret_hint: String | nil,
          updated_at: Integer | nil,
          url: String
        }
    end
  end

  def test_list
    response = @openai.admin.organization.webhooks.list

    assert_pattern do
      response => OpenAI::Internal::CursorPage
    end

    # Validate this response only; pagination is covered with finite fixtures.
    row = response.data&.first
    return if row.nil?

    assert_pattern do
      row => OpenAI::Admin::Organization::OrganizationWebhookEndpoint
    end

    assert_pattern do
      row => {
          id: String,
          created_at: Integer,
          event_types: ^(OpenAI::Internal::Type::ArrayOf[String]),
          name: String,
          object: Symbol,
          signing_secret_hint: String | nil,
          updated_at: Integer | nil,
          url: String
        }
    end
  end

  def test_delete
    response = @openai.admin.organization.webhooks.delete("whe_123")

    assert_pattern do
      response => OpenAI::Admin::Organization::OrganizationWebhookDeletion
    end

    assert_pattern do
      response => {
          id: String,
          deleted: OpenAI::Internal::Type::Boolean,
          object: Symbol
        }
    end
  end

  def test_rotate_secret
    response = @openai.admin.organization.webhooks.rotate_secret("whe_123")

    assert_pattern do
      response => OpenAI::Admin::Organization::OrganizationWebhookEndpointWithSecret
    end

    assert_pattern do
      response => {
          id: String,
          created_at: Integer,
          event_types: ^(OpenAI::Internal::Type::ArrayOf[String]),
          name: String,
          object: Symbol,
          signing_secret: String,
          signing_secret_hint: String | nil,
          updated_at: Integer | nil,
          url: String
        }
    end
  end

  def test_test__required_params
    response = @openai.admin.organization.webhooks.test_("whe_123", event_type: :"safety.warning_issued")

    assert_pattern do
      response => OpenAI::Admin::Organization::OrganizationWebhookTestResult
    end

    assert_pattern do
      response => {
          event_type: String,
          object: Symbol,
          status_code: Integer,
          success: OpenAI::Internal::Type::Boolean,
          webhook_endpoint_id: String
        }
    end
  end
end
