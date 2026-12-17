# frozen_string_literal: true

# Construct each request outside the timed loop. No keys, network or mock server required.
module BenchmarkFixtures
  module_function

  def client(payload)
    body = JSON.generate(payload).b.freeze
    transport = Object.new
    transport.define_singleton_method(:execute) do |_request|
      OpenAI::HTTPClient::Response.new(status: 200, headers: {"content-type" => "application/json"}, body: body)
    end

    OpenAI::Client.new(api_key: "synthetic", base_url: "https://example.invalid/v1", http_client: transport)
  end

  def responses(size, text: "sample")
    output = Array.new(size) do |i|
      {
        id: "msg_#{i}",
        type: "message",
        status: "completed",
        role: "assistant",
        content: [{type: "output_text", text: text, annotations: []}]
      }
    end

    sdk = client(
      id: "resp_test",
      object: "response",
      model: "gpt-4.1",
      created_at: 1,
      status: "completed",
      output: output
    )
    -> { sdk.responses.create(model: "gpt-4.1", input: "synthetic") }
  end

  def embeddings
    model = "text-embedding-3-small"
    inputs = Array.new(16, "synthetic")
    vector = Array.new(1536) { |i| ((i % 101) - 50) / 100.0 }
    data = inputs.each_index.map { |index| {object: "embedding", index: index, embedding: vector} }
    sdk = client(
      object: "list",
      data: data,
      model: model,
      usage: {prompt_tokens: inputs.size, total_tokens: inputs.size}
    )
    request = -> { sdk.embeddings.create(model: model, input: inputs) }
    3.times do
      result = request.call
      unless result.data.size == inputs.size && result.data.all? { _1.embedding == vector }
        raise "unexpected embedding"
      end
    end

    request
  end
end
