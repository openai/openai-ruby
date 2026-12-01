#!/usr/bin/env ruby
# frozen_string_literal: true

require "openai"

provider_options = {
  endpoint: :runtime,
  region: ENV["AWS_REGION"] || ENV["AWS_DEFAULT_REGION"]
}
provider_options[:api_key] = nil if ENV["BEDROCK_AUTH_MODE"] == "sigv4"
client = OpenAI::Client.new(provider: OpenAI::Providers.bedrock(**provider_options))
model = ENV.fetch("BEDROCK_MODEL")

response = client.responses.create(
  model: model,
  input: "Say hello from Amazon Bedrock Runtime!"
)
puts(response.output_text)

if ENV["BEDROCK_STREAM"] == "1"
  stream = client.responses.stream(
    model: model,
    input: "Write a short greeting."
  )
  stream.text.each { |text| print(text) }
  puts
end
