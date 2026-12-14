# frozen_string_literal: true

require_relative "test_helper"
require "yaml"

class ExceptionSerializationTest < Minitest::Test
  def snapshots(error)
    yaml = YAML.dump(error)
    binary = Marshal.dump(error)
    [yaml, binary].each { refute_includes(_1, "fake-") }
    [YAML.safe_load(yaml, permitted_classes: [error.class]), Marshal.load(Marshal.dump(error))].each do |copy|
      assert_instance_of(error.class, copy)
      assert_nil(copy.cause)
      refute_includes(copy.message, "fake-")
      yield copy
    end
  end

  def test_api_status_survives_without_retained_payloads
    error = OpenAI::Errors::BadRequestError.new(
      status: 400,
      url: URI("https://example.test/?sig=fake-url"),
      headers: {"x-request-id" => "fake-request", "set-cookie" => "fake-cookie"},
      body: {message: "fake-message", code: "fake-code"},
      request: "fake-request",
      response: "fake-response"
    )
    error.set_backtrace(["fake-backtrace"])
    snapshots(error) do |copy|
      assert_equal(400, copy.status)
      assert_nil(copy.headers)
      assert_nil(copy.body)
    end

    assert_equal("fake-message", error.message)
    assert_equal("fake-code", error.body[:code])
  end

  def test_connection_snapshot_cannot_authorize_replay
    error = OpenAI::Errors::APIConnectionError.new(
      url: URI("https://example.test/fake-path"),
      request_may_have_been_sent: false
    )
    snapshots(error) { |copy| assert_predicate(copy, :request_may_have_been_sent?) }
    refute_predicate(error, :request_may_have_been_sent?)
  end

  def test_realtime_payloads_remain_available_only_on_the_live_error
    cause = RuntimeError.new("fake-cause")
    bad = OpenAI::Errors::RealtimeProtocolError.new(data: "fake-data", cause: cause)
    snapshots(bad) { |copy| assert_equal("[REDACTED]", copy.data) }
    assert_equal("fake-data", bad.data)
    assert_same(cause, bad.cause)
    failure = OpenAI::Errors::RealtimeReconnectError.new(
      message: "fake-message",
      unsent_messages: ["fake-unsent"],
      uncertain_message: "fake-uncertain"
    )
    snapshots(failure) do |copy|
      assert_empty(copy.unsent_messages)
      assert_nil(copy.uncertain_message)
    end

    assert_equal(["fake-unsent"], failure.unsent_messages)
    assert_equal("fake-uncertain", failure.uncertain_message)
    connection = OpenAI::Errors::RealtimeConnectionError.new(
      url: URI("wss://fake-host"),
      cause: cause,
      http_status: 403
    )
    snapshots(connection) { |copy| assert_equal(403, copy.http_status) }
  end
end
