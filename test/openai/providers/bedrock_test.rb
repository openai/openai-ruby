# frozen_string_literal: true

require_relative "bedrock_test_helper"

class OpenAI::Test::BedrockProviderTest < Minitest::Test
  extend Minitest::Serial
  include OpenAI::Test::BedrockTestHelper

  def test_inference_routes_match_the_documented_model_and_endpoint
    # https://docs.aws.amazon.com/bedrock/latest/userguide/model-cards-openai.html
    mantle_routes = [
      ["openai.gpt-6.1-sol", "/openai/v1"],
      ["openai.gpt-6.2-sol", "/openai/v1"],
      [:"openai.gpt-6.2-sol", "/openai/v1"],
      ["openai.gpt-6.2-sol".encode("UTF-16LE"), "/openai/v1"],
      ["openai.gpt-6.2-astra", "/openai/v1"],
      ["openai.gpt-5.4", "/openai/v1"],
      ["openai.gpt-oss-120b", "/v1"],
      ["openai.gpt-oss-120b".encode("UTF-16LE"), "/v1"],
      ["openai.gpt-oss-safeguard-20b", "/v1"],
      ["us.openai.gpt-6.2-sol", "/v1"]
    ]

    [
      {api_key: "bedrock-token"},
      {access_key_id: "access-key", secret_access_key: "secret-key"}
    ].each do |authentication|
      mantle_routes.each do |model, mantle_prefix|
        [
          [{}, nil, mantle_prefix, "bedrock-mantle.us-east-1.api.aws"],
          [{base_url: "https://proxy.example/v1"}, nil, "/v1", "proxy.example"],
          [{base_url: "https://proxy.example/openai/v1"}, nil, "/openai/v1", "proxy.example"],
          [{}, "https://proxy.example/v1", "/v1", "proxy.example"],
          [{}, "https://proxy.example/openai/v1", "/openai/v1", "proxy.example"],
          [{endpoint: :runtime}, nil, "/openai/v1", "bedrock-runtime.us-east-1.amazonaws.com"]
        ].each do |options, environment_url, prefix, host|
          ENV["AWS_BEDROCK_BASE_URL"] = environment_url
          client = OpenAI::Client.new(
            default_headers: {"Proxy-Authorization" => "Basic fake-proxy"},
            provider: OpenAI::Providers.bedrock(region: "us-east-1", **authentication, **options)
          )
          responses_url = "https://#{host}#{prefix}/responses"
          chat_url = "https://#{host}#{prefix}/chat/completions"
          stub_request(:post, responses_url).to_return_json(status: 200, body: {id: "resp_test", output: []})
          stub_request(:post, chat_url).to_return_json(status: 200, body: {id: "chat_test", choices: []})

          assert_equal("resp_test", client.responses.create(model: model, input: "hello").id)
          assert_equal(
            "chat_test",
            client.chat.completions.create(model: model, messages: [{role: :user, content: "hello"}]).id
          )
          [responses_url, chat_url].each do |url|
            assert_requested(:post, url, times: 1) do |request|
              refute(request.headers.key?("Proxy-Authorization"))
              assert_equal(model.to_s.encode("UTF-8"), JSON.parse(request.body).fetch("model"))
              assert_bedrock_request_authentication(
                request,
                authentication,
                service: options[:endpoint] == :runtime ? "bedrock" : "bedrock-mantle"
              )
            end
          end

          WebMock.reset!
        end
      end
    end
  end

  def test_mantle_inference_without_a_structured_model_id_uses_the_default_path
    client = OpenAI::Client.new(
      provider: OpenAI::Providers.bedrock(region: "us-east-1", api_key: "bedrock-token")
    )
    url = "https://bedrock-mantle.us-east-1.api.aws/v1/responses"
    stub_request(:post, url).to_return_json(status: 200, body: {})

    [{}, {model: 123}, JSON.generate(model: "openai.gpt-6.2-sol")].each do |body|
      client.request(method: :post, path: "responses", body: body)
    end

    assert_requested(:post, url, times: 3) do |request|
      assert_equal("Bearer bedrock-token", request.headers["Authorization"])
    end
  end

  def test_sol_routing_uses_the_final_body_on_retries_without_changing_the_client
    [
      {api_key: "bedrock-token"},
      {access_key_id: "access-key", secret_access_key: "secret-key"}
    ].each do |authentication|
      url = "https://bedrock-mantle.us-east-1.api.aws/openai/v1/responses"
      stub_request(:post, url)
        .to_return(status: 503, body: "", headers: {"retry-after" => "0"})
        .then
        .to_return_json(status: 200, body: {id: "resp_sol", output: []})
      client = OpenAI::Client.new(
        provider: OpenAI::Providers.bedrock(region: "us-east-1", **authentication)
      )
      response = client.responses.create(
        model: "openai.gpt-oss-120b",
        input: "hello",
        request_options: {extra_body: {model: "openai.gpt-6.2-sol"}}
      )

      assert_equal("resp_sol", response.id)
      assert_requested(:post, url, times: 2) do |request|
        assert_bedrock_request_authentication(request, authentication)
      end

      legacy_url = "https://bedrock-mantle.us-east-1.api.aws/v1/responses"
      stub_request(:post, legacy_url).to_return_json(status: 200, body: {id: "resp_oss", output: []})
      assert_equal("resp_oss", client.responses.create(model: "openai.gpt-oss-120b", input: "hello").id)
      assert_equal("https://bedrock-mantle.us-east-1.api.aws/v1", client.base_url.to_s)
      WebMock.reset!
    end
  end

  def test_model_less_followups_use_the_configured_base_url
    [
      {api_key: "bedrock-token"},
      {access_key_id: "access-key", secret_access_key: "secret-key"}
    ].each do |authentication|
      [nil, "https://bedrock-mantle.us-east-1.api.aws/openai/v1"].each do |override|
        [{base_url: override}, {}].each do |options|
          ENV["AWS_BEDROCK_BASE_URL"] = override
          root = override || "https://bedrock-mantle.us-east-1.api.aws/v1"
          url = "#{root}/responses/resp_test"
          stub_request(:get, url).to_return_json(status: 200, body: {id: "resp_test", output: []})
          client = OpenAI::Client.new(
            provider: OpenAI::Providers.bedrock(region: "us-east-1", **authentication, **options)
          )

          assert_equal("resp_test", client.responses.retrieve("resp_test").id)
          assert_requested(:get, url) do |request|
            assert_bedrock_request_authentication(request, authentication)
          end

          WebMock.reset!
        end
      end
    end
  end

  def test_large_sol_input_is_not_parsed_again_to_select_the_route
    url = "https://bedrock-mantle.us-east-1.api.aws/openai/v1/responses"
    stub_request(:post, url)
      .to_return(status: 503, body: "", headers: {"retry-after" => "0"})
      .then
      .to_return_json(status: 200, body: {id: "resp_large", output: []})
    client = OpenAI::Client.new(
      provider: OpenAI::Providers.bedrock(region: "us-east-1", api_key: "bedrock-token")
    )
    input = "large-sol-routing-probe:" + ("x" * (16 * 1024 * 1024))
    parse = JSON.method(:parse)
    checked_parse = lambda do |value, **options|
      flunk("Routing must not parse the encoded request payload") if value.include?("large-sol-routing-probe:")
      parse.call(value, **options)
    end

    JSON.stub(:parse, checked_parse) do
      response = client.responses.create(model: "openai.gpt-6.1-sol", input: input)
      assert_equal("resp_large", response.id)
    end

    assert_requested(:post, url, times: 2)
  end

  def test_explicit_and_environment_mantle_paths_are_preserved
    base_url = "https://bedrock-mantle.us-east-1.api.aws/v1"
    ENV["AWS_BEDROCK_BASE_URL"] = base_url

    [{}, {base_url: base_url}].each do |options|
      client = OpenAI::Client.new(
        provider: OpenAI::Providers.bedrock(region: "us-east-1", api_key: "bedrock-token", **options)
      )

      assert_equal(base_url, client.base_url.to_s)
    end
  end

  def test_mantle_model_discovery_preserves_its_documented_route
    # https://docs.aws.amazon.com/bedrock/latest/userguide/models-get-info.html
    # https://docs.aws.amazon.com/bedrock/latest/userguide/logging-cloudtrail-mantle.html
    [
      {api_key: "bedrock-token"},
      {access_key_id: "access-key", secret_access_key: "secret-key"}
    ].each do |authentication|
      [nil, "https://bedrock-mantle.us-east-1.api.aws/openai/v1"].each do |override|
        [{base_url: override}, {}].each do |options|
          ENV["AWS_BEDROCK_BASE_URL"] = override
          root = override || "https://bedrock-mantle.us-east-1.api.aws/v1"
          [nil, "openai.test-model"].each do |model|
            url = "#{root}/models#{model ? "/#{model}" : ""}"
            stub_request(:get, url).to_return_json(
              status: 200,
              body: model ? {id: model} : {data: [{id: "openai.test-model"}]}
            )
            client = OpenAI::Client.new(
              provider: OpenAI::Providers.bedrock(region: "us-east-1", **authentication, **options)
            )

            result = model ? client.models.retrieve(model) : client.models.list.data.fetch(0)
            assert_equal("openai.test-model", result.id)
            assert_requested(:get, url) do |request|
              assert_bedrock_request_authentication(request, authentication)
            end

            WebMock.reset!
          end
        end
      end
    end
  end

  def test_sol_routing_does_not_match_other_routes_or_methods
    client = OpenAI::Client.new(
      provider: OpenAI::Providers.bedrock(region: "us-east-1", api_key: "bedrock-token")
    )
    [
      [:put, "responses"],
      [:patch, "chat/completions"],
      [:post, "models"],
      [:delete, "models/openai.test-model"],
      [:get, "models-extra"],
      [:get, "models/openai.test-model/extra"],
      [:post, "responses/compact"],
      [:post, "responses/resp_test/cancel"]
    ].each do |method, path|
      url = "https://bedrock-mantle.us-east-1.api.aws/v1/#{path}"
      stub_request(method, url).to_return_json(status: 200, body: {})
      client.request(method: method, path: path, body: {model: "openai.gpt-6.1-sol"})

      assert_requested(method, url, times: 1) do |request|
        assert_equal("Bearer bedrock-token", request.headers["Authorization"])
      end
    end
  end

  def test_bearer_provider_owns_endpoint_and_authentication
    stub_request(:get, "https://bedrock-mantle.us-east-1.api.aws/v1/models")
      .to_return_json(status: 200, body: {})

    client = OpenAI::Client.new(
      provider: OpenAI::Providers.bedrock(region: "us-east-1", api_key: "bedrock-token")
    )
    client.request({method: :get, path: "models"})

    assert_equal("https://bedrock-mantle.us-east-1.api.aws/v1", client.base_url.to_s)
    assert_requested(:get, "https://bedrock-mantle.us-east-1.api.aws/v1/models") do |request|
      assert_equal("Bearer bedrock-token", request.headers["Authorization"])
    end
  end

  def test_provider_ignores_ambient_openai_configuration
    ENV["OPENAI_API_KEY"] = "openai-key"
    ENV["OPENAI_ADMIN_KEY"] = "openai-admin-key"
    ENV["OPENAI_BASE_URL"] = "https://api.example.com/v1"
    ENV["OPENAI_ORG_ID"] = "org-example"
    ENV["OPENAI_PROJECT_ID"] = "project-example"
    ENV["OPENAI_CUSTOM_HEADERS"] = "x-openai-custom: should-not-leak"
    url = "https://bedrock-mantle.us-east-1.api.aws/v1/models"
    stub_request(:get, url).to_return_json(status: 200, body: {})

    client = OpenAI::Client.new(
      provider: OpenAI::Providers.bedrock(region: "us-east-1", api_key: "bedrock-token")
    )
    client.request({method: :get, path: "models"})

    assert_requested(:get, url) do |request|
      headers = request.headers.transform_keys(&:downcase)
      assert_equal("Bearer bedrock-token", headers["authorization"])
      refute_includes(headers, "openai-organization")
      refute_includes(headers, "openai-project")
      refute_includes(headers, "x-openai-custom")
    end
  end

  def test_provider_authentication_overrides_explicit_default_headers
    url = "https://bedrock-mantle.us-east-1.api.aws/v1/models"
    stub_request(:get, url).to_return_json(status: 200, body: {})

    client = OpenAI::Client.new(
      provider: OpenAI::Providers.bedrock(region: "us-east-1", api_key: "bedrock-token"),
      default_headers: {
        "Authorization" => "Bearer string-custom",
        :Authorization => "Bearer symbol-custom",
        :"X-Cost-Center" => "finance"
      }
    )
    refute_includes(client.headers, :authorization)
    client.request({method: :get, path: "models"})

    assert_requested(:get, url) do |request|
      headers = request.headers.transform_keys(&:downcase)
      assert_equal("Bearer bedrock-token", headers["authorization"])
      assert_equal("finance", headers["x-cost-center"])
    end
  end

  def test_provider_rejects_top_level_authentication_and_routing
    provider = OpenAI::Providers.bedrock(region: "us-east-1", api_key: "bedrock-token")

    error = assert_raises(ArgumentError) do
      OpenAI::Client.new(provider: provider, api_key: "openai-key", base_url: "https://example.com")
    end

    assert_match(/`api_key`, `base_url`/, error.message)
    assert_match(/`bedrock\(\.\.\.\)`/, error.message)
  end

  def test_default_chain_reads_the_aws_credentials_file
    ENV["AWS_BEARER_TOKEN_BEDROCK"] = "ignored-bearer-token"
    File.write(
      ENV.fetch("AWS_SHARED_CREDENTIALS_FILE"),
      <<~INI
        [default]
        aws_access_key_id = file-access-key
        aws_secret_access_key = file-secret-key
        aws_session_token = file-session-token
      INI
    )
    url = "https://bedrock-mantle.us-east-1.api.aws/v1/models"
    stub_request(:get, url).to_return_json(status: 200, body: {})

    client = OpenAI::Client.new(
      provider: OpenAI::Providers.bedrock(region: "us-east-1", api_key: nil),
      max_retries: 0
    )
    client.request({method: :get, path: "models"})

    assert_requested(:get, url) do |request|
      assert_includes(request.headers.fetch("Authorization"), "Credential=file-access-key/")
      assert_equal("file-session-token", request.headers["X-Amz-Security-Token"])
    end
  end

  def test_default_chain_reports_missing_credentials
    runtime = OpenAI::Internal::Provider.configure(
      OpenAI::Providers.bedrock(region: "us-east-1", api_key: nil)
    )

    error = assert_raises(OpenAI::Errors::Error) do
      runtime.prepare_request.call(bedrock_request)
    end

    assert_equal(OpenAI::Providers::Bedrock::MISSING_CREDENTIALS_MESSAGE, error.message)
  end

  def test_named_profile_resolves_credentials_and_region_from_shared_config
    ENV["AWS_BEARER_TOKEN_BEDROCK"] = "ignored-bearer-token"
    File.write(
      ENV.fetch("AWS_SHARED_CREDENTIALS_FILE"),
      <<~INI
        [engineering]
        aws_access_key_id = profile-access-key
        aws_secret_access_key = profile-secret-key
      INI
    )
    File.write(
      ENV.fetch("AWS_CONFIG_FILE"),
      <<~INI
        [profile engineering]
        region = us-west-2
      INI
    )
    reset_shared_config
    url = "https://bedrock-mantle.us-west-2.api.aws/v1/models"
    stub_request(:get, url).to_return_json(status: 200, body: {})

    client = OpenAI::Client.new(provider: OpenAI::Providers.bedrock(profile: "engineering"))
    client.request({method: :get, path: "models"})

    assert_requested(:get, url) do |request|
      assert_includes(request.headers.fetch("Authorization"), "Credential=profile-access-key/")
      assert_includes(request.headers.fetch("Authorization"), "/us-west-2/bedrock-mantle/aws4_request")
    end
  end

  def test_named_profile_does_not_construct_unused_process_credentials
    File.write(
      ENV.fetch("AWS_SHARED_CREDENTIALS_FILE"),
      <<~INI
        [engineering]
        aws_access_key_id = profile-access-key
        aws_secret_access_key = profile-secret-key
      INI
    )
    File.write(
      ENV.fetch("AWS_CONFIG_FILE"),
      <<~INI
        [profile engineering]
        credential_process = unused-process
      INI
    )
    reset_shared_config
    url = "https://bedrock-mantle.us-east-1.api.aws/v1/models"
    stub_request(:get, url).to_return_json(status: 200, body: {})
    process_calls = 0
    process_constructor = lambda do |_command|
      process_calls += 1
      raise "unused process credentials must not be constructed"
    end

    Aws::ProcessCredentials.stub(:new, process_constructor) do
      client = OpenAI::Client.new(
        provider: OpenAI::Providers.bedrock(region: "us-east-1", profile: "engineering")
      )
      client.request({method: :get, path: "models"})
    end

    assert_equal(0, process_calls)
    assert_requested(:get, url) do |request|
      assert_includes(request.headers.fetch("Authorization"), "Credential=profile-access-key/")
    end
  end

  def test_named_profile_continues_to_process_credentials_after_unset_candidates
    File.write(
      ENV.fetch("AWS_CONFIG_FILE"),
      <<~INI
        [profile engineering]
        credential_process = selected-process
      INI
    )
    reset_shared_config
    url = "https://bedrock-mantle.us-east-1.api.aws/v1/models"
    stub_request(:get, url).to_return_json(status: 200, body: {})
    process_calls = 0
    process_constructor = lambda do |_command|
      process_calls += 1
      Aws::Credentials.new("process-access-key", "process-secret-key")
    end

    Aws::ProcessCredentials.stub(:new, process_constructor) do
      client = OpenAI::Client.new(
        provider: OpenAI::Providers.bedrock(region: "us-east-1", profile: "engineering")
      )
      client.request({method: :get, path: "models"})
    end

    assert_equal(1, process_calls)
    assert_requested(:get, url) do |request|
      assert_includes(request.headers.fetch("Authorization"), "Credential=process-access-key/")
    end
  end

  def test_named_profile_does_not_downgrade_after_higher_priority_provider_error
    File.write(
      ENV.fetch("AWS_SHARED_CREDENTIALS_FILE"),
      <<~INI
        [engineering]
        aws_access_key_id = profile-access-key
        aws_secret_access_key = profile-secret-key
      INI
    )
    reset_shared_config
    config = Aws.shared_config
    failing_web_identity = lambda do |**_options|
      raise "higher priority provider failed"
    end

    error = config.stub(:assume_role_web_identity_credentials_from_config, failing_web_identity) do
      runtime = OpenAI::Internal::Provider.configure(
        OpenAI::Providers.bedrock(region: "us-east-1", profile: "engineering")
      )
      assert_raises(OpenAI::Errors::Error) do
        runtime.prepare_request.call(bedrock_request)
      end
    end

    assert_equal(OpenAI::Providers::Bedrock::CREDENTIAL_RESOLUTION_MESSAGE, error.message)
    assert_equal("higher priority provider failed", error.cause.message)
  end

  def test_named_profile_reads_shared_credentials_when_config_is_disabled
    ENV["AWS_SDK_CONFIG_OPT_OUT"] = "true"
    File.write(
      ENV.fetch("AWS_SHARED_CREDENTIALS_FILE"),
      <<~INI
        [engineering]
        aws_access_key_id = profile-access-key
        aws_secret_access_key = profile-secret-key
      INI
    )
    reset_shared_config
    url = "https://bedrock-mantle.us-west-2.api.aws/v1/models"
    stub_request(:get, url).to_return_json(status: 200, body: {})

    client = OpenAI::Client.new(
      provider: OpenAI::Providers.bedrock(region: "us-west-2", profile: "engineering")
    )
    client.request({method: :get, path: "models"})

    assert_requested(:get, url) do |request|
      assert_includes(request.headers.fetch("Authorization"), "Credential=profile-access-key/")
    end
  end

  def test_missing_named_profile_reports_a_credential_resolution_error
    error = assert_raises(ArgumentError) do
      OpenAI::Client.new(provider: OpenAI::Providers.bedrock(profile: "missing"))
    end

    assert_equal(OpenAI::Providers::Bedrock::MISSING_REGION_MESSAGE, error.message)

    runtime = OpenAI::Internal::Provider.configure(
      OpenAI::Providers.bedrock(region: "us-east-1", profile: "missing")
    )

    error = assert_raises(OpenAI::Errors::Error) do
      runtime.prepare_request.call(bedrock_request)
    end

    assert_equal(OpenAI::Providers::Bedrock::CREDENTIAL_RESOLUTION_MESSAGE, error.message)
  end

  def test_default_chain_honors_aws_profile
    ENV["AWS_PROFILE"] = "selected"
    File.write(
      ENV.fetch("AWS_SHARED_CREDENTIALS_FILE"),
      <<~INI
        [selected]
        aws_access_key_id = selected-access-key
        aws_secret_access_key = selected-secret-key
      INI
    )
    File.write(
      ENV.fetch("AWS_CONFIG_FILE"),
      <<~INI
        [profile selected]
        region = us-east-2
      INI
    )
    reset_shared_config
    url = "https://bedrock-mantle.us-east-2.api.aws/v1/models"
    stub_request(:get, url).to_return_json(status: 200, body: {})

    client = OpenAI::Client.new(provider: OpenAI::Providers.bedrock(api_key: nil))
    client.request({method: :get, path: "models"})

    assert_requested(:get, url) do |request|
      assert_includes(request.headers.fetch("Authorization"), "Credential=selected-access-key/")
    end
  end

  def test_endpoint_precedence_and_normalization
    ENV["AWS_BEDROCK_BASE_URL"] = "https://environment.example/openai/v1/responses/response-id"

    environment_client = OpenAI::Client.new(
      provider: OpenAI::Providers.bedrock(region: "us-east-1", api_key: "bedrock-token")
    )
    derived_client = OpenAI::Client.new(
      provider: OpenAI::Providers.bedrock(
        region: "us-west-2",
        base_url: nil,
        api_key: "bedrock-token"
      )
    )
    custom_client = OpenAI::Client.new(
      provider: OpenAI::Providers.bedrock(
        base_url: "https://explicit.example/openai/v1",
        api_key: "bedrock-token"
      )
    )

    assert_equal("https://environment.example/openai/v1", environment_client.base_url.to_s)
    assert_equal("https://bedrock-mantle.us-west-2.api.aws/v1", derived_client.base_url.to_s)
    assert_equal("https://explicit.example/openai/v1", custom_client.base_url.to_s)

    sigv4_runtime = OpenAI::Internal::Provider.configure(
      OpenAI::Providers.bedrock(
        endpoint: :mantle,
        region: "us-east-1",
        base_url: "https://gateway.example/openai/v1",
        access_key_id: "access-key",
        secret_access_key: "secret-key"
      )
    )
    prepared = sigv4_runtime.prepare_request.call(
      bedrock_request("https://gateway.example/openai/v1/models")
    )
    assert_includes(prepared.dig(:headers, "authorization"), "bedrock-mantle/aws4_request")
  end

  def test_custom_signed_endpoints_default_to_mantle
    ENV["AWS_BEDROCK_BASE_URL"] = "https://environment.example/openai/v1"
    custom_endpoints = {
      "https://environment.example/openai/v1" => {},
      "https://gateway.example/openai/v1" => {base_url: "https://gateway.example/openai/v1"}
    }

    custom_endpoints.each do |base_url, options|
      runtime = OpenAI::Internal::Provider.configure(
        OpenAI::Providers.bedrock(
          region: "us-east-1",
          access_key_id: "access-key",
          secret_access_key: "secret-key",
          **options
        )
      )
      prepared = runtime.prepare_request.call(bedrock_request("#{base_url}/models"))

      assert_includes(prepared.dig(:headers, "authorization"), "/us-east-1/bedrock-mantle/aws4_request")
    end
  end

  def test_sigv4_matches_the_shared_fixture
    fixture = JSON.parse(
      File.read(File.expand_path("../../fixtures/bedrock/v1/sigv4.json", __dir__))
    )
    credentials = fixture.fetch("credentials")
    provider = OpenAI::Providers.bedrock(
      region: fixture.fetch("region"),
      access_key_id: credentials.fetch("accessKeyId"),
      secret_access_key: credentials.fetch("secretAccessKey"),
      session_token: credentials.fetch("sessionToken")
    )
    runtime = OpenAI::Internal::Provider.configure(provider)
    request_fixture = fixture.fetch("request")
    request = {
      method: request_fixture.fetch("method").downcase.to_sym,
      url: URI(request_fixture.fetch("url")),
      headers: {"content-type" => request_fixture.fetch("contentType")},
      body: request_fixture.fetch("body")
    }

    Thread.current.thread_variable_set(:time_now, Time.iso8601(fixture.fetch("signingDate")))
    prepared = runtime.prepare_request.call(request)
    headers = prepared.fetch(:headers)
    expected = fixture.fetch("expected")

    assert_equal(expected.fetch("date"), headers["x-amz-date"])
    assert_equal(expected.fetch("payloadHash"), headers["x-amz-content-sha256"])
    assert_equal(credentials.fetch("sessionToken"), headers["x-amz-security-token"])
    assert_equal(expected.fetch("authorization"), headers["authorization"])
    assert_equal(false, prepared.fetch(:follow_redirects))
  end

  def test_sigv4_signs_the_serialized_body_sent_by_the_transport
    url = "https://bedrock-mantle.us-east-1.api.aws/v1/responses"
    requests = []
    stub_request(:post, url).to_return do |request|
      requests << request
      {status: 200, body: "{}", headers: {"content-type" => "application/json"}}
    end

    client = OpenAI::Client.new(
      provider: OpenAI::Providers.bedrock(
        region: "us-east-1",
        access_key_id: "access-key",
        secret_access_key: "secret-key"
      ),
      default_headers: {
        "X-Amz-Content-Sha256": "injected-hash",
        "X-Amz-Date": "injected-date",
        "X-Amz-Security-Token": "injected-token"
      }
    )

    client.request(
      {
        method: :post,
        path: "responses",
        body: {model: "openai.test-model", input: "hello"}
      }
    )

    request = requests.fetch(0)
    assert_equal(Digest::SHA256.hexdigest(request.body), request.headers["X-Amz-Content-Sha256"])
    refute_equal("injected-date", request.headers["X-Amz-Date"])
    refute_includes(request.headers, "X-Amz-Security-Token")
    assert_includes(request.headers.fetch("Authorization"), "bedrock-mantle/aws4_request")
  end

  def test_custom_credentials_are_refreshed_and_request_is_resigned_on_retry
    calls = 0
    credential_provider = lambda do
      calls += 1
      Aws::Credentials.new("retry-access-#{calls}", "retry-secret-#{calls}")
    end

    url = "https://bedrock-mantle.us-east-1.api.aws/v1/models"
    authorizations = []
    retry_counts = []
    stub_request(:get, url).to_return do |request|
      authorizations << request.headers.fetch("Authorization")
      retry_counts << request.headers.fetch("X-Stainless-Retry-Count")
      {
        status: authorizations.length == 1 ? 500 : 200,
        body: "{}",
        headers: {"content-type" => "application/json"}
      }
    end

    client = OpenAI::Client.new(
      provider: OpenAI::Providers.bedrock(
        region: "us-east-1",
        credentials_provider: credential_provider
      ),
      max_retries: 1,
      initial_retry_delay: 0,
      max_retry_delay: 0
    )
    client.request({method: :get, path: "models"})

    assert_equal(2, calls)
    assert_includes(authorizations[0], "Credential=retry-access-1/")
    assert_includes(authorizations[1], "Credential=retry-access-2/")
    assert_equal(%w[0 1], retry_counts)
  end

  def test_custom_credential_provider_shapes_and_errors
    credentials = Aws::Credentials.new("custom-access", "custom-secret")
    object_provider = Struct.new(:credentials).new(credentials)
    nested_provider = Struct.new(:credentials).new(credentials)

    [object_provider, -> { nested_provider }].each do |credential_provider|
      runtime = OpenAI::Internal::Provider.configure(
        OpenAI::Providers.bedrock(
          region: "us-east-1",
          credentials_provider: credential_provider
        )
      )
      prepared = runtime.prepare_request.call(bedrock_request)

      assert_includes(prepared.dig(:headers, "authorization"), "Credential=custom-access/")
    end

    [-> { Aws::Credentials.new("", "custom-secret") }, -> { }].each do |credential_provider|
      invalid_runtime = OpenAI::Internal::Provider.configure(
        OpenAI::Providers.bedrock(
          region: "us-east-1",
          credentials_provider: credential_provider
        )
      )
      error = assert_raises(OpenAI::Errors::Error) do
        invalid_runtime.prepare_request.call(bedrock_request)
      end

      assert_equal(OpenAI::Providers::Bedrock::CREDENTIAL_RESOLUTION_MESSAGE, error.message)
    end

    failing_runtime = OpenAI::Internal::Provider.configure(
      OpenAI::Providers.bedrock(
        region: "us-east-1",
        credentials_provider: -> { raise "credential provider failed" }
      )
    )
    error = assert_raises(OpenAI::Errors::Error) do
      failing_runtime.prepare_request.call(bedrock_request)
    end

    assert_equal(OpenAI::Providers::Bedrock::CREDENTIAL_RESOLUTION_MESSAGE, error.message)
    assert_equal("credential provider failed", error.cause.message)
  end

  def test_bearer_provider_refreshes_the_environment_token_per_attempt
    ENV["AWS_BEARER_TOKEN_BEDROCK"] = "first-token"
    provider = OpenAI::Providers.bedrock(region: "us-east-1")
    runtime = OpenAI::Internal::Provider.configure(provider)
    request = {
      method: :get,
      url: URI("https://bedrock-mantle.us-east-1.api.aws/v1/models"),
      headers: {},
      body: nil
    }

    first = runtime.prepare_request.call(request)
    ENV["AWS_BEARER_TOKEN_BEDROCK"] = "second-token"
    second = runtime.prepare_request.call(request)

    assert_equal("Bearer first-token", first.dig(:headers, "authorization"))
    assert_equal("Bearer second-token", second.dig(:headers, "authorization"))
  end

  def test_bearer_provider_is_refreshed_and_validated
    tokens = %w[first-token second-token]
    runtime = OpenAI::Internal::Provider.configure(
      OpenAI::Providers.bedrock(region: "us-east-1", token_provider: -> { tokens.shift })
    )

    first = runtime.prepare_request.call(bedrock_request)
    second = runtime.prepare_request.call(first)

    assert_equal("Bearer second-token", second.dig(:headers, "authorization"))

    invalid_runtime = OpenAI::Internal::Provider.configure(
      OpenAI::Providers.bedrock(region: "us-east-1", token_provider: -> { " " })
    )
    error = assert_raises(OpenAI::Errors::Error) do
      invalid_runtime.prepare_request.call(bedrock_request)
    end

    assert_match(/must return a non-empty string/, error.message)

    failing_runtime = OpenAI::Internal::Provider.configure(
      OpenAI::Providers.bedrock(
        region: "us-east-1",
        token_provider: -> { raise "token provider failed" }
      )
    )
    error = assert_raises(OpenAI::Errors::Error) do
      failing_runtime.prepare_request.call(bedrock_request)
    end

    assert_equal("Failed to resolve a bearer credential for Bedrock.", error.message)
    assert_equal("token provider failed", error.cause.message)
  end

  def test_provider_rejects_cross_origin_authentication
    runtime = OpenAI::Internal::Provider.configure(
      OpenAI::Providers.bedrock(region: "us-east-1", api_key: "bedrock-token")
    )
    request = bedrock_request("https://example.com/openai/v1/models")

    error = assert_raises(OpenAI::Errors::Error) { runtime.prepare_request.call(request) }

    assert_match(/Refusing to authenticate.*other than the configured provider URL/, error.message)
  end

  def test_provider_rejects_custom_authorization_and_non_replayable_bodies
    bearer_runtime = OpenAI::Internal::Provider.configure(
      OpenAI::Providers.bedrock(region: "us-east-1", api_key: "bedrock-token")
    )
    custom_auth = {
      method: :get,
      url: URI("https://bedrock-mantle.us-east-1.api.aws/v1/models"),
      headers: {"authorization" => "Bearer custom"},
      body: nil
    }
    error = assert_raises(OpenAI::Errors::Error) { bearer_runtime.prepare_request.call(custom_auth) }
    assert_match(/custom `Authorization` header/, error.message)

    sigv4_runtime = OpenAI::Internal::Provider.configure(
      OpenAI::Providers.bedrock(
        region: "us-east-1",
        access_key_id: "access-key",
        secret_access_key: "secret-key"
      )
    )
    streaming_body = custom_auth.merge(headers: {}, method: :post, body: StringIO.new("body"))
    error = assert_raises(OpenAI::Errors::Error) { sigv4_runtime.prepare_request.call(streaming_body) }
    assert_match(/replayable request body/, error.message)
  end

  def test_provider_rejects_symbol_request_authorization_header
    client = OpenAI::Client.new(
      provider: OpenAI::Providers.bedrock(region: "us-east-1", api_key: "bedrock-token")
    )

    error = assert_raises(OpenAI::Errors::Error) do
      client.request(
        {method: :get, path: "models", options: {extra_headers: {Authorization: "Bearer custom"}}}
      )
    end

    assert_match(/custom `Authorization` header/, error.message)
  end

  def test_sigv4_rejects_redirects_and_mismatched_canonical_regions
    provider = OpenAI::Providers.bedrock(
      region: "us-east-1",
      access_key_id: "access-key",
      secret_access_key: "secret-key"
    )
    source = "https://bedrock-mantle.us-east-1.api.aws/v1/models"
    target = "https://bedrock-mantle.us-east-1.api.aws/v1/redirected"
    stub_request(:get, source).to_return(status: 307, headers: {"location" => target}, body: "")
    stub_request(:get, target).to_return_json(status: 200, body: {})

    client = OpenAI::Client.new(provider: provider, max_retries: 0)
    error = assert_raises(OpenAI::Errors::APIStatusError) do
      client.request({method: :get, path: "models"})
    end

    assert_equal(307, error.status)
    assert_not_requested(:get, target)

    error = assert_raises(ArgumentError) do
      OpenAI::Providers.bedrock(
        region: "us-east-1",
        base_url: "https://bedrock-mantle.us-west-2.api.aws/v1",
        access_key_id: "access-key",
        secret_access_key: "secret-key"
      )
    end

    assert_match(/region `us-west-2` does not match.*`us-east-1`/, error.message)
  end

  def test_authentication_modes_are_validated
    assert_raises(ArgumentError) do
      OpenAI::Providers.bedrock(region: "us-east-1", access_key_id: "access-key")
    end

    assert_raises(ArgumentError) do
      OpenAI::Providers.bedrock(
        region: "us-east-1",
        api_key: "bedrock-token",
        profile: "engineering"
      )
    end

    assert_raises(ArgumentError) do
      OpenAI::Providers.bedrock(
        region: "us-east-1",
        access_key_id: "access-key",
        secret_access_key: "secret-key",
        profile: "engineering"
      )
    end
  end

  def test_provider_handles_are_opaque_and_reject_foreign_values
    provider = OpenAI::Providers.bedrock(region: "us-east-1", api_key: "bedrock-token")

    assert_instance_of(OpenAI::Provider, provider)
    assert_equal("#<OpenAI::Provider>", provider.inspect)
    assert_predicate(provider, :frozen?)
    assert_raises(NoMethodError) { provider.definition }
    assert_raises(NoMethodError) { OpenAI::Provider.new(Object.new) }

    error = assert_raises(ArgumentError) do
      OpenAI::Internal::Provider.name(Object.new)
    end

    assert_match(/Invalid provider/, error.message)

    error = assert_raises(ArgumentError) { OpenAI::Client.new(provider: false) }
    assert_match(/Invalid provider/, error.message)
  end

  def test_configuration_values_are_validated
    cases = [
      [{region: " "}, /AWS `region` must not be empty/],
      [{region: Object.new}, /AWS `region` must not be empty/],
      [{region: "us-east-1", profile: " "}, /AWS `profile` must not be empty/],
      [{region: "us-east-1", base_url: " "}, /`base_url` must not be empty/],
      [{region: "us-east-1", base_url: "relative", api_key: "token"}, /absolute HTTP or HTTPS/],
      [{region: "us-east-1", base_url: "https://[", api_key: "token"}, /absolute HTTP or HTTPS/],
      [
        {region: "us-east-1", access_key_id: " ", secret_access_key: "secret"},
        /require non-empty/
      ],
      [
        {
          region: "us-east-1",
          access_key_id: "access",
          secret_access_key: "secret",
          session_token: " "
        },
        /`session_token` must not be empty/
      ],
      [{region: "us-east-1", session_token: "token"}, /require both/],
      [{region: "us-east-1", api_key: " "}, /bearer credential must not be empty/],
      [
        {region: "us-east-1", api_key: "token", token_provider: -> { "token" }},
        /mutually exclusive/
      ],
      [{region: "us-east-1", token_provider: Object.new}, /must respond to `call`/],
      [{region: "us-east-1", token_provider: false}, /must respond to `call`/],
      [{region: "us-east-1", credentials_provider: Object.new}, /must respond to `call` or `credentials`/],
      [{region: "us-east-1", credentials_provider: false}, /must respond to `call` or `credentials`/],
      [{api_key: "token"}, /requires an AWS region/]
    ]

    cases.each do |options, message|
      error = assert_raises(ArgumentError, options.inspect) do
        OpenAI::Providers.bedrock(**options)
      end

      assert_match(message, error.message, options.inspect)
    end

    provider = OpenAI::Providers.bedrock(
      base_url: "https://example.com/",
      api_key: "token"
    )
    client = OpenAI::Client.new(provider: provider)
    assert_equal("https://example.com", client.base_url.to_s)
  end

  def test_internal_request_errors_are_not_reported_as_credential_errors
    bearer_runtime = OpenAI::Internal::Provider.configure(
      OpenAI::Providers.bedrock(region: "us-east-1", api_key: "bedrock-token")
    )
    error = assert_raises(KeyError) do
      bearer_runtime.prepare_request.call(bedrock_request.except(:url))
    end

    assert_match(/url/, error.message)

    sigv4_runtime = OpenAI::Internal::Provider.configure(
      OpenAI::Providers.bedrock(
        region: "us-east-1",
        access_key_id: "access-key",
        secret_access_key: "secret-key"
      )
    )
    error = assert_raises(KeyError) do
      sigv4_runtime.prepare_request.call(bedrock_request.except(:method))
    end

    assert_match(/method/, error.message)
  end

  private def assert_bedrock_request_authentication(request, authentication, service: "bedrock-mantle")
    if authentication.key?(:api_key)
      assert_equal("Bearer bedrock-token", request.headers["Authorization"])
    else
      signed_headers = request.headers.fetch("Authorization")[/SignedHeaders=([^,]+)/, 1].split(";")
      refute_includes(signed_headers, "proxy-authorization")
      signature = Aws::Sigv4::Signer
        .new(
          service: service,
          region: "us-east-1",
          access_key_id: "access-key",
          secret_access_key: "secret-key"
        )
        .sign_request(
          http_method: request.method.to_s.upcase,
          url: request.uri.to_s,
          headers: request.headers.select { |name, _| signed_headers.include?(name.downcase) },
          body: request.body || ""
        )
      assert_equal(signature.headers.fetch("authorization"), request.headers["Authorization"])
    end
  end

end
