# frozen_string_literal: true

require_relative "../test_helper"

class OpenAI::Test::ChatStreamInitialToolParsingTest < Minitest::Test
  extend Minitest::Serial
  include WebMock::API

  class TypedArguments < OpenAI::BaseModel
    required :x, Integer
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

  def test_complete_initial_strict_arguments_match_role_prefixed_deltas
    [hash_tool, typed_tool].each do |tool|
      initial = stream_result([tool_choice(arguments: "{\"x\":1}"), finish_choice], tool)
      prefixed = stream_result([role_choice, tool_choice(arguments: "{\"x\":1}"), finish_choice], tool)

      assert_equal({x: 1}, initial.fetch(:delta).parsed)
      assert_equal(prefixed.fetch(:delta).parsed, initial.fetch(:delta).parsed)
      assert_equal({x: 1}, initial.fetch(:delta).parsed)

      if tool == typed_tool
        assert_instance_of(TypedArguments, initial.fetch(:done).parsed)
        assert_instance_of(TypedArguments, initial.fetch(:final).function.parsed)
      else
        assert_equal({x: 1}, initial.fetch(:done).parsed)
        assert_equal({x: 1}, initial.fetch(:final).function.parsed)
      end
    end
  end

  def test_initial_non_strict_and_incomplete_arguments_keep_existing_unparsed_deltas
    non_strict = stream_result([tool_choice(arguments: "{\"x\":1}"), finish_choice], non_strict_tool)
    incomplete = stream_result([tool_choice(arguments: "{\"x\":"), finish_choice], hash_tool)

    assert_nil(non_strict.fetch(:delta).parsed)
    assert_nil(non_strict.fetch(:done).parsed)
    assert_nil(incomplete.fetch(:delta).parsed)
    assert_nil(incomplete.fetch(:done).parsed)
  end

  def test_strict_tool_parsing_uses_arguments_across_extra_fields
    extra = choice(delta: {tool_calls: [{index: 0, function: {arguments: " ", parsed: {x: 2}}}]})
    result = stream_result([tool_choice(arguments: "{\"x\":1}"), extra, finish_choice], hash_tool)
    assert_equal({x: 1}, result.fetch(:last_delta).parsed)
    assert_equal({x: 1}, result.fetch(:done).parsed)
    assert_equal({x: 1}, result.fetch(:final).function.parsed)

    result = stream_result([tool_choice(arguments: "null"), extra], hash_tool)
    assert_nil(result.fetch(:last_delta).parsed)
    assert_nil(result.fetch(:final).function.parsed)

    initial = tool_choice(arguments: "{\"x\":")
    initial.dig(:delta, :tool_calls, 0, :function)[:parsed] = {x: 2}
    result = stream_result([initial, finish_choice], hash_tool)
    assert_nil(result.fetch(:delta).parsed)
  end

  def test_fragmented_json_is_parsed_only_when_complete
    value = ("abc}\"\\[{" * 300) + "end"
    json = JSON.generate({x: value})
    fragments = json.chars.each_slice(7).map(&:join)
    choices = [tool_choice(arguments: fragments.shift)]
    fragments.each do |fragment|
      choices << choice(delta: {tool_calls: [{index: 0, function: {arguments: fragment}}]})
    end

    choices << finish_choice
    parse = JSON.method(:parse)
    sizes = []
    observe = lambda do |source, *args, **kwargs|
      sizes << source.bytesize if source.start_with?("{\"x\":")
      parse.call(source, *args, **kwargs)
    end

    result = JSON.stub(:parse, observe) { stream_result(choices, hash_tool) }
    assert_equal({x: value}, result.fetch(:last_delta).parsed)
    assert_nil(result.fetch(:delta).parsed)
    assert_equal({x: value}, result.fetch(:done).parsed)
    assert_equal({x: value}, result.fetch(:final).function.parsed)
    assert_operator(sizes.sum, :<=, json.bytesize * 4)

    WebMock.reset!
    stub_request(:post, "http://localhost/chat/completions")
      .to_return(status: 200, headers: {"Content-Type" => "text/event-stream"}, body: sse(choices))
    stream = @client.chat.completions.stream(
      messages: [{content: "Synthetic", role: :user}],
      model: "gpt-4o-mini",
      tools: [hash_tool]
    )
    final = stream.get_final_completion.choices.first.message.tool_calls.first.function
    assert_equal(json, final.arguments)
    assert_equal({x: value}, final.parsed)
  end

  def test_delta_and_final_consumers_do_not_copy_each_prefix
    choices = [role_choice] + Array.new(300) { choice(delta: {content: "x" * 128}) }
    choices << choice(delta: {}, finish_reason: "stop")
    [:text, :get_output_text].each do |method|
      stream = text_stream(choices)
      bytes = 0
      trace = TracePoint.new(:c_return) do |event|
        next unless event.defined_class == String && event.method_id == :+
        next unless event.path.end_with?("/chat_completion_stream.rb")

        bytes += event.return_value.bytesize
      end

      text = trace.enable(target_thread: Thread.current) do
        method == :text ? stream.text.to_a.join : stream.get_output_text
      end

      assert_equal("x" * 38_400, text)
      assert_operator(bytes, :<, text.bytesize * 4)
    end
  end

  def test_observing_the_current_snapshot_protects_previously_returned_strings
    choices = %w[a b c d].map { choice(delta: {content: _1}) }
    stream = text_stream(choices)
    prefixes = stream.text.map { stream.current_completion_snapshot.choices.first.message.content }
    assert_equal(%w[a ab abc abcd], prefixes)
    stream = text_stream(choices)
    stream.text
    deltas = stream.to_a.select { _1.type == :"content.delta" }
    assert_equal(%w[a ab abc abcd], deltas.map(&:snapshot))
    assert_equal(%w[a b c d], deltas.map(&:delta))
  end

  private def text_stream(choices)
    WebMock.reset!
    stub_request(:post, "http://localhost/chat/completions")
      .to_return(status: 200, headers: {"Content-Type" => "text/event-stream"}, body: sse(choices))
    @client.chat.completions.stream(messages: [{content: "Synthetic", role: :user}], model: "gpt-4o-mini")
  end

  private

  def stream_result(choices, tool)
    WebMock.reset!
    stub_request(:post, "http://localhost/chat/completions")
      .to_return(
        status: 200,
        headers: {"Content-Type" => "text/event-stream"},
        body: sse(choices)
      )

    stream = @client.chat.completions.stream(
      messages: [{content: "Synthetic", role: :user}],
      model: "gpt-4o-mini",
      tools: [tool]
    )
    events = stream.to_a

    {
      last_delta: events.reverse.find { |event| event.type == :"tool_calls.function.arguments.delta" },
      delta: events.find { |event| event.type == :"tool_calls.function.arguments.delta" },
      done: events.find { |event| event.type == :"tool_calls.function.arguments.done" },
      final: stream.get_final_completion.choices.first.message.tool_calls.first
    }
  end

  def sse(choices)
    chunks = choices.map do |choice|
      payload = {
        id: "chatcmpl-initial-tool",
        object: "chat.completion.chunk",
        created: 1,
        model: "gpt-4o-mini",
        choices: [choice]
      }
      "data: #{JSON.generate(payload)}\n\n"
    end

    chunks.join + "data: [DONE]\n\n"
  end

  def role_choice
    choice(delta: {role: "assistant"})
  end

  def tool_choice(arguments:)
    choice(
      delta: {
        role: "assistant",
        tool_calls: [
          {
            index: 0,
            id: "call_0",
            type: "function",
            function: {name: "lookup", arguments: arguments}
          }
        ]
      }
    )
  end

  def finish_choice
    choice(delta: {}, finish_reason: "tool_calls")
  end

  def choice(delta:, finish_reason: nil)
    {index: 0, delta: delta, finish_reason: finish_reason}
  end

  def hash_tool
    function_tool(parameters: {type: "object", properties: {x: {type: "integer"}}})
  end

  def typed_tool
    function_tool(parameters: TypedArguments)
  end

  def non_strict_tool
    function_tool(strict: false, parameters: {type: "object", properties: {x: {type: "integer"}}})
  end

  def function_tool(strict: true, parameters:)
    {
      type: :function,
      function: {name: "lookup", strict: strict, parameters: parameters}
    }
  end
end
