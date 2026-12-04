# frozen_string_literal: true

require_relative "test_helper"

class OpenAI::Test::OrganizationSettingsResponseTest < Minitest::Test
  extend Minitest::Serial
  include WebMock::API

  def setup
    super
    WebMock.enable!
    WebMock.disable_net_connect!
    @base_url = "https://example.test/v1"
    @client = OpenAI::Client.new(admin_api_key: "synthetic-admin-key", base_url: @base_url, max_retries: 0)
  end

  def teardown
    WebMock.reset!
    WebMock.disable!
    super
  end

  def test_organization_profile_values
    [
      {title: "Synthetic organization", name: "synthetic-organization", description: "Synthetic description"},
      {title: nil, name: nil, description: nil}
    ].each do |profile|
      request = stub_request(:get, "#{@base_url}/organization").to_return_json(
        body: {object: "organization", id: "org_synthetic", created_at: 123, personal: false, **profile}
      )
      organization = @client.admin.organization.retrieve
      assert_equal(profile, {title: organization.title, name: organization.name, description: organization.description})
      assert_requested(request, times: 1)
      WebMock.reset!
    end
  end

  def test_api_key_creation_values
    [{service_account_keys: {allowed: true}, user_owned_project_keys: {allowed: false}}, nil].each do |creation|
      request = stub_request(:get, "#{@base_url}/organization/api_key_settings").to_return_json(
        body: {object: "organization.api_key_settings", creation: creation}
      )
      settings = @client.admin.organization.api_key_settings.retrieve
      if creation
        assert_equal(true, settings.creation&.service_account_keys&.allowed)
        assert_equal(false, settings.creation&.user_owned_project_keys&.allowed)
      else
        assert_nil(settings.creation)
      end

      assert_requested(request, times: 1)
      WebMock.reset!
    end
  end

  def test_profile_update_requires_a_non_null_field
    profile = {object: "organization", id: "org_synthetic", created_at: 123, personal: false, description: ""}
    request = stub_request(:post, "#{@base_url}/organization").to_return_json(body: profile)
    organization = @client.admin.organization

    assert_raises(ArgumentError) { organization.update }
    assert_raises(ArgumentError) { organization.update(title: nil, description: nil) }
    assert_not_requested(request)

    clear = stub_request(:post, "#{@base_url}/organization").with(body: {description: ""}).to_return_json(body: profile)
    assert_equal("", organization.update(description: "").description)
    assert_requested(clear, times: 1)
  end

  def test_api_key_update_requires_a_non_null_creation_policy
    settings = {object: "organization.api_key_settings", creation: nil}
    url = "#{@base_url}/organization/api_key_settings"
    request = stub_request(:post, url).to_return_json(body: settings)
    api_key_settings = @client.admin.organization.api_key_settings

    assert_raises(ArgumentError) { api_key_settings.update(creation: {}) }
    assert_raises(ArgumentError) { api_key_settings.update(creation: {user_owned_project_keys: nil}) }
    assert_not_requested(request)

    body = {creation: {service_account_keys: {allowed: false}}}
    deny = stub_request(:post, url).with(body: body).to_return_json(body: settings)
    api_key_settings.update(creation: body.fetch(:creation))
    creation = OpenAI::Admin::Organization::APIKeySettingUpdateParams::Creation.new(
      service_account_keys: {allowed: false}
    )
    api_key_settings.update(creation: creation)
    assert_requested(deny, times: 2)
  end
end
