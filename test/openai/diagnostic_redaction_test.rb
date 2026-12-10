# frozen_string_literal: true

require_relative "test_helper"

class DiagnosticRedactionTest < Minitest::Test
  class TypedResponse < OpenAI::Internal::Type::BaseModel
    required :count, Integer
  end

  def test_response_models_hide_credentials_only_in_diagnostics
    organization = OpenAI::Models::Admin::Organization
    models = [
      organization::AdminAPIKeyCreateResponse,
      organization::Projects::ServiceAccountCreateResponse::APIKey,
      organization::Projects::ServiceAccounts::APIKeyCreateResponse,
      OpenAI::Models::Realtime::ClientSecretCreateResponse,
      OpenAI::Models::Realtime::RealtimeTranslationClientSecretCreateResponse,
      Class.new(organization::AdminAPIKeyCreateResponse)
    ]

    models.each do |model|
      response = model.new(value: "fake-diagnostic-credential", description: "visible metadata")
      assert_redacted(response)
      assert_equal("fake-diagnostic-credential", response.value)
      assert_equal("fake-diagnostic-credential", response.deep_to_h.fetch(:value))
    end

    response = OpenAI::Models::Beta::ChatKit::ChatSession.new(
      client_secret: "fake-diagnostic-credential",
      description: "visible metadata"
    )
    assert_redacted(response)
    assert_equal("fake-diagnostic-credential", response.client_secret)

    ordinary = OpenAI::Internal::Type::BaseModel.new(value: "ordinary value")
    assert_includes(ordinary.inspect, "ordinary value")
  end

  def test_string_keyed_models_hide_credentials_from_all_diagnostics
    model = OpenAI::Models::Admin::Organization::AdminAPIKeyCreateResponse
    data = JSON.parse("{\"value\":\"fake-diagnostic-credential\",\"description\":\"visible metadata\"}")
    response = model.new(data)

    assert_redacted(response)
    assert_equal("fake-diagnostic-credential", response.deep_to_h.fetch("value"))
    assert_equal("fake-diagnostic-credential", data.fetch("value"))
  end

  def test_service_account_hides_raw_and_typed_nested_credentials
    model = OpenAI::Models::Admin::Organization::Projects::ServiceAccountCreateResponse
    response = OpenAI::Internal::Type::Converter.coerce(
      model,
      {api_key: {value: "fake-diagnostic-credential"}, description: "visible metadata"}
    )

    assert_redacted(response)
    assert_equal("fake-diagnostic-credential", response.api_key.value)
    assert_equal("fake-diagnostic-credential", response.deep_to_h.dig(:api_key, :value))
  end

  def test_container_domain_secret_models_redact_diagnostics
    models = [
      OpenAI::Models::Responses::ContainerNetworkPolicyDomainSecret,
      OpenAI::Models::Beta::BetaContainerNetworkPolicyDomainSecret
    ]
    models.each do |model|
      secret = model.new(domain: "example.com", name: "visible metadata", value: "fake-diagnostic-credential")

      assert_redacted(secret)
      assert_equal("fake-diagnostic-credential", secret.value)
      assert_equal("fake-diagnostic-credential", secret.deep_to_h.fetch(:value))
    end
  end

  def test_container_domain_secrets_are_redacted_inside_raw_policies
    models = [OpenAI::Models::Responses::ContainerAuto, OpenAI::Models::Beta::BetaContainerAuto]
    models.each do |model|
      container = model.new(
        "network_policy" => {
          "type" => "allowlist",
          "allowed_domains" => ["example.com"],
          "domain_secrets" => [
            {"domain" => "example.com", "name" => "visible metadata", "value" => "fake-diagnostic-credential"}
          ]
        }
      )

      assert_redacted(container)
      assert_equal(
        "fake-diagnostic-credential",
        container.deep_to_h.dig("network_policy", "domain_secrets", 0, "value")
      )
    end
  end

  def test_url_diagnostics_redact_query_credentials_and_live_session_ids
    url = URI("https://example.com/v1/l%69ve/x/../sessions/fake-session-id/fork?safe=1;access_token=fake-token")
    logging = OpenAI::Internal::Logging
    error = OpenAI::Errors::APIConnectionError.new(url: url, request_may_have_been_sent: false)

    [logging.safe_url(url), error.url.to_s].each do |diagnostic|
      assert_includes(diagnostic, "safe=1")
      refute_includes(diagnostic, "fake-token")
      refute_includes(diagnostic, "fake-session-id")
    end

    refute_predicate(error, :request_may_have_been_sent?)
    assert_includes(url.to_s, "fake-token")
    assert_includes(url.to_s, "fake-session-id")
  end

  def test_conversion_errors_hide_raw_values_from_diagnostics
    response = TypedResponse.new(count: {input: "fake-private-content"})

    error = assert_raises(OpenAI::Errors::ConversionError) { response.count }

    refute_includes(error.full_message, "fake-private-content")
    assert_includes(error.message, "count")
    assert_equal({input: "fake-private-content"}, response[:count])
  end

  def test_json_parser_errors_preserve_the_error_type_without_response_text
    error = assert_raises(JSON::ParserError) do
      OpenAI::Internal::Util.decode_content(
        {"content-type" => "application/json"},
        stream: ["{\"input\":fake-private-content}".b]
      )
    end

    refute_includes(error.full_message, "fake-private-content")
    assert_nil(error.cause)
  end

  private def assert_redacted(response)
    ["#{response}", response.inspect, {response: [response]}.inspect].each do |diagnostic|
      assert_includes(diagnostic, "[REDACTED]")
      assert_includes(diagnostic, "visible metadata")
      refute_includes(diagnostic, "fake-diagnostic-credential")
    end
  end
end
