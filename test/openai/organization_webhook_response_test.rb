# frozen_string_literal: true

require_relative "test_helper"

class OpenAI::Test::OrganizationWebhookNullableResponseTest < Minitest::Test
  extend Minitest::Serial
  include WebMock::API

  def setup
    super
    WebMock.enable!
    WebMock.disable_net_connect!
    @client = OpenAI::Client.new(
      api_key: "synthetic-project",
      admin_api_key: "synthetic-admin",
      base_url: "https://example.test/v1",
      max_retries: 0
    )
  end

  def teardown
    WebMock.reset!
    WebMock.disable!
    super
  end

  def test_nullable_endpoint_fields
    path = "https://example.test/v1/organization/webhook_endpoints"
    receiver = "https://receiver.example/hook?token=synthetic-receiver"
    input = {event_types: ["safety.warning_issued"], name: "example", url: receiver}
    webhooks = @client.admin.organization.webhooks

    cases = [
      {updated_at: 1_744_200_712, signing_secret_hint: "…3841"},
      {updated_at: nil, signing_secret_hint: nil}
    ]
    cases.each do |fields|
      endpoint = input.merge(fields, id: "whe_test", object: "webhook_endpoint", created_at: 1_744_100_000)
      get = stub_request(:get, "#{path}/whe_test").to_return_json(body: endpoint)
      post = stub_request(:post, path).to_return_json(body: endpoint.merge(signing_secret: "synthetic-only"))

      retrieved = webhooks.retrieve("whe_test")
      created = webhooks.create(**input)
      assert_requested(get, times: 1)
      assert_requested(post, times: 1)
      [retrieved, created].each do |result|
        if fields[:updated_at]
          assert_equal(fields.fetch(:updated_at), result.updated_at)
          assert_equal(fields.fetch(:signing_secret_hint), result.signing_secret_hint)
        else
          assert_nil(result.updated_at)
          assert_nil(result.signing_secret_hint)
        end
      end

      create = OpenAI::Admin::Organization::WebhookCreateParams.new(**input)
      update = OpenAI::Admin::Organization::WebhookUpdateParams.new(webhook_endpoint_id: "whe_test", url: receiver)
      [retrieved, created, create, update].each do |model|
        refute_includes(model.inspect, "synthetic-receiver")
        refute_includes(model.to_s, "synthetic-receiver")
        assert_equal(receiver, model.url)
        assert_equal(receiver, model.to_h.fetch(:url))
      end

      refute_includes(created.inspect, "synthetic-only")
      refute_includes(created.to_s, "synthetic-only")
      assert_equal("synthetic-only", created.signing_secret)
      WebMock.reset!
    end
  end
end
