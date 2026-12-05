# frozen_string_literal: true

require_relative "test_helper"

class OpenAI::Test::SubagentUsageTest < Minitest::Test
  extend Minitest::Serial
  include WebMock::API

  def before_all
    super
    WebMock.enable!
  end

  def after_all
    WebMock.disable!
    super
  end

  def test_usage_on_list_and_retrieve
    client = OpenAI::Client.new(base_url: "http://localhost", api_key: "synthetic-key", max_retries: 0)
    subagents = client.beta.agents.sessions.subagents
    subagent = {
      id: "sub_test",
      object: "agent.session.subagent",
      session_id: "session_test",
      name: nil,
      instructions: nil,
      parent_agent_id: "parent_test",
      status: "active",
      opened_at: 42,
      closed_at: nil
    }
    usage = {
      input_tokens: 97,
      input_tokens_details: {cached_tokens: 13},
      output_tokens: 31,
      output_tokens_details: {reasoning_tokens: 7},
      total_tokens: 128
    }
    data = [subagent.merge(usage: usage), subagent.merge(usage: nil), subagent]
    path = "http://localhost/agents/sessions/session_test/subagents"
    stub_request(:get, "#{path}/sub_test")
      .with(headers: {"OpenAI-Beta" => "agents=v1"})
      .to_return(*data.map { response(_1) })
    stub_request(:get, path)
      .with(headers: {"OpenAI-Beta" => "agents=v1"})
      .to_return(response(object: "list", data: data, first_id: "sub_test", last_id: "sub_test", has_more: false))

    retrieved = data.map { subagents.retrieve("sub_test", session_id: "session_test") }
    [retrieved, subagents.list("session_test").data].each do |rows|
      assert_equal(97, rows.fetch(0).usage.input_tokens)
      assert_equal(13, rows.fetch(0).usage.input_tokens_details.cached_tokens)
      assert_equal(31, rows.fetch(0).usage.output_tokens)
      assert_equal(7, rows.fetch(0).usage.output_tokens_details.reasoning_tokens)
      assert_equal(128, rows.fetch(0).usage.total_tokens)
      assert_nil(rows.fetch(1).usage)
      assert(rows.fetch(1).to_hash.key?(:usage))
      refute(rows.fetch(2).to_hash.key?(:usage))
    end

  ensure
    WebMock.reset!
  end

  private

  def response(body)
    {status: 200, headers: {"Content-Type" => "application/json"}, body: JSON.generate(body)}
  end
end
