# frozen_string_literal: true

require_relative "test_helper"

class OpenAI::Test::CompactionContractTest < Minitest::Test
  extend Minitest::Serial
  include WebMock::API

  def before_all
    super
    WebMock.enable!
    WebMock.disable_net_connect!
  end

  def after_all
    WebMock.disable!
    super
  end

  def teardown
    WebMock.reset!
    super
  end

  def test_ga_compaction_preserves_typed_items_and_next_request
    client = OpenAI::Client.new(api_key: "fake-test-key", base_url: "https://sdk-test.invalid/v1")
    assert_compaction_contract(client.responses, OpenAI::Responses, "")
  end

  def test_beta_compaction_preserves_typed_items_and_next_request
    client = OpenAI::Client.new(api_key: "fake-test-key", base_url: "https://sdk-test.invalid/v1")
    assert_compaction_contract(client.beta.responses, OpenAI::Beta, "?beta=true")
  end

  def test_ga_tool_updates_survive_compaction_and_replay
    client = OpenAI::Client.new(api_key: "fake-test-key", base_url: "https://sdk-test.invalid/v1")
    assert_tool_update_replay(client.responses, OpenAI::Responses::ToolDefinition::Function, "")
  end

  def test_beta_tool_updates_survive_compaction_and_replay
    client = OpenAI::Client.new(api_key: "fake-test-key", base_url: "https://sdk-test.invalid/v1")
    assert_tool_update_replay(client.beta.responses, OpenAI::Beta::BetaToolDefinition::Function, "?beta=true")
  end

  def test_tool_update_readers_preserve_caller_hashes
    [
      OpenAI::Responses::ResponseConfigurationUpdateItemParam,
      OpenAI::Responses::ResponseConfigurationUpdateItem,
      OpenAI::Beta::BetaResponseConfigurationUpdateItemParam,
      OpenAI::Beta::BetaResponseConfigurationUpdateItem
    ].each do |model|
      addition = {add: [{definition: {type: :function, name: "lookup"}}]}
      item = model.new(id: "cu_test", tools: addition)
      assert_same(addition, item.tools)
      assert_same(addition, item.to_hash.fetch(:tools))

      replacement = {replace: []}
      item.tools = replacement
      assert_same(replacement, item.tools)
      assert_same(replacement, item.to_hash.fetch(:tools))
    end
  end

  def test_tool_update_entries_preserve_caller_hashes
    [
      [OpenAI::Responses::ToolReferenceEntry, OpenAI::Responses::ToolDefinitionEntry],
      [OpenAI::Beta::BetaToolReferenceEntry, OpenAI::Beta::BetaToolDefinitionEntry]
    ].each do |reference_class, definition_class|
      tool = {type: :function, name: "lookup"}
      reference_entry = reference_class.new(reference: tool)
      definition_entry = definition_class.new(definition: tool)

      assert_same(tool, reference_entry.reference)
      assert_same(tool, reference_entry.to_hash.fetch(:reference))
      assert_same(tool, definition_entry.definition)
      assert_same(tool, definition_entry.to_hash.fetch(:definition))
    end
  end

  def test_tool_update_lists_keep_hashes_alongside_models
    [
      [
        OpenAI::Responses::IncrementalToolUpdate,
        OpenAI::Responses::ReplaceToolUpdate,
        OpenAI::Responses::CustomToolReference
      ],
      [
        OpenAI::Beta::BetaIncrementalToolUpdate,
        OpenAI::Beta::BetaReplaceToolUpdate,
        OpenAI::Beta::BetaCustomToolReference
      ]
    ].each do |incremental, replacement, custom|
      reference = {type: :function, name: "lookup"}
      update = incremental.new(remove: [reference, custom.new(name: "translate")])
      types = update.remove.map { |ref| ref.is_a?(Hash) ? ref.fetch(:type) : ref.type }
      assert_equal(%i[function custom], types)
      assert_same(reference, update.remove.first)

      entry = {definition: {type: :function, name: "search"}}
      update.add = [entry]
      assert_same(entry, update.add.first)
      assert_same(entry, replacement.new(replace: [entry]).replace.first)
    end
  end

  def test_file_search_filter_numbers_survive_storage_and_compaction
    client = OpenAI::Client.new(api_key: "fake-test-key", base_url: "https://sdk-test.invalid/v1")
    id = 9_007_199_254_740_993
    equality = {type: "eq", key: "account_id", value: id}
    membership = {type: "in", key: "account_id", value: [id, 3, 2.75, "007"]}
    filters = [equality, membership, {type: "and", filters: [equality, membership]}]
    tools = filters.map { |filter| {type: "file_search", vector_store_ids: ["vs_test"], filters: filter} }
    items = tools.map.with_index do |tool, index|
      {id: "cu_#{index}", type: "configuration_update", tools: {replace: [{definition: tool}]}}
    end

    [[client.responses, ""], [client.beta.responses, "?beta=true"]].each do |resource, suffix|
      base = "https://sdk-test.invalid/v1/responses"
      retrieve = stub_request(:get, "#{base}/resp_test#{suffix}")
        .to_return_json(body: {id: "resp_test", object: "response", output: [], tools: tools})
      list = stub_request(:get, "#{base}/resp_test/input_items#{suffix}")
        .to_return_json(body: {object: "list", data: items, has_more: false})
      compact = stub_request(:post, "#{base}/compact#{suffix}")
        .to_return_json(body: {id: "cmp_test", object: "response.compaction", output: items})
      stub_request(:post, "#{base}#{suffix}").to_return_json(body: {id: "resp_next", output: []})

      retrieved = resource.retrieve("resp_test").tools
      assert_operator(retrieved.first.filters.value, :eql?, id)
      assert_operator(retrieved.fetch(1).filters.value, :eql?, membership.fetch(:value))

      stored = resource.input_items.list("resp_test").data
      compacted = resource.compact(model: "test", input: "hi")
      [stored, compacted.output].each do |history|
        assert_instance_of(Integer, history.first.tools.replace.first.definition.filters.value)
        resource.create(model: "test", input: history)
      end

      resource.create(model: "test", input: compacted.deep_to_h.fetch(:output))

      assert_requested(retrieve)
      assert_requested(list)
      assert_requested(compact)
      assert_requested(:post, "#{base}#{suffix}", times: 3) do |request|
        replayed = JSON.parse(request.body, symbolize_names: true).fetch(:input)
        assert_operator(replayed, :eql?, items)
      end
    end
  end

  def test_custom_tool_grammars_survive_compaction_hash_replay
    client = OpenAI::Client.new(api_key: "fake-test-key", base_url: "https://sdk-test.invalid/v1")
    grammar = {type: "grammar", syntax: "regex", definition: "[A-Z]{3}"}
    custom = {type: "custom", name: "lookup", format: grammar}
    namespace = {type: "namespace", name: "catalog", description: "Catalog", tools: [custom]}
    entries = [{definition: custom}, {definition: namespace}]
    items = [
      {id: "cu_1", type: "configuration_update", tools: {add: entries}},
      {id: "cu_2", type: "configuration_update", tools: {replace: entries}}
    ]

    [[client.responses, ""], [client.beta.responses, "?beta=true"]].each do |resource, suffix|
      base = "https://sdk-test.invalid/v1/responses"
      compact = stub_request(:post, "#{base}/compact#{suffix}")
        .to_return_json(body: {id: "cmp_test", object: "response.compaction", output: items})
      create = stub_request(:post, "#{base}#{suffix}")
        .with { |request| JSON.parse(request.body, symbolize_names: true).fetch(:input) == items }
        .to_return_json(body: {id: "resp_next", output: []})

      compacted = resource.compact(model: "synthetic-model", input: "synthetic input")
      history = compacted.deep_to_h.fetch(:output)
      original = JSON.generate(history)
      resource.create(model: "synthetic-model", input: history)
      resource.create(model: "synthetic-model", input: JSON.parse(original))
      assert_equal(original, JSON.generate(history))
      assert_requested(compact)
      assert_requested(create, times: 2)
    end
  end

  def test_inline_mcp_credentials_are_redacted_only_in_diagnostics
    client = OpenAI::Client.new(api_key: "fake-test-key", base_url: "https://sdk-test.invalid/v1")
    definition = {
      type: "mcp",
      server_label: "desk",
      authorization: "fake-inline-token",
      headers: {"X-Fixture" => "fake-inline-header"},
      server_url: "https://example.invalid/mcp?key=fake-inline-url"
    }
    [
      [client.responses, OpenAI::Responses::ResponseConfigurationUpdateItemParam, ""],
      [client.beta.responses, OpenAI::Beta::BetaResponseConfigurationUpdateItemParam, "?beta=true"]
    ].each do |resource, params, suffix|
      item = {id: "cu_1", type: "configuration_update", tools: {add: [{definition: definition}]}}
      base = "https://sdk-test.invalid/v1/responses"
      stub_request(:post, "#{base}/compact#{suffix}")
        .to_return_json(body: {id: "cmp_test", object: "response.compaction", output: [item]})
      update = resource.compact(model: "synthetic-model", input: [item]).output.first
      raw = params.new("tools" => {"replace" => [{"definition" => definition.transform_keys(&:to_s)}]})

      [update.tools.add.first.definition, update, raw].each do |model|
        [model.inspect, model.to_s].each do |diagnostic|
          assert_includes(diagnostic, "desk")
          assert_includes(diagnostic, "[REDACTED]")
          refute_includes(diagnostic, "fake-inline-")
        end
      end

      replay = stub_request(:post, "#{base}#{suffix}")
        .with { |request| JSON.parse(request.body).fetch("input") == JSON.parse([item].to_json) }
        .to_return_json(body: {id: "resp_next", output: []})
      resource.create(model: "synthetic-model", input: [update])
      assert_requested(replay)
    end
  end

  private

  def assert_tool_update_replay(resource, function_class, suffix)
    function = {type: "function", name: "lookup"}
    replacement = function.merge(strict: nil, parameters: nil)
    schema = {type: "object", properties: {sku: {type: "string"}}, required: ["sku"], additionalProperties: false}
    search = function.merge(name: "search", strict: true, parameters: schema)
    additions = [{definition: function}, {definition: search}]
    items = [
      {id: "cu_1", type: "configuration_update", tools: {add: additions}},
      {id: "cu_2", type: "configuration_update", tools: {replace: [{definition: replacement}]}},
      {id: "cu_3", type: "configuration_update", tools: {replace: []}},
      {id: "cu_4", type: "configuration_update", text: {format: {type: "text"}}}
    ]
    base = "https://sdk-test.invalid/v1/responses"
    list_request = stub_request(:get, "#{base}/resp_test/input_items#{suffix}")
      .to_return_json(body: {object: "list", data: items, has_more: false})
    replays_items = -> (request) { JSON.parse(request.body, symbolize_names: true).fetch(:input) == items }
    compact_request = stub_request(:post, "#{base}/compact#{suffix}")
      .with(&replays_items)
      .to_return_json(body: {id: "cmp_test", object: "response.compaction", output: items})
    next_request = stub_request(:post, "#{base}#{suffix}")
      .with(&replays_items)
      .to_return_json(body: {id: "resp_next", output: []})

    assert_history = lambda do |history|
      assert_nil(history[0].tools.remove)
      assert_nil(history[0].tools.to_hash[:remove])
      refute(history[0].tools.to_hash.key?(:remove))
      added = history[0].tools.add.first.definition
      assert_instance_of(function_class, added)
      refute(added.to_hash.key?(:strict))
      refute(added.to_hash.key?(:parameters))
      populated = history[0].tools.add.last.definition
      assert_equal(true, populated.strict)
      assert_equal(schema, populated.parameters)
      replaced = history[1].tools.replace.first.definition
      assert_instance_of(function_class, replaced)
      assert_nil(replaced.to_hash.fetch(:strict))
      assert_nil(replaced.to_hash.fetch(:parameters))
      assert_equal([], history[2].tools.replace)
      assert_nil(history[3].tools)
      assert_nil(history[3].to_hash[:tools])
      refute(history[3].to_hash.key?(:tools))
    end

    stored = resource.input_items.list("resp_test").data
    assert_history.call(stored)
    compacted = resource.compact(model: "synthetic-model", input: stored)
    assert_history.call(compacted.output)
    resource.create(model: "synthetic-model", input: compacted.output)
    assert_requested(list_request)
    assert_requested(compact_request)
    assert_requested(next_request)
  end

  def assert_compaction_contract(resource, models, suffix)
    messages = %w[user system developer assistant].map do |role|
      content = role == "assistant" ? {type: "output_text", text: "synthetic reply", annotations: []} : {
        type: "input_text",
        text: "synthetic #{role}"
      }
      {id: "msg_#{role}", type: "message", role: role, status: "completed", content: [content]}
    end

    messages.first[:content].concat(
      [
        {type: "input_image", image_url: "https://example.invalid/image.png", detail: "auto"},
        {type: "input_audio", input_audio: {data: "ZmFrZQ==", format: "wav"}},
        {type: "input_audio", file_id: "file-audio"}
      ]
    )
    items = messages +
      [
        {
          type: "function_call",
          id: "fc_test",
          call_id: "call_test",
          name: "synthetic_tool",
          arguments: "{}",
          status: "completed"
        },
        {type: "compaction", id: "cmp_test", encrypted_content: "fake-encrypted-content"},
        {type: "future_item", synthetic_value: "preserved"},
        {}
      ]
    compact_stub = stub_request(:post, "https://sdk-test.invalid/v1/responses/compact#{suffix}")
      .to_return(
        headers: {"Content-Type" => "application/json"},
        body: JSON.generate(
          {
            id: "cmp_response",
            object: "response.compaction",
            created_at: 1,
            output: items,
            usage: {input_tokens: 1, output_tokens: 1, total_tokens: 2}
          }
        )
      )
    compacted = resource.compact(model: "synthetic-model", input: "synthetic input")
    prefix = models == OpenAI::Beta ? "Beta" : ""
    compacted.output.first(3).each do |item|
      assert_instance_of(models.const_get("#{prefix}ResponseInputMessageItem"), item)
      assert_instance_of(models.const_get("#{prefix}ResponseInputText"), item.content.first)
    end

    assert_instance_of(models.const_get("#{prefix}ResponseInputImage"), compacted.output.first.content[1])
    # Legacy nested audio and file-backed audio share a type tag.
    assert_instance_of(Hash, compacted.output.first.content[2])
    assert_instance_of(models.const_get("#{prefix}ResponseReturnedInputAudio"), compacted.output.first.content[3])
    assert_equal("file-audio", compacted.output.first.content[3].file_id)
    assert_instance_of(models.const_get("#{prefix}ResponseOutputMessage"), compacted.output[3])
    assert_instance_of(models.const_get("#{prefix}ResponseOutputText"), compacted.output[3].content.first)
    assert_instance_of(models.const_get("#{prefix}ResponseFunctionToolCallItem"), compacted.output[4])
    assert_instance_of(models.const_get("#{prefix}ResponseCompactionItem"), compacted.output[5])
    assert_instance_of(Hash, compacted.output[-2])
    serialized = JSON.parse(JSON.generate(compacted.deep_to_h.fetch(:output)), symbolize_names: true)
    assert_equal(items, serialized)
    next_stub = stub_request(:post, "https://sdk-test.invalid/v1/responses#{suffix}")
      .with { |request| JSON.parse(request.body, symbolize_names: true).fetch(:input) == items }
      .to_return(headers: {"Content-Type" => "application/json"}, body: "{\"id\":\"resp_next\",\"output\":[]}")
    assert_equal("resp_next", resource.create(model: "synthetic-model", input: compacted.deep_to_h.fetch(:output)).id)
    assert_requested(compact_stub)
    assert_requested(next_stub)
  end
end
