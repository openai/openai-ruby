# frozen_string_literal: true

require_relative "test_helper"

class OpenAI::Test::AgentSessionNullableResponseTest < Minitest::Test
  extend Minitest::Serial
  include WebMock::API

  def setup
    super
    WebMock.enable!
    WebMock.disable_net_connect!
    @client = OpenAI::Client.new(api_key: "test-key", base_url: "https://example.test/v1", max_retries: 0)
  end

  def teardown
    WebMock.reset!
    WebMock.disable!
    super
  end

  def test_session_expiration
    policy = {expires_after: {anchor: "last_active_at", minutes: 37}}
    clear = {expires_after: nil}
    environment = {environment: {type: "none"}}
    [
      [environment, {}],
      [environment.merge(clear), clear],
      [environment.merge(policy), policy],
      [{metadata: {purpose: "test"}}, policy],
      [policy, policy],
      [clear, clear]
    ].each do |fields, response|
      create = fields.key?(:environment)
      url = "https://example.test/v1/agents/sessions"
      request = stub_request(:post, create ? url : "#{url}/session_synthetic")
        .with { |sent| JSON.parse(sent.body, symbolize_names: true) == fields }
        .to_return_json(body: response)

      sessions = @client.beta.agents.sessions
      session = create ? sessions.create(**fields) : sessions.update("session_synthetic", **fields)

      assert_requested(request, times: 1)
      if response[:expires_after]
        assert_equal(37, session.expires_after&.minutes)
        assert_equal(:last_active_at, session.expires_after.anchor)
      else
        assert_nil(session.expires_after)
      end

      WebMock.reset!
    end
  end

  def test_expired_session_stream_ends_with_a_snapshot
    event = {
      type: "agent.session.expired",
      event_id: "event_synthetic",
      session: {id: "session_synthetic", expires_after: {anchor: "last_active_at", minutes: 37}}
    }
    request = stub_request(:get, "https://example.test/v1/agents/sessions/session_synthetic/events")
      .to_return(headers: {"content-type" => "text/event-stream"}, body: "data: #{JSON.generate(event)}\n\n")

    stream = @client.beta.agents.sessions.events.stream_streaming("session_synthetic")
    events = stream.to_a

    assert_requested(request, times: 1)
    assert_equal(1, events.length)
    expired = events.fetch(0)
    assert_instance_of(OpenAI::Beta::AgentSessionExpiredEvent, expired)
    assert_equal(:"agent.session.expired", expired.type)
    assert_equal("event_synthetic", expired.event_id)
    assert_equal("session_synthetic", expired.session.id)
    assert_equal(37, expired.session.expires_after&.minutes)
  ensure
    stream&.close
  end

  def test_session_spend_control
    [
      {limit: 12345, consumed: 6789},
      {limit: nil, consumed: 1000},
      {limit: nil, consumed: nil}
    ].each do |fields|
      request = stub_request(:get, "https://example.test/v1/agents/sessions/session_synthetic")
        .to_return_json(body: {spend_control: fields})
      control = @client.beta.agents.sessions.retrieve("session_synthetic").spend_control

      fields.each do |field, value|
        actual = field == :limit ? control.limit : control.consumed
        value.nil? ? assert_nil(actual) : assert_equal(value, actual)
      end

      assert_requested(request, times: 1)
      WebMock.reset!
    end
  end

  def test_session_update_spend_control_wire_values
    [{}, {spend_control: {limit: nil}}, {spend_control: {limit: 24680}}].each do |fields|
      actual_body = nil
      request = stub_request(:post, "https://example.test/v1/agents/sessions/session_synthetic")
        .with do |sent|
          actual_body = JSON.parse(sent.body, symbolize_names: true)
          true
        end
        .to_return_json(body: {spend_control: {limit: nil, consumed: nil}})

      @client.beta.agents.sessions.update("session_synthetic", **fields)

      assert_equal(fields, actual_body)
      assert_requested(request, times: 1)
      WebMock.reset!
    end
  end

  def test_session_access_programs
    selected = {access_programs: {cyber: "daybreak_blue"}}
    [
      [{metadata: {purpose: "test"}}, selected],
      [{metadata: {purpose: "test"}, access_programs: {}}, selected],
      [{access_programs: nil}, {}],
      [{access_programs: {cyber: nil}}, {}],
      [{access_programs: {cyber: "standard"}}, {access_programs: {cyber: "standard"}}]
    ].each do |fields, response|
      request = stub_request(:post, "https://example.test/v1/agents/sessions/session_synthetic")
        .with { |sent| JSON.parse(sent.body, symbolize_names: true) == fields }
        .to_return_json(body: response)

      session = @client.beta.agents.sessions.update("session_synthetic", **fields)

      assert_requested(request, times: 1)
      if response.key?(:access_programs)
        raw = session[:access_programs]
        cyber = response.dig(:access_programs, :cyber)
        assert_equal(cyber.to_sym, session.access_programs.cyber)
        assert_instance_of(Hash, raw)
        assert_same(raw, session[:access_programs])
        assert_equal(cyber, raw.fetch(:cyber))
        assert_equal(cyber, session.to_h.dig(:access_programs, :cyber))
      else
        assert_nil(session.access_programs)
        refute(session.to_h.key?(:access_programs))
      end

      WebMock.reset!
    end
  end

  def test_reading_access_programs_preserves_unknown_values_and_missing_fields
    future = {cyber: "future_program", other: true}
    [{access_programs: future}, {access_programs: nil}, {access_programs: {}}, {}].each do |fields|
      request = stub_request(:get, "https://example.test/v1/agents/sessions/session_synthetic")
        .to_return_json(body: fields)

      session = @client.beta.agents.sessions.retrieve("session_synthetic")
      if fields[:access_programs] == future
        assert_equal("future_program", session.access_programs.cyber)
      else
        assert_nil(session.access_programs)
      end

      assert_equal(fields, session.to_h.slice(:access_programs))
      assert_equal(fields, JSON.parse(session.to_json, symbolize_names: true).slice(:access_programs))
      assert_requested(request, times: 1)
      WebMock.reset!
    end
  end

  def test_session_prompt_cache_options
    [{prompt_cache_options: {ttl: "12h"}}, {prompt_cache_options: nil}, {}].each do |payload|
      request = stub_request(:get, "https://example.test/v1/agents/sessions/session_synthetic")
        .to_return_json(body: payload)
      options = @client.beta.agents.sessions.retrieve("session_synthetic").prompt_cache_options
      if payload[:prompt_cache_options]
        assert_equal(:"12h", options&.ttl)
      else
        assert_nil(options)
      end

      assert_requested(request, times: 1)
      WebMock.reset!
    end
  end

  def test_turn_prompt_cache_options
    [{prompt_cache_options: {ttl: "30m"}}, {prompt_cache_options: nil}, {}].each do |payload|
      request = stub_request(:get, "https://example.test/v1/agents/sessions/session_synthetic/turns/turn_synthetic")
        .to_return_json(body: payload)
      options = @client
        .beta
        .agents
        .sessions
        .turns
        .retrieve(
          "turn_synthetic",
          session_id: "session_synthetic"
        )
        .prompt_cache_options
      if payload[:prompt_cache_options]
        assert_equal(:"30m", options&.ttl)
      else
        assert_nil(options)
      end

      assert_requested(request, times: 1)
      WebMock.reset!
    end
  end

  def test_mcp_approval_request_nullable_fields
    [{name: "lookup_inventory", arguments: {"item" => "synthetic-widget"}}, {name: nil, arguments: nil}].each do |
        fields
      |
      payload = {
        required_actions: [
          {
            type: "mcp_approval_request",
            request_id: "approval_synthetic",
            turn_id: "turn_synthetic",
            request: {type: "mcp_tool_call", message: "Approve lookup", server_label: "synthetic"}.merge(fields)
          }
        ]
      }
      request = stub_request(:get, "https://example.test/v1/agents/sessions/session_synthetic")
        .to_return_json(body: payload)
      approval = @client.beta.agents.sessions.retrieve("session_synthetic").required_actions.fetch(0).request
      if fields[:name]
        assert_equal("lookup_inventory", approval.name)
        assert_equal({item: "synthetic-widget"}, approval.arguments)
      else
        assert_nil(approval.name)
        assert_nil(approval.arguments)
      end

      assert_requested(request, times: 1)
      WebMock.reset!
    end
  end
end
