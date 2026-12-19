# frozen_string_literal: true

require_relative "../../../test_helper"

class OpenAI::Test::Resources::Admin::Organization::APIKeyExpiryPolicyTest < OpenAI::Test::ResourceTest
  def test_retrieve
    response = @openai.admin.organization.api_key_expiry_policy.retrieve

    assert_pattern do
      response => OpenAI::Admin::Organization::OrganizationAPIKeyExpiryPolicy
    end

    assert_pattern do
      response => {
          max_expiry_seconds: Integer | nil,
          object: Symbol
        }
    end
  end
end
