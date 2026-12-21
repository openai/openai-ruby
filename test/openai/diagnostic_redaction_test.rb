# frozen_string_literal: true

require_relative "test_helper"

class DiagnosticRedactionTest < Minitest::Test
  class TypedResponse < OpenAI::Internal::Type::BaseModel
    required :count, Integer
  end

  def test_mcp_tool_definitions_hide_credentials_only_in_diagnostics
    models = [OpenAI::Models::Responses::Tool::Mcp, OpenAI::Models::Beta::BetaTool::Mcp]
    models.each do |model|
      token = "fake-diagnostic-credential"
      tool = model.new(server_label: "visible metadata", authorization: token, headers: {"X-Key" => token})
      assert_redacted(tool)
      wire = JSON.parse(tool.to_json)
      assert_equal(token, wire.fetch("authorization"))
      assert_equal(token, wire.fetch("headers").fetch("X-Key"))
    end
  end

  def test_unconverted_mcp_definitions_hide_credentials_in_diagnostics
    entries = [OpenAI::Models::Responses::ToolDefinitionEntry, OpenAI::Models::Beta::BetaToolDefinitionEntry]
    token = "fake-diagnostic-credential"
    raw = {type: "mcp", server_label: "visible metadata", authorization: token, headers: {"X-Key" => token}}

    entries.each do |model|
      [raw, raw.transform_keys(&:to_s)].each do |definition|
        entry = model.new(definition: definition)
        assert_redacted(entry)
        wire = JSON.parse(entry.to_json).fetch("definition")
        assert_equal(token, wire.fetch("authorization"))
        assert_equal(token, wire.fetch("headers").fetch("X-Key"))
      end
    end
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

  def test_raw_mcp_create_tools_hide_credentials_only_in_diagnostics
    raw = {
      type: "mcp",
      server_label: "fixture server",
      authorization: "fake-inline-token",
      headers: {"X-Fixture" => "fake-inline-header"},
      server_url: "https://example.invalid/mcp?key=fake-inline-url"
    }

    [OpenAI::Responses::ResponseCreateParams, OpenAI::Beta::ResponseCreateParams].each do |model|
      assert_tool_diagnostics(model, {tools: [raw]}, "fixture server")
    end
  end

  def test_nested_mcp_tools_hide_credentials_only_in_diagnostics
    raw = {
      type: :mcp,
      server_label: "fixture server",
      authorization: "fake-inline-token",
      headers: {"X-Fixture" => "fake-inline-header"},
      server_url: "https://example.invalid/mcp?key=fake-inline-url"
    }
    models = {
      OpenAI::Responses::ResponseCreateParams => OpenAI::Responses::Tool::Mcp,
      OpenAI::Beta::ResponseCreateParams => OpenAI::Models::Beta::BetaTool::Mcp
    }

    models.each do |request, mcp|
      [raw, mcp.new(**raw)].each do |tool|
        [:additional_tools, :tool_search_output].each do |type|
          assert_tool_diagnostics(request, {input: [{type: type, role: :developer, tools: [tool]}]}, "fixture server")
        end
      end
    end
  end

  def test_concrete_tool_search_mcp_hides_credentials_only_in_diagnostics
    models = {
      OpenAI::Responses::ResponseCreateParams => OpenAI::Responses::ResponseToolSearchOutputItemParam,
      OpenAI::Beta::ResponseCreateParams => OpenAI::Models::Beta::BetaResponseToolSearchOutputItemParam
    }
    models.each do |request, item|
      tool = assert_concrete_mcp_diagnostics(item::Tool::Mcp)
      input = item.new(type: :tool_search_output, tools: [tool])
      assert_tool_diagnostics(request, {input: [input]}, "fixture server")
    end
  end

  def test_concrete_realtime_mcp_hides_credentials_only_in_diagnostics
    realtime = OpenAI::Models::Realtime
    [
      realtime::RealtimeResponseCreateMcpTool,
      realtime::RealtimeToolsConfigUnion::Mcp,
      realtime::RealtimeSessionCreateResponse::Tool::McpTool
    ].each { assert_concrete_mcp_diagnostics(_1) }
  end

  def test_live_mcp_hides_credentials_only_in_diagnostics
    assert_concrete_mcp_diagnostics(OpenAI::Live::McpTool)
  end

  def test_agent_mcp_transport_hides_credentials_only_in_diagnostics
    beta = OpenAI::Models::Beta
    token = "fake-inline-token"
    server_url = "https://example.invalid/mcp?key=fake-inline-url"
    fields = {server_url: server_url, authorization: token, headers: {"X-Fixture" => token}}
    typed_transport = beta::McpTransportParam::HTTP.new(**fields)
    raw_transport = {type: :http, **fields}
    typed_tools = [typed_transport, raw_transport].map { beta::AgentToolParam::Mcp.new(transport: _1) }

    [typed_transport, *typed_tools].each do |model|
      [model.inspect, model.to_s].each do |diagnostic|
        assert_includes(diagnostic, "[REDACTED]")
        refute_includes(diagnostic, "fake-inline-")
      end

      wire = JSON.parse(model.to_json)
      transport = wire.fetch("transport", wire)
      assert_equal("http", transport.fetch("type"))
      assert_equal(server_url, transport.fetch("server_url"))
      assert_equal(token, transport.fetch("authorization"))
      assert_equal(token, transport.fetch("headers").fetch("X-Fixture"))
    end

    raw_tool = {type: :mcp, description: "fixture tool", transport: raw_transport}
    assert_tool_diagnostics(beta::AgentCreateParams, {tools: [raw_tool]}, "fixture tool")
  end

  def test_agent_stdio_mcp_hides_env_values_but_leaves_env_var_names_visible
    beta = OpenAI::Models::Beta
    env = {"FIXTURE_TOKEN" => "fake-inline-env"}
    fields = {command: "fixture-server", cwd: ".", env: env, env_vars: env.keys}
    transport = beta::McpTransportParam::Stdio.new(**fields)
    raw_transport = {type: :stdio, **fields}

    [transport, beta::AgentToolParam::Mcp.new(transport: raw_transport)].each do |model|
      [model.inspect, model.to_s].each do |diagnostic|
        assert_includes(diagnostic, "FIXTURE_TOKEN")
        assert_includes(diagnostic, "[REDACTED]")
        refute_includes(diagnostic, "fake-inline-env")
      end

      wire = JSON.parse(model.to_json)
      wire_transport = wire.fetch("transport", wire)
      assert_equal(env, wire_transport.fetch("env"))
      assert_equal(env.keys, wire_transport.fetch("env_vars"))
    end

    raw_tool = {type: :mcp, transport: raw_transport}
    assert_tool_diagnostics(beta::AgentCreateParams, {tools: [raw_tool]}, "FIXTURE_TOKEN")
  end

  def test_agent_http_mcp_response_hides_credentials_in_diagnostics
    url = "https://example.invalid/?key=fake-inline-url"
    transport = OpenAI::Models::Beta::McpTransport::HTTP.new(server_url: url)
    [transport.inspect, transport.to_s].each do |diagnostic|
      assert_includes(diagnostic, "[REDACTED]")
      refute_includes(diagnostic, "fake-inline-url")
    end

    assert_equal(url, JSON.parse(transport.to_json).fetch("server_url"))
  end

  def test_rebuilt_agent_mcp_response_hides_nested_url_in_diagnostics
    beta = OpenAI::Models::Beta
    url = "https://example.invalid/?key=fake-inline-url"
    original = beta::AgentTool::Mcp.new(transport: beta::McpTransport::HTTP.new(server_url: url))
    rebuilt = beta::AgentTool::Mcp.new(**original.deep_to_h)

    [rebuilt.inspect, rebuilt.to_s].each do |diagnostic|
      assert_includes(diagnostic, "[REDACTED]")
      refute_includes(diagnostic, "fake-inline-url")
    end

    assert_equal(url, JSON.parse(rebuilt.to_json).fetch("transport").fetch("server_url"))
  end

  def test_agent_environment_diagnostics_keep_private_values_out_of_raw_and_typed_requests
    beta = OpenAI::Beta
    agents = beta::Agents
    session = agents::SessionCreateParams
    environment = {
      type: "openai_hosted",
      env: {API_TOKEN: "fake-env-value"},
      setup_commands: [{command: "echo fake-command"}],
      files: [{type: "inline", path: "fixture", data: "ZmFrZS1maWxl"}],
      plugins: [inline_skill],
      skills: [inline_skill]
    }
    agent = {default_environment: environment}
    target = {type: "new_session", environment: environment}
    [
      [beta::AgentCreateParams, agent],
      [beta::AgentUpdateParams, agent],
      [session, {agent: agent}],
      [session, {environment: environment}],
      [agents::EnvironmentCreateParams, {environment: environment}],
      [agents::AutomationCreateParams, {create_automation_params: {type: "once", target: target}}],
      [agents::AutomationUpdateParams, {target: target}],
      [agents::Environments::TemplateCreateParams, environment.except(:type)],
      [agents::Environments::TemplateUpdateParams, environment.except(:type)]
    ].each do |model, data|
      expected = JSON.parse(data.to_json)
      [data, expected].each do |fields|
        params = model.new(fields)
        [params.to_s, params.inspect].each do |diagnostic|
          assert_includes(diagnostic, "[REDACTED]")
          assert_includes(diagnostic, "fixture")
          refute_includes(diagnostic, "fake-env-value")
          refute_includes(diagnostic, "fake-command")
          refute_includes(diagnostic, "ZmFrZS1maWxl")
          refute_includes(diagnostic, "ZmFrZS1pbmxpbmUtc2tpbGw=")
        end

        assert_equal(expected, JSON.parse(model.dump_request(params).first.to_json))
      end
    end
  end

  def test_string_keyed_request_overrides_inherit_nested_diagnostic_rules
    fields = {
      "model" => "visible metadata",
      "request_options" => {
        "extra_body" => {"default_environment" => {"env" => {"TOKEN" => "fake-diagnostic-credential"}}}
      }
    }
    params = OpenAI::Beta::AgentCreateParams.new(fields)
    assert_redacted(params)
    assert_equal(fields, params.deep_to_h)
  end

  def test_extra_body_uses_the_unwrapped_request_fields
    agents = OpenAI::Beta::Agents
    file = {type: "inline", path: "visible metadata", data: "fake-diagnostic-credential"}
    environment = {type: "openai_hosted", env: {TOKEN: "fake-diagnostic-credential"}}
    schedule = {type: "once", name: "visible metadata", target: {type: "new_session", environment: environment}}
    sample = {name: "visible metadata", audio_sample: "fake-diagnostic-credential"}
    [
      [agents::Environments::FileCreateParams, file],
      [agents::AutomationCreateParams, schedule],
      [OpenAI::Audio::VoiceCreateParams, sample]
    ].each do |model, override|
      [override, JSON.parse(override.to_json)].each do |body|
        params = model.new(request_options: {extra_body: body})
        assert_redacted(params)
        assert_equal(body, params.deep_to_h.dig(:request_options, :extra_body))
        assert_equal(JSON.parse(body.to_json), JSON.parse(params.to_json).dig("request_options", "extra_body"))
      end
    end
  end

  def test_typed_file_override_keeps_the_serialized_payload
    model = OpenAI::Beta::Agents::Environments::FileCreateParams
    file = OpenAI::Beta::HostedEnvironmentFileParam::Inline.new(
      type: :inline,
      path: "visible metadata",
      data: "fake-diagnostic-credential"
    )
    params = model.new(request_options: OpenAI::RequestOptions.new(extra_body: file))

    assert_redacted(params)
    assert_equal(file.to_h, model.dump_request(params).last.fetch(:extra_body))
    assert_equal(JSON.parse(file.to_json), JSON.parse(params.to_json).dig("request_options", "extra_body"))
  end

  def test_typed_override_combines_its_own_rules_with_the_endpoint_rules
    # The template hides env and files[].data. The endpoint hides files entirely.
    model = OpenAI::SkillCreateParams
    override = OpenAI::Beta::Agents::Environments::TemplateCreateParams.new(
      name: "visible metadata",
      env: {TOKEN: "fake-diagnostic-credential"},
      files: [{type: :inline, path: "fake-path", data: "ZmFrZS1maWxl"}]
    )
    params = model.new(request_options: {extra_body: override})

    assert_redacted(params)
    refute_includes(params.inspect, "fake-path")
    refute_includes(params.to_s, "fake-path")
    assert_equal(override.to_h, model.dump_request(params).last.fetch(:extra_body))
    assert_equal(JSON.parse(override.to_json), JSON.parse(params.to_json).dig("request_options", "extra_body"))
  end

  def test_agent_environment_models_redact_values_when_inspected_independently
    beta = OpenAI::Beta
    [
      beta::AgentCreateParams::DefaultEnvironment::OpenAIHosted,
      beta::AgentUpdateParams::DefaultEnvironment::OpenAIHosted,
      beta::Agents::SessionCreateParams::Agent::DefaultEnvironment::OpenAIHosted,
      beta::EnvironmentParam::OpenAIHosted,
      beta::Agents::EnvironmentCreateParams::Environment
    ].each do |model|
      assert_redacted(
        model.new(env: {TOKEN: "fake-diagnostic-credential"}, capability_directories: ["visible metadata"])
      )
    end

    command = beta::SetupCommandParam.new(command: "fake-diagnostic-credential", cwd: "visible metadata")
    file = beta::HostedEnvironmentFileParam::Inline.new(data: "fake-diagnostic-credential", path: "visible metadata")
    assert_redacted(command)
    assert_redacted(file)
    assert_redacted(beta::Agents::Environments::FileCreateParams.new(hosted_environment_file_param: file.to_h))
    assert_tool_diagnostics(beta::HostedPluginParam, inline_skill, "fixture")
    assert_tool_diagnostics(beta::HostedSkillParam::Inline, inline_skill, "fixture")
    assert_tool_diagnostics(beta::InlineCapabilitySourceParam, inline_skill.fetch(:source), "application/zip")
    assert_equal("fake-diagnostic-credential", command.command)
    assert_equal("fake-diagnostic-credential", file.data)
  end

  def test_raw_tool_updates_hide_credentials_and_file_data_in_diagnostics
    mcp = {
      type: "mcp",
      server_label: "desk",
      authorization: "fake-inline-token",
      headers: {"X-Fixture" => "fake-inline-header"},
      server_url: "https://example.invalid/mcp?key=fake-inline-url"
    }
    image = {type: "image_generation", input_image_mask: {image_url: "data:image/png;base64,ZmFrZS1pbWFnZS1tYXNr"}}
    shell = {type: "shell", environment: {type: "container_auto", skills: [inline_skill]}}
    entries = [{definition: mcp}, {definition: image}, {definition: shell}]
    input = [
      {type: "configuration_update", tools: {add: entries}},
      {type: "configuration_update", tools: {replace: entries}}
    ]
    assert_tool_diagnostics(
      OpenAI::Responses::ResponseCreateParams,
      {request_options: {extra_body: input.first}},
      "desk"
    )

    [
      OpenAI::Responses::ResponseCreateParams,
      OpenAI::Responses::ResponseCompactParams,
      OpenAI::Responses::InputTokenCountParams,
      OpenAI::Beta::ResponseCreateParams,
      OpenAI::Beta::ResponseCompactParams,
      OpenAI::Beta::Responses::InputTokenCountParams
    ].each do |wrapper|
      assert_tool_diagnostics(wrapper, {input: input}, "desk")
    end

    [OpenAI::Responses::Response, OpenAI::Beta::BetaResponse].each do |response|
      assert_tool_diagnostics(response, {object: "response", output: input}, "desk")
    end

    [OpenAI::Responses::CompactedResponse, OpenAI::Beta::BetaCompactedResponse].each do |response|
      assert_tool_diagnostics(response, {object: "response.compaction", output: input}, "desk")
    end

    assert_tool_diagnostics(
      OpenAI::Live::ResponseItemCreateEvent,
      {type: "response.item.create", item: input.first},
      "desk"
    )
    completed = {type: "response.completed", sequence_number: 1, response: {object: "response", output: input}}
    [OpenAI::Responses::ResponseCompletedEvent, OpenAI::Beta::BetaResponseCompletedEvent].each do |event|
      assert_tool_diagnostics(event, completed, "desk")
    end

    [OpenAI::Responses::ResponseItemList, OpenAI::Beta::Responses::BetaResponseItemList].each do |list|
      assert_tool_diagnostics(list, {object: "list", data: input}, "desk")
    end

    [OpenAI::Responses::ResponseOutputItemAddedEvent, OpenAI::Beta::BetaResponseOutputItemAddedEvent].each do |event|
      assert_tool_diagnostics(event, {type: "response.output_item.added", item: input.first}, "desk")
    end

    [OpenAI::Responses::ResponseOutputItemDoneEvent, OpenAI::Beta::BetaResponseOutputItemDoneEvent].each do |event|
      assert_tool_diagnostics(event, {type: "response.output_item.done", item: input.last}, "desk")
    end

    [
      OpenAI::Responses::ResponsesClientEvent::ResponseCreate,
      OpenAI::Beta::BetaResponsesClientEvent::ResponseCreate
    ].each do |event|
      assert_tool_diagnostics(event, {type: "response.create", input: input}, "desk")
    end

    assert_tool_diagnostics(
      OpenAI::Beta::BetaResponseInjectEvent,
      {type: "response.inject", response_id: "resp_test", input: input},
      "desk"
    )
  end

  def test_inline_skill_data_is_redacted_on_its_own_and_in_shell_definitions
    skill = inline_skill
    environment = {type: "container_auto", skills: [skill]}
    [
      [
        OpenAI::Responses::InlineSkillSource,
        OpenAI::Responses::InlineSkill,
        OpenAI::Responses::ContainerAuto,
        OpenAI::Responses::FunctionShellTool
      ],
      [
        OpenAI::Beta::BetaInlineSkillSource,
        OpenAI::Beta::BetaInlineSkill,
        OpenAI::Beta::BetaContainerAuto,
        OpenAI::Beta::BetaFunctionShellTool
      ]
    ].each do |source, inline, container, shell|
      assert_tool_diagnostics(source, skill.fetch(:source), "application/zip")
      assert_tool_diagnostics(inline, skill, "fixture")
      assert_tool_diagnostics(container, environment, "fixture")
      assert_tool_diagnostics(shell, {type: "shell", environment: environment}, "fixture")
    end
  end

  def test_inline_image_mask_is_redacted_on_its_own_and_inside_a_definition
    mask = {file_id: "file-mask", image_url: "data:image/png;base64,ZmFrZS1pbWFnZS1tYXNr"}
    [
      OpenAI::Responses::Tool::ImageGeneration,
      OpenAI::Beta::BetaTool::ImageGeneration
    ].each do |image|
      assert_tool_diagnostics(image::InputImageMask, mask, "file-mask")
      assert_tool_diagnostics(image, {type: "image_generation", input_image_mask: mask}, "file-mask")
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

  private def inline_skill
    {
      type: "inline",
      name: "fixture",
      description: "Example",
      source: {type: "base64", media_type: "application/zip", data: "ZmFrZS1pbmxpbmUtc2tpbGw="}
    }
  end

  private def assert_concrete_mcp_diagnostics(model)
    token = "fake-inline-token"
    server_url = "https://example.invalid/mcp?key=fake-inline-url"
    tool = model.new(
      server_label: "fixture server",
      authorization: token,
      headers: {"X-Fixture" => token},
      server_url: server_url
    )
    [tool.inspect, tool.to_s].each do |diagnostic|
      assert_includes(diagnostic, "fixture server")
      assert_includes(diagnostic, "[REDACTED]")
      refute_includes(diagnostic, "fake-inline-")
    end

    wire = JSON.parse(tool.to_json)
    assert_equal("mcp", wire.fetch("type"))
    assert_equal(token, wire.fetch("authorization"))
    assert_equal(token, wire.fetch("headers").fetch("X-Fixture"))
    assert_equal(server_url, wire.fetch("server_url"))
    tool
  end

  private def assert_tool_diagnostics(model, data, visible)
    expected = JSON.parse(data.to_json)
    [data, JSON.parse(data.to_json)].each do |fields|
      value = model.new(fields)
      [value.to_s, value.inspect].each do |diagnostic|
        assert_includes(diagnostic, visible)
        assert_includes(diagnostic, "[REDACTED]")
        refute_includes(diagnostic, "fake-inline-")
        refute_includes(diagnostic, "ZmFrZS1pbWFnZS1tYXNr")
        refute_includes(diagnostic, "ZmFrZS1pbmxpbmUtc2tpbGw=")
      end

      assert_equal(expected, JSON.parse(value.to_json))
    end
  end

  private def assert_redacted(response)
    ["#{response}", response.inspect, {response: [response]}.inspect].each do |diagnostic|
      assert_includes(diagnostic, "[REDACTED]")
      assert_includes(diagnostic, "visible metadata")
      refute_includes(diagnostic, "fake-diagnostic-credential")
    end
  end
end
