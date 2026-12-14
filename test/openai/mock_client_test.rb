# frozen_string_literal: true

require_relative "test_helper"

class OpenAI::Test::MockClientTest < Minitest::Test
  extend Minitest::Serial
  include WebMock::API

  def test_mock_requests_ignore_developer_credentials
    env = {
      "OPENAI_CUSTOM_HEADERS" => "X-Gateway-Auth: fake-gateway",
      "OPENAI_ORG_ID" => "fake-org",
      "OPENAI_PROJECT_ID" => "fake-project",
      "OPENAI_WEBHOOK_SECRET" => "fake-webhook"
    }
    original = env.keys.to_h { [_1, ENV[_1]] }
    WebMock.enable!
    ENV.update(env)
    # Use a fresh singleton without replacing the one shared by resource tests.
    client = Class.new(OpenAI::Test::SingletonClient).instance
    stub_request(:get, %r{/models\z}).to_return_json(status: 200, body: {data: [], object: "list"})
    client.models.list
    assert_requested(:get, %r{/models\z}) do |request|
      assert_equal("Bearer My API Key", request.headers.fetch("Authorization"))
      refute_includes(request.headers.values.join, "fake-")
      true
    end

    assert_nil(client.webhook_secret)
  ensure
    original&.each { |name, value| ENV[name] = value }
    WebMock.reset!
    WebMock.disable!
  end
end
