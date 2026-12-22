# frozen_string_literal: true

require_relative "../../../../test_helper"

class OpenAI::Test::Resources::Admin::Organization::Projects::APIKeyExpiryPolicyTest < OpenAI::Test::ResourceTest
  def test_retrieve
    response = @openai.admin.organization.projects.api_key_expiry_policy.retrieve("project_id")

    assert_pattern do
      response => OpenAI::Admin::Organization::Projects::ProjectAPIKeyExpiryPolicy
    end

    assert_pattern do
      response => {
          effective_max_expiry_seconds: OpenAI::Admin::Organization::Projects::ProjectAPIKeyExpiryPolicy::EffectiveMaxExpirySeconds | nil,
          max_expiry_seconds: Integer | nil,
          object: Symbol
        }
    end
  end
end
