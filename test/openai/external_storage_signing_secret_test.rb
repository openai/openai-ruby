# frozen_string_literal: true

require_relative "test_helper"

class OpenAI::Test::ExternalStorageSigningSecretTest < Minitest::Test
  def test_diagnostics_redact_the_secret_and_preserve_explicit_access
    secret = "test-only-one-time-signing-secret"
    wire = {
      id: "storage_test",
      object: "organization.external_storage",
      created_at: 0,
      geography: "us",
      project_id: "proj_test",
      status: "pending",
      provider: {
        type: "custom_endpoint",
        endpoint_url: "https://example.com/storage",
        signing_secret: secret,
        signing_secret_hint: "visible-hint"
      }
    }
    response = OpenAI::Internal::Type::Converter.coerce(
      OpenAI::Admin::Organization::ExternalStorageConfiguration,
      wire
    )
    assert_instance_of(OpenAI::Admin::Organization::CustomEndpointProvider, response.provider)

    [response.provider, response].each do |model|
      [model.inspect, model.to_s].each do |diagnostic|
        refute_includes(diagnostic, secret)
        assert_includes(diagnostic, "[REDACTED]")
        assert_includes(diagnostic, "visible-hint")
      end
    end

    assert_equal(secret, response.provider.signing_secret)
    assert_equal(secret, response.provider.to_h.fetch(:signing_secret))
    assert_equal(secret, response.deep_to_h.fetch(:provider).fetch(:signing_secret))
    assert_equal(secret, JSON.parse(response.to_json).fetch("provider").fetch("signing_secret"))
  end
end
