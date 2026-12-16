# frozen_string_literal: true

require_relative "test_helper"

class OpenAI::Test::EmbeddingParsingTest < Minitest::Test
  def test_public_response_converts_mixed_coordinates_and_preserves_signed_zero
    vector = Array.new(1536) { |i| (i - 768) / 1024.0 }
    response = embeddings([vector, [1.25, 2, "-0.5", -0.0], []])

    assert_equal(vector, response.data.first.embedding)
    mixed = response.data.fetch(1).embedding
    assert_equal([1.25, 2.0, -0.5, -0.0], mixed)
    assert(mixed.all? { _1.is_a?(Float) })
    assert_equal(-Float::INFINITY, 1.0 / mixed.last)
    assert_empty(response.data.last.embedding)
  end

  def test_invalid_coordinate_does_not_disappear_between_exact_matches
    item = embeddings([[0.5, "invalid", 0.25]])[:data].first
    error = assert_raises(OpenAI::Errors::ConversionError) { item.embedding }

    assert_instance_of(ArgumentError, error.cause)
    assert_equal([0.5, "invalid", 0.25], item[:embedding])
  end

  def test_exact_matches_keep_parent_error_and_count_toward_union_selection
    target = OpenAI::Internal::Type::ArrayOf[Float, nil?: true]
    input = [0.125, nil, 2, "1.0", 0.5].freeze
    state = OpenAI::Internal::Type::Converter.new_coerce_state
    parent = state[:error] = ArgumentError.new("parent")

    result = target.coerce(input, state: state)

    refute_same(input, result)
    assert_equal([0.125, nil, 2.0, 1.0, 0.5], result)
    assert_same(parent, state.fetch(:error))
    assert_equal({yes: 5, no: 0, maybe: 1}, state.fetch(:exactness))
  end

  def test_non_nullable_array_preserves_last_failure_and_counts_later_successes
    target = OpenAI::Internal::Type::ArrayOf[Float]
    state = OpenAI::Internal::Type::Converter.new_coerce_state
    target.coerce(["invalid", 0.25, nil, 0.5], state: state)

    assert_instance_of(TypeError, state.fetch(:error))
    assert_equal({yes: 3, no: 2, maybe: 0}, state.fetch(:exactness))
  end

  private def embeddings(vectors)
    data = vectors.each_with_index.map { |vector, index| {object: "embedding", index: index, embedding: vector} }
    model = "text-embedding-3-small"
    body = JSON.generate(
      object: "list",
      data: data,
      model: model,
      usage: {prompt_tokens: vectors.size, total_tokens: vectors.size}
    )
    transport = Object.new
    transport.define_singleton_method(:execute) do |_request|
      OpenAI::HTTPClient::Response.new(status: 200, headers: {"content-type" => "application/json"}, body: body)
    end

    client = OpenAI::Client.new(api_key: "synthetic", base_url: "https://example.invalid/v1", http_client: transport)
    client.embeddings.create(model: model, input: Array.new(vectors.size, "synthetic"))
  end
end
