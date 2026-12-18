# frozen_string_literal: true

require_relative "../test_helper"

class OpenAI::Test::ResponsesToolModelTest < Minitest::Test
  extend Minitest::Serial
  include WebMock::API

  class LegacyToolModel < OpenAI::Internal::Type::BaseModel
    def self.to_json_schema = {type: "object"}
  end

  class ToolModel < OpenAI::BaseModel
    required :city, String
  end

  class CustomParameters
    extend OpenAI::Helpers::StructuredOutput::JsonSchemaConverter

    def self.to_json_schema_inner(state:) = ToolModel.to_json_schema_inner(state: state)
  end

  class Lookup < OpenAI::BaseModel
    required :item_id, Integer
  end

  class CustomerLookup < OpenAI::BaseModel
    required :item_id, String
  end

  class ResponsesProbe < OpenAI::Resources::Responses
    def convert_tools(tools)
      get_structured_output_models(tools: tools)
    end
  end

  def before_all
    super
    WebMock.enable!
  end

  def after_all
    WebMock.disable!
    super
  end

  def setup
    super
    @client = OpenAI::Client.new(base_url: "http://localhost", api_key: "test-key")
  end

  def teardown
    WebMock.reset!
    super
  end

  def test_legacy_model_tool_is_converted_in_place
    [nil, "explicit_name"].each do |name|
      function = {parameters: LegacyToolModel}
      function[:name] = name if name
      tool = {type: :function, function: function}
      tools = [tool]

      model, tool_models = ResponsesProbe.allocate.convert_tools(tools)

      assert_nil(model)
      assert_equal({(name || "LegacyToolModel") => LegacyToolModel}, tool_models)
      assert_equal({type: "object"}, function[:parameters])
      assert_same(tool, tools.first)
    end
  end

  def test_non_model_parameters_are_left_untouched
    [nil, {}, String, OpenAI::Internal::Type::BaseModel].each do |parameters|
      function = {parameters: parameters}
      tool = {type: :function, function: function}
      tools = [tool]

      model, tool_models = ResponsesProbe.allocate.convert_tools(tools)

      assert_nil(model)
      assert_empty(tool_models)
      assert(parameters.equal?(function[:parameters]))
      assert_same(tool, tools.first)
    end
  end

  def test_create_serializes_flat_function_tools_and_hydrates_arguments
    function_call = {
      type: "function_call",
      call_id: "call_tool",
      name: "lookup",
      arguments: JSON.generate(city: "Paris")
    }
    stub_request(:post, "http://localhost/responses").to_return_json(
      status: 200,
      body: {id: "resp_tool", output: [function_call]}
    )

    tools = [
      {type: :function, name: "lookup", strict: false, description: "Look up a city", parameters: ToolModel},
      OpenAI::Responses::FunctionTool.new(
        name: "lookup",
        strict: false,
        description: "Look up a city",
        parameters: ToolModel
      )
    ]

    tools.each do |tool|
      response = @client.responses.create(model: "test", input: "hi", tools: [tool])

      assert_instance_of(ToolModel, response.output.first.parsed)
      assert_equal("Paris", response.output.first.parsed.city)
    end

    assert_requested(:post, "http://localhost/responses", times: tools.length) do |request|
      assert_equal(
        {
          "type" => "function",
          "name" => "lookup",
          "strict" => false,
          "description" => "Look up a city",
          "parameters" => JSON.parse(JSON.generate(ToolModel.to_json_schema))
        },
        JSON.parse(request.body).fetch("tools").fetch(0)
      )
    end
  end

  def test_inline_function_models_send_schemas_and_parse_arguments
    function = {type: "function", name: "Lookup", strict: false, description: "Look up a city", parameters: ToolModel}.freeze
    schema = function.merge(parameters: ToolModel.to_json_schema)
    call = {type: "function_call", call_id: "call_1", name: "Lookup", arguments: JSON.generate(city: "Paris")}
    add = {type: "configuration_update", tools: {add: [{definition: function}]}}
    replacement = function.transform_keys(&:to_s).freeze
    replace = {"type" => "configuration_update", "tools" => {"replace" => [{"definition" => replacement}]}}

    [[add, :add], [replace, :replace]].each do |update, action|
      expected = {type: "configuration_update", tools: {action => [{definition: schema}]}}
      results = create_and_stream_with_update(
        update,
        [call],
        expected_update: expected,
        initial_tool: action == :replace
      )
      results.each do |result|
        parsed = result.output.first.parsed
        assert_instance_of(ToolModel, parsed)
        assert_equal("Paris", parsed.city)
      end
    end

    assert_same(ToolModel, function.fetch(:parameters))
    assert_same(ToolModel, replacement.fetch("parameters"))
  end

  def test_inline_functions_accept_custom_schema_converters
    function = {type: "function", name: "Lookup", parameters: CustomParameters}
    schema = function.merge(parameters: ToolModel.to_json_schema)
    %i[add replace].each do |action|
      update = {type: "configuration_update", tools: {action => [{definition: function}]}}
      expected = {type: "configuration_update", tools: {action => [{definition: schema}]}}
      create_and_stream_with_update(update, [], expected_update: expected, initial_tool: false)
    end

    assert_same(CustomParameters, function.fetch(:parameters))
  end

  def test_raw_stream_token_count_and_beta_create_send_inline_function_schemas
    function = {type: "function", name: "Lookup", parameters: ToolModel}.freeze
    update = {type: "configuration_update", tools: {add: [{definition: function}]}}
    params = {model: "test", input: [update]}
    url = "http://localhost/responses"
    stub_request(:post, url).to_return(
      headers: {"Content-Type" => "text/event-stream"},
      body: "data: [DONE]\n\n"
    )
    stub_request(:post, "#{url}/input_tokens").to_return_json(body: {object: "response.input_tokens", input_tokens: 1})
    stub_request(:post, "#{url}?beta=true").to_return_json(body: {id: "resp_1", output: []})

    @client.responses.stream_raw(params).to_a
    @client.responses.input_tokens.count(params)
    @client.beta.responses.create(params)

    [url, "#{url}/input_tokens", "#{url}?beta=true"].each do |endpoint|
      assert_requested(:post, endpoint) do |request|
        actual = JSON.parse(request.body).dig("input", 0, "tools", "add", 0, "definition", "parameters")
        assert_equal(JSON.parse(ToolModel.to_json_schema.to_json), actual)
      end
    end

    assert_same(ToolModel, function.fetch(:parameters))
  end

  def test_create_and_stream_do_not_coerce_arguments_with_a_superseded_model
    schema = {type: "object", properties: {item_id: {type: "string"}}}
    definition = {type: "function", name: "Lookup", parameters: schema}
    add = {type: "configuration_update", tools: {add: [{definition: definition}]}}
    replace = {type: "configuration_update", tools: {replace: [{definition: definition}]}}
    assert_untyped_lookup(add)
    assert_untyped_lookup(JSON.parse(replace.to_json))

    typed = {type: "configuration_update", tools: {add: [{definition: definition.merge(parameters: Lookup)}]}}
    assert_untyped_lookup(
      typed,
      expected_update: replace,
      initial_tool: false,
      request_options: {extra_body: {input: [replace]}}
    )
    assert_untyped_lookup(
      typed,
      expected_update: replace,
      request_options: {extra_body: {"input" => [replace]}}
    )
  end

  def test_stored_conversation_does_not_reuse_a_superseded_model_on_a_later_turn
    definition = {type: "function", name: "Lookup", parameters: CustomerLookup.to_json_schema}
    replace = {type: "configuration_update", tools: {replace: [{definition: definition}]}}
    conversation = "conv_lookup"
    create_and_stream_with_update(replace, [], conversation: conversation, response_tools: [definition])

    message = {role: "user", content: "Look up 007"}
    assert_untyped_lookup(message, conversation: conversation, response_tools: [definition])
    assert_untyped_lookup(message, conversation: conversation, response_tools: [])
    assert_untyped_lookup(message, previous_response_id: "resp_1", response_tools: [definition])
    [{conversation: conversation}, {"previous_response_id" => "resp_1"}].each do |history|
      assert_untyped_lookup(message, request_options: {extra_body: history}, response_tools: [definition])
    end

    unchanged = definition.merge(parameters: Lookup.to_json_schema)
    call = {type: "function_call", call_id: "call_1", name: "Lookup", arguments: JSON.generate(item_id: 42)}
    create_and_stream_with_update(message, [call], conversation: conversation, response_tools: [unchanged])
      .each do |result|
        parsed = result.output.first.parsed
        assert_instance_of(Lookup, parsed)
        assert_equal(42, parsed.item_id)
      end
  end

  def test_namespaced_calls_do_not_use_the_top_level_function_model
    function = {"type" => "function", "name" => "Lookup", "parameters" => CustomerLookup}.freeze
    namespace = {type: "namespace", name: "crm", description: "Customers", tools: [function]}
    update = {type: "configuration_update", tools: {add: [{definition: namespace}]}}
    wire = namespace.merge(tools: [function.merge("parameters" => CustomerLookup.to_json_schema)])
    expected = {type: "configuration_update", tools: {add: [{definition: wire}]}}
    calls = [
      {
        type: "function_call",
        name: "Lookup",
        namespace: "crm",
        call_id: "call_1",
        arguments: JSON.generate(item_id: "007")
      },
      {type: "function_call", name: "Lookup", call_id: "call_2", arguments: JSON.generate(item_id: 42)}
    ]
    stub_request(:get, "http://localhost/responses/resp_1").to_return_json(body: {id: "resp_1", output: calls})
    results = create_and_stream_with_update(update, calls, expected_update: expected)
    results << @client.responses.retrieve("resp_1", tools: [Lookup])
    assert_same(CustomerLookup, function.fetch("parameters"))

    results.each do |response|
      scoped, direct = response.output
      assert_equal("007", JSON.parse(scoped.arguments).fetch("item_id"))
      assert_nil(scoped.parsed)
      assert_instance_of(Lookup, direct.parsed)
      assert_equal(42, direct.parsed.item_id)
    end
  end

  def test_references_only_restore_unchanged_function_models
    ref = {type: :function, name: "Lookup"}
    restore = {reference: ref}
    raw = {definition: ref.merge(parameters: {type: "object"})}
    call = {type: "function_call", call_id: "call_1", name: "Lookup", arguments: JSON.generate(item_id: 42)}
    stub_request(:post, "http://localhost/responses").to_return_json(body: {id: "resp_1", output: [call]})

    [
      [[{remove: [ref]}], nil],
      [[{replace: []}], nil],
      [[{remove: [ref]}, {add: [restore]}], Lookup],
      [[{replace: [restore]}], Lookup],
      [[{add: [raw]}, {replace: [restore]}], nil],
      [[{remove: [ref.merge(namespace: "other")]}], Lookup]
    ].each do |changes, expected|
      input = changes.map { |tools| OpenAI::Responses::ResponseConfigurationUpdateItemParam.new(tools: tools) }
      result = @client.responses.create(model: "test", tools: [Lookup], input: input)
      parsed = result.output.first.parsed
      expected ? assert_instance_of(expected, parsed) : assert_nil(parsed)
    end
  end

  def test_compact_serializes_model_parameters_without_modifying_the_tool
    [
      [@client.responses, OpenAI::Responses::FunctionTool, "http://localhost/responses/compact"],
      [@client.beta.responses, OpenAI::Beta::BetaFunctionTool, "http://localhost/responses/compact?beta=true"]
    ].each do |resource, tool_type, url|
      stub_request(:post, url).to_return_json(status: 200, body: {id: "cmp_tool", output: []})
      tools = [
        {type: :function, name: "lookup", strict: false, parameters: ToolModel},
        tool_type.new(name: "lookup", strict: false, parameters: ToolModel)
      ]
      tools.each do |tool|
        resource.compact(model: "test", input: "hi", tools: [tool])
        assert_same(ToolModel, tool[:parameters])
      end

      assert_requested(:post, url, times: tools.length) do |request|
        assert_equal(
          {
            "type" => "function",
            "name" => "lookup",
            "strict" => false,
            "parameters" => JSON.parse(JSON.generate(ToolModel.to_json_schema))
          },
          JSON.parse(request.body).fetch("tools").fetch(0)
        )
      end
    end
  end

  def test_stream_serializes_flat_function_tools_and_hydrates_arguments
    function_call = {
      type: "function_call",
      call_id: "call_tool",
      name: "lookup",
      arguments: JSON.generate(city: "Paris")
    }
    response = {id: "resp_tool_stream", status: "in_progress", output: []}
    events = [
      {type: "response.created", sequence_number: 0, response: response},
      {
        type: "response.completed",
        sequence_number: 1,
        response: response.merge(status: "completed", output: [function_call])
      }
    ]
    stub_request(:post, "http://localhost/responses").to_return(
      status: 200,
      headers: {"Content-Type" => "text/event-stream"},
      body: events.map { |event| "data: #{JSON.generate(event)}\n\n" }.join
    )

    stream = @client.responses.stream(
      model: "test",
      input: "hi",
      tools: [{type: :function, name: "lookup", strict: true, description: "Look up a city", parameters: ToolModel}]
    )
    function_call = stream.get_final_response.output.first

    assert_instance_of(ToolModel, function_call.parsed)
    assert_equal("Paris", function_call.parsed.city)
    assert_requested(:post, "http://localhost/responses") do |request|
      body = JSON.parse(request.body)

      assert_equal(true, body.fetch("stream"))
      assert_equal(
        {
          "type" => "function",
          "name" => "lookup",
          "strict" => true,
          "description" => "Look up a city",
          "parameters" => JSON.parse(JSON.generate(ToolModel.to_json_schema))
        },
        body.fetch("tools").fetch(0)
      )
    end
  end

  private def assert_untyped_lookup(item, **options)
    call = {type: "function_call", call_id: "call_1", name: "Lookup", arguments: JSON.generate(item_id: "007")}
    create_and_stream_with_update(item, [call], **options).each do |result|
      function = result.output.first
      assert_equal("007", JSON.parse(function.arguments).fetch("item_id"))
      assert_nil(function.parsed)
    end
  end

  private def create_and_stream_with_update(
    update,
    calls,
    expected_update: update,
    initial_tool: true,
    response_tools: nil,
    **options
  )
    response = {id: "resp_1", status: "completed", output: calls}
    response[:tools] = response_tools if response_tools
    expected_input = JSON.parse([expected_update].to_json)
    stub_request(:post, "http://localhost/responses").to_return do |request|
      body = JSON.parse(request.body)
      if initial_tool
        assert_equal(JSON.parse(Lookup.to_json_schema.to_json), body.dig("tools", 0, "parameters"))
      else
        refute(body.key?("tools"))
      end

      assert_equal(expected_input, body.fetch("input"))
      history = options.dig(:request_options, :extra_body) || options
      history.transform_keys(&:to_s).slice("conversation", "previous_response_id").each do |key, id|
        assert_equal(id, body.fetch(key))
      end

      if body["stream"]
        events = [
          {type: "response.created", sequence_number: 0, response: response.merge(status: "in_progress", output: [])},
          {type: "response.completed", sequence_number: 1, response: response}
        ]
        {
          headers: {"Content-Type" => "text/event-stream"},
          body: events.map { |event| "data: #{event.to_json}\n\n" }.join
        }
      else
        {headers: {"Content-Type" => "application/json"}, body: response.to_json}
      end
    end

    params = {model: "test", input: [update], **options}
    params[:tools] = [Lookup] if initial_tool
    [@client.responses.create(params), @client.responses.stream(params).get_final_response]
  end
end
