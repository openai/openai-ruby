# frozen_string_literal: true

require_relative "../test_helper"

class OpenAI::Test::AgentsMemoryHistoryTest < Minitest::Test
  def setup
    @transport = Minitest::Mock.new(OpenAI::HTTPClient.new)
    client = OpenAI::Client.new(api_key: "test-key", base_url: "https://example.test/v1", http_client: @transport)
    @agents = client.beta.agents
  end

  def test_stores_continue_past_empty_pages
    rows = [
      {id: "named", created_at: 1, name: "Research", metadata: {team: "science"}},
      {id: "unnamed", created_at: 2, name: nil, metadata: nil}
    ]
    store_pages("memory_stores", rows)
    store_pages("history_stores", rows)
    [@agents.memory_stores, @agents.history_stores].each do |stores|
      fields = stores.list.to_enum.map { |store| [store.name, store.metadata] }
      assert_equal([["Research", {team: "science"}], [nil, nil]], fields)
    end

    @transport.verify
  end

  def test_agent_and_history_session_tools
    [
      {type: "memory", store_id: "mem_test", memory_store_id: "mem_test", instructions: "Remember preferences"},
      {type: "memory", store_id: nil, memory_store_id: nil, instructions: nil},
      {type: "memory", store_id: nil, instructions: nil}
    ].each do |memory|
      history_id = memory[:store_id] && "hist_test"
      agent = {tools: [memory, {type: "history", store_id: history_id}]}
      respond("agent_test", agent)
      store_pages("history_stores/hist_test/sessions", [{agent: agent}])

      saved = @agents.retrieve("agent_test")
      session = @agents.history_stores.sessions.list("hist_test").to_enum.first
      [saved.tools, session.agent.tools].each do |memory_tool, history_tool|
        assert_equal(:memory, memory_tool.type)
        assert_equal(:history, history_tool.type)
        assert_equal(
          [memory[:store_id], memory[:memory_store_id], memory[:instructions], history_id],
          [memory_tool.store_id, memory_tool.memory_store_id, memory_tool.instructions, history_tool.store_id]
        )
      end
    end

    @transport.verify
  end

  def test_notes_continue_after_the_last_id
    path = "memory_stores/mem_test/notes"
    notes = %w[a b].map { |id| {id: id, path: id, revision: 1, created_at: 1, updated_at: 1} }
    respond(path, object: "list", data: notes, first_id: "a", last_id: "b", has_more: true)
    respond("#{path}?after=b", object: "list", data: [], first_id: nil, last_id: nil, has_more: false)

    assert_equal(%w[a b], @agents.memory_stores.notes.list("mem_test").to_enum.map(&:id))
    @transport.verify
  end

  private def store_pages(path, rows)
    respond(path, object: "page", data: [], next: "resume", has_more: true)
    respond("#{path}?page=resume", object: "page", data: rows, next: nil, has_more: false)
  end

  private def respond(path, body)
    response = OpenAI::HTTPClient::Response.new(
      status: 200,
      headers: {"content-type" => "application/json"},
      body: JSON.generate(body)
    )
    @transport.expect(:execute, response) { |request| request.url.to_s == "https://example.test/v1/agents/#{path}" }
  end
end
