#!/usr/bin/env ruby
# frozen_string_literal: true

require "openai"

# Use the SDK's real retry loop with a scripted transport. No API key or network
# access is needed. Omit http_client and api_key for a normal configured client.
class SyntheticTransport
  def initialize
    @statuses = [429, 503, 200]
  end

  def execute(_request)
    status = @statuses.shift || raise("Unexpected extra attempt")
    OpenAI::HTTPClient::Response.new(
      status: status,
      headers: {
        "content-type" => "application/json",
        "retry-after-ms" => "10",
        "x-request-id" => "req_#{status}"
      },
      body: status == 200 ? "{\"id\":\"demo\",\"object\":\"model\",\"created\":0,\"owned_by\":\"demo\"}" : "{\"error\":{\"message\":\"Try again\"}}"
    )
  end
end

waits = []
summaries = []
client = OpenAI::Client.new(
  api_key: "synthetic",
  http_client: SyntheticTransport.new,
  on_retry: -> (event) {
    # Save only the fields you need. The event can contain headers and error details.
    waits << {call_id: event.call_id, status: event.status}.freeze
    puts("#{event.call_id} HTTP #{event.status}, waiting #{event.delay}s before attempt #{event.attempt}")
  },
  on_call_finished: -> (event) {
    summaries << event
    puts("#{event.call_id} #{event.outcome} after #{event.attempts_sent} sends, waited #{event.total_wait.round(3)}s")
  }
)

model = client.models.retrieve("demo")
summary = summaries.fetch(0)
raise "Unexpected result" unless model.id == "demo" && summary.status == 200
raise "Missing retry" unless waits.map { |wait| wait.fetch(:status) } == [429, 503] && summary.retries_sent == 2
raise "Unexpected call ID" unless summaries.one? && waits.all? { |wait| wait.fetch(:call_id) == summary.call_id }

puts("Retrieved #{model.id}")
