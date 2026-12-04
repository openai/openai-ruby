# frozen_string_literal: true

require_relative "../../../test_helper"

class OpenAI::Test::Resources::Admin::Organization::ServiceTierSettingsTest < OpenAI::Test::ResourceTest
  def test_retrieve
    response = @openai.admin.organization.service_tier_settings.retrieve

    assert_pattern do
      response => OpenAI::Admin::Organization::OrganizationServiceTierSettings
    end

    assert_pattern do
      response => {
          enabled_tiers: OpenAI::Admin::Organization::OrganizationServiceTierSettings::EnabledTiers,
          object: Symbol
        }
    end
  end

  def test_update_required_params
    response = @openai.admin.organization.service_tier_settings.update(enabled_tiers: :all)

    assert_pattern do
      response => OpenAI::Admin::Organization::OrganizationServiceTierSettings
    end

    assert_pattern do
      response => {
          enabled_tiers: OpenAI::Admin::Organization::OrganizationServiceTierSettings::EnabledTiers,
          object: Symbol
        }
    end
  end
end
