# frozen_string_literal: true

require_relative "../../../test_helper"

class OpenAI::Test::Resources::Admin::Organization::APIKeySettingsTest < OpenAI::Test::ResourceTest
  def test_retrieve
    response = @openai.admin.organization.api_key_settings.retrieve

    assert_pattern do
      response => OpenAI::Admin::Organization::OrganizationAPIKeySettings
    end

    assert_pattern do
      response => {
          creation: OpenAI::Admin::Organization::OrganizationAPIKeySettings::Creation | nil,
          object: Symbol
        }
    end
  end

  def test_update_required_params
    response = @openai.admin.organization.api_key_settings.update(creation: {user_owned_project_keys: {allowed: true}})

    assert_pattern do
      response => OpenAI::Admin::Organization::OrganizationAPIKeySettings
    end

    assert_pattern do
      response => {
          creation: OpenAI::Admin::Organization::OrganizationAPIKeySettings::Creation | nil,
          object: Symbol
        }
    end
  end
end
