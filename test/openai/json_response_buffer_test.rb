# frozen_string_literal: true

require_relative "test_helper"

class OpenAI::Test::JSONResponseBufferTest < Minitest::Test
  class Body
    attr_reader :closes

    def initialize(&read)
      @read = read
      @closes = 0
    end

    def each(&block) = @read.call(block)
    def close = (@closes += 1)
  end

  def test_custom_transport_can_reuse_its_read_buffer
    scratch = +""
    body = Body.new do |emit|
      ["{\"id\":\"", "resp_test", "\",\"output\":[]}"].each { emit.call(scratch.replace(_1)) }
      scratch.clear
    end

    response = create(body, raw: true)

    assert_equal("resp_test", response.id)
    assert_equal("{\"id\":\"resp_test\",\"output\":[]}", response.last_response.body)
    assert_predicate(response.last_response.body, :frozen?)
    refute_predicate(scratch, :frozen?)
    assert_equal(1, body.closes)
  end

  def test_split_multibyte_text_and_frozen_fragments_keep_raw_bytes_and_encoding
    json = JSON.generate(id: "resp_test", output: [], future: "a🌕z")
    [json, json.b].each do |encoded|
      boundary = encoded.b.index("🌕".b)
      (1..3).each do |offset|
        split = boundary + offset
        left = encoded.byteslice(0, split).freeze
        right = encoded.byteslice(split..).freeze
        body = Body.new do |emit|
          emit.call(left)
          emit.call("".b)
          emit.call(right)
        end

        response = create(body, raw: true)
        assert_equal("a🌕z", response[:future])
        assert_equal(encoded, response.last_response.body)
        assert_equal(encoded.encoding, response.last_response.body.encoding)
        assert_equal(1, body.closes)
      end
    end
  end

  def test_single_chunk_is_owned_by_the_transport
    chunk = +"{\"id\":\"resp_test\",\"output\":[]}"
    result = create([chunk], raw: true)
    chunk.clear
    assert_equal("{\"id\":\"resp_test\",\"output\":[]}", result.last_response.body)
    assert_nil(create(["{\"output\":[]}"]).last_response.body)
  end

  def test_prebuffered_chunks_are_consumed_once_and_closed
    chunks = ["{\"id\":".b, "\"resp_test\",".b, "\"output\":[]}".b]
    closes = 0
    chunks.define_singleton_method(:close) { closes += 1 }
    wire = OpenAI::HTTPClient::Response.new(status: 200, headers: {"content-type" => "application/json"}, body: chunks)
    transport = Object.new
    transport.define_singleton_method(:execute) { |_request| wire }
    result = create_with_transport(transport, raw: true)

    assert_equal("resp_test", result.id)
    assert_equal(chunks.join, result.last_response.body)
    assert_empty(wire.body.to_a)
    assert_equal(1, closes)
    refute(chunks.any?(&:frozen?))
  end

  def test_empty_stream_still_notifies_the_observer
    [[], ["".b], [""]].each do |fragments|
      observed = nil
      result = OpenAI::Internal::Util
        .decode_content({"content-type" => "application/json"}, stream: fragments.each) do |body|
          observed = body
        end

      assert_nil(result)
      assert_equal("", observed)
      assert_equal(fragments.join.encoding, observed.encoding)
    end
  end

  def test_external_reader_consumes_the_actual_body_regardless_of_length_hint
    chunks = ["{\"id\":".b, "\"resp_test\",".b, "\"output\":[]}".b]
    [nil, "1", "9999999", "10000000", "9" * 100, "unknown"].each do |length|
      closes = 0
      source = OpenAI::Internal::Util.fused_enum(chunks.each, external: true) { closes += 1 }
      headers = {"content-type" => "application/json", "content-length" => length}.compact
      wire = OpenAI::HTTPClient::Response.new(status: 200, headers: headers, body: source)
      transport = Object.new
      transport.define_singleton_method(:execute) { |_request| wire }

      result = create_with_transport(transport, raw: true)
      assert_equal("resp_test", result.id)
      assert_equal(chunks.join, result.last_response.body)
      assert_empty(wire.body.to_a)
      assert_equal(1, closes)
    end
  end

  def test_incomplete_reads_close_once_and_do_not_expose_partial_json
    body = Body.new do |emit|
      emit.call("{\"id\":\"private_test_marker")
      raise IOError, "synthetic read failure"
    end

    assert_raises(IOError) { create(body, raw: true) }
    assert_equal(1, body.closes)

    malformed = Body.new { |emit| emit.call("{\"id\":\"private_test_marker") }
    error = assert_raises(JSON::ParserError) { create(malformed, raw: true) }
    refute_includes(error.message, "private_test_marker")
    assert_nil(error.cause)
    assert_equal(1, malformed.closes)
  end

  private def create(body, raw: false)
    transport = Object.new
    transport.define_singleton_method(:execute) do |_request|
      OpenAI::HTTPClient::Response.new(status: 200, headers: {"content-type" => "application/json"}, body: body)
    end

    create_with_transport(transport, raw: raw)
  end

  private def create_with_transport(transport, raw:)
    client = OpenAI::Client.new(
      api_key: "synthetic",
      base_url: "https://example.invalid/v1",
      http_client: transport,
      max_retries: 0
    )
    client.responses.create(model: "gpt-4.1", input: "synthetic", request_options: {include_raw_body: raw})
  end
end
