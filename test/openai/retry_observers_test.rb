# frozen_string_literal: true

require "pp"

require_relative "test_helper"

class RetryObserversTest < Minitest::Test
  extend Minitest::Serial

  class Transport
    def initialize(&block)
      @block = block
    end

    def execute(request) = @block.call(request)
  end

  def setup
    super
    @retries = []
    @finished = []
  end

  def client(**options, &block)
    OpenAI::Client.new(
      api_key: "synthetic",
      log_level: :off,
      http_client: Transport.new(&block),
      initial_retry_delay: 0,
      on_retry: -> (event) { @retries << event },
      on_call_finished: -> (event) { @finished << event },
      **options
    )
  end

  def response(status, headers = {}, body: "{\"ok\":true}")
    OpenAI::HTTPClient::Response.new(
      status: status,
      headers: {"content-type" => "application/json", "x-request-id" => "req_#{status}", **headers},
      body: body
    )
  end

  def test_correlates_waits_with_dispatches_and_measures_sleep_without_observer_overhead
    clock = 0.0
    replies = [
      response(429, {"retry-after-ms" => "2500", "retry-after" => "9"}),
      response(503, {"retry-after-ms" => "-1", "retry-after" => "0.5"}),
      response(200, {"set-cookie" => "private-cookie"}, body: "{\"secret\":\"private-body\"}")
    ]
    sdk = client(
      max_retry_delay: 1.0,
      on_retry: -> (event) {
        @retries << event
        clock += 2
      }
    ) { replies.shift }
    OpenAI::Internal::Util.stub(:monotonic_secs, -> { clock }) do
      sdk.stub(:sleep, -> (delay) { clock += delay + 0.125 }) do
        result = sdk.request(method: :get, path: "private-path")
        assert_equal("private-body", result[:secret])
      end
    end

    assert_equal([2, 3], @retries.map(&:attempt))
    assert_equal([1, 2], @retries.map(&:attempts_sent))
    assert_equal([:http, :http], @retries.map(&:reason))
    assert_equal([:retry_after_ms, :retry_after], @retries.map(&:delay_source))
    assert_equal([2.5, 0.5], @retries.map(&:server_delay))
    assert_equal([1.0, 0.5], @retries.map(&:delay))
    assert_equal(["req_429", "req_503"], @retries.map(&:request_id))
    assert_equal(1, @finished.size)
    event = @finished.fetch(0)
    assert_instance_of(OpenAI::CallFinishedEvent, event)
    assert_predicate(event, :frozen?)
    assert_predicate(event.call_id, :frozen?)
    assert_equal([event.call_id], @retries.map(&:call_id).uniq)
    assert_equal([3, 2, 1.75, 5.75], [event.attempts_sent, event.retries_sent, event.total_wait, event.elapsed])
    assert_equal(
      [:success, :success, 200, "req_200"],
      [event.outcome, event.stop_reason, event.status, event.request_id]
    )
    refute_includes(event.inspect, "private-")
    refute_includes(event.inspect, "req_200")
    refute_includes(event.to_s, "req_200")
    [PP.pp(event, +""), PP.pp({event: event}, +"")].each do |description|
      assert_includes(description, "outcome=success")
      refute_includes(description, "req_200")
      refute_includes(description, event.call_id)
    end
  end

  def test_preserves_connection_error_and_clears_prior_response_even_if_callbacks_raise
    failure = OpenAI::Errors::APITimeoutError.new(url: URI("https://example.test"))
    responses = [response(429)]
    sdk = client(
      max_retries: 2,
      on_retry: -> (event) {
        @retries << event
        raise "observer"
      },
      on_call_finished: -> (event) {
        @finished << event
        raise "observer"
      }
    ) { responses.shift || raise(failure) }

    error = assert_raises(OpenAI::Errors::APITimeoutError) { sdk.models.list }
    assert_same(failure, error)
    assert_equal([:http, :timeout], @retries.map(&:reason))
    assert_equal(:backoff, @retries.last.delay_source)
    assert_nil(@retries.last.server_delay)
    assert_equal(1, @finished.length)
    event = @finished.first
    assert_equal([:error, :retries_exhausted, 3], [event.outcome, event.stop_reason, event.attempts_sent])
    assert_nil(event.status)
    assert_nil(event.request_id)
  end

  def test_interrupted_sleep_finishes_once_without_counting_unsent_retry
    clock = 0.0
    sdk = client { response(429, {"retry-after" => "6"}) }
    OpenAI::Internal::Util.stub(:monotonic_secs, -> { clock }) do
      sdk.stub(
        :sleep,
        lambda { |_delay|
          clock += 0.5
          raise Interrupt
        }
      ) do
        assert_raises(Interrupt) { sdk.models.list }
      end
    end

    assert_equal([6.0], @retries.map(&:delay))
    assert_equal(1, @finished.size)
    event = @finished.first
    assert_equal(
      [:cancelled, :cancelled, 0, 0.5],
      [event.outcome, event.stop_reason, event.retries_sent, event.total_wait]
    )
  end

  def test_request_options_override_each_observer_independently_and_do_not_leak
    overrides = []
    replies = [response(429), response(200), response(429), response(200), response(200)]
    sdk = client { replies.shift }
    sdk.models.retrieve("m", request_options: {on_retry: nil, on_call_finished: -> (event) { overrides << event }})
    sdk.models.retrieve("m", request_options: OpenAI::RequestOptions.new(on_call_finished: nil))
    sdk.models.retrieve("m")
    assert_equal([1], overrides.map(&:retries_sent))
    assert_equal([429], @retries.map(&:status))
    assert_equal([0], @finished.map(&:retries_sent))
    assert_equal(3, [overrides.first, @retries.first, @finished.first].map(&:call_id).uniq.size)
  end

  def test_rejects_invalid_observers_before_dispatch
    assert_raises(ArgumentError) { OpenAI::Client.new(api_key: "synthetic", on_call_finished: false) }
    sdk = client { flunk("unexpected request") }
    assert_raises(ArgumentError) { sdk.models.list(request_options: {on_retry: 1}) }
    assert_raises(ArgumentError) { sdk.models.list(request_options: {on_call_finished: false}) }
  end

  def test_redirect_hops_are_not_retries
    replies = [response(307, {"location" => "/next"}), response(429), response(200)]
    sdk = client { replies.shift }
    sdk.request(method: :get, path: "test")
    assert_equal([1], @retries.map(&:attempts_sent))
    assert_equal([2], @finished.map(&:attempts_sent))
  end

  def test_non_retryable_status_and_ambiguous_write
    sdk = client { response(429, {"x-should-retry" => "false"}) }
    assert_raises(OpenAI::Errors::APIStatusError) { sdk.models.list }
    writer = client { |request| raise OpenAI::Errors::APIConnectionError.new(url: request.url) }
    assert_raises(OpenAI::Errors::APIConnectionError) { writer.request(method: :post, path: "write", body: {}) }
    assert_empty(@retries)
    assert_equal([:non_retryable, :unsafe_replay], @finished.map(&:stop_reason))
    assert_equal([429, nil], @finished.map(&:status))
  end

  def test_interrupted_stream_handoff_releases_the_unread_body
    closes = 0
    body = Object.new
    body.define_singleton_method(:each) { raise "unexpected read" }
    body.define_singleton_method(:close) { closes += 1 }
    sdk = client(on_call_finished: -> (_event) { Fiber.yield(:ready) }) do
      response(200, {"content-type" => "text/event-stream"}, body: body)
    end

    call = Fiber.new { sdk.request(method: :get, path: "stream", stream: OpenAI::Internal::Stream) }

    assert_equal(:ready, call.resume)
    assert_equal(0, closes)
    assert_raises(Interrupt) { call.raise Interrupt }
    assert_equal(1, closes)
  end

  def test_nonlocal_observer_exit_preserves_cancellation_even_when_close_fails
    closes = 0
    body = Object.new
    body.define_singleton_method(:each) { raise "unexpected read" }
    body.define_singleton_method(:close) do
      closes += 1
      raise IOError, "close failed"
    end

    sdk = client(on_call_finished: -> (_event) { throw(:cancel, :stopped) }) do
      response(200, {"content-type" => "text/event-stream"}, body: body)
    end

    result = catch(:cancel) { sdk.request(method: :get, path: "stream", stream: OpenAI::Internal::Stream) }
    assert_equal(:stopped, result)
    assert_equal(1, closes)
  end

  def test_stream_completes_once_at_handoff
    sdk = client { response(200, {"content-type" => "text/event-stream"}, body: "data: {}\n\n") }
    stream = sdk.request(method: :get, path: "stream", stream: OpenAI::Internal::Stream)
    assert_equal([:success], @finished.map(&:outcome))
    assert_equal([{}], stream.to_a)
    assert_equal(1, @finished.size)
  end

  def test_preparation_and_decoding_errors_have_distinct_dispatch_counts
    sdk = client { response(200) }
    assert_raises(ArgumentError) do
      sdk.request(method: :get, path: "test", stream: OpenAI::Internal::Stream, options: {include_raw_body: true})
    end

    assert_raises(RuntimeError) do
      sdk.request(method: :get, path: "test", unwrap: -> (_) { raise "decoding failed" })
    end

    assert_equal([0, 1], @finished.map(&:attempts_sent))
    assert_equal([nil, 200], @finished.map(&:status))
    assert_equal([:error, :error], @finished.map(&:outcome))
  end

  def test_client_copy_can_disable_completion_without_affecting_the_original
    sdk = client { response(200) }
    sdk.with_options(on_call_finished: nil).models.retrieve("m")
    assert_empty(@finished)
    sdk.models.retrieve("m")
    assert_equal([:success], @finished.map(&:outcome))
  end

  def test_overlapping_calls_keep_separate_counts_and_request_ids
    sdk = client do |request|
      if request.url.path.end_with?("/outer") && request.headers["x-stainless-retry-count"] == "0"
        response(429)
      else
        response(200, {"x-request-id" => request.url.path.split("/").last})
      end
    end

    sdk.models.retrieve(
      "outer",
      request_options: {
        on_retry: -> (event) {
          @retries << event
          sdk.models.retrieve("inner")
        }
      }
    )
    assert_equal(["inner", "outer"], @finished.map(&:request_id))
    assert_equal([1, 2], @finished.map(&:attempts_sent))
    assert_equal(@retries.first.call_id, @finished.last.call_id)
    refute_equal(@finished.first.call_id, @finished.last.call_id)
  end
end
