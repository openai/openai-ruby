# frozen_string_literal: true

require "pp"
require "weakref"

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
      response(503, {"retry-after-ms" => "2500", "retry-after" => "9"}),
      response(429, {"retry-after-ms" => "-1", "retry-after" => "0.5"}),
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
    assert_equal(["req_503", "req_429"], @retries.map(&:request_id))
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

  def test_default_wait_is_capped_but_the_full_hint_stays_visible
    cases = [[8, 8, {}], [8.001, 8, {}], [90, 8, {}], [300, 8, {}], [90, 90, {max_retry_delay: 90}]]
    cases.each do |seconds, planned, defaults|
      flex = JSON.generate(error: {code: "flex_unavailable", type: "resource_unavailable"})
      replies = [response(429, {"retry-after" => seconds.to_s}, body: flex), response(200)]
      sdk = client(**defaults) { replies.shift }
      waits = []
      sdk.stub(:sleep, -> (delay) { waits << delay }) { sdk.models.list }
      assert_equal([seconds], @retries.map(&:server_delay))
      assert_equal([planned], waits)
      assert_equal(waits, @retries.map(&:delay))
      assert_equal([:success], @finished.map(&:outcome))
      assert_equal([2], @finished.map(&:attempts_sent))
      @retries.clear
      @finished.clear
    end
  end

  def test_terminal_rate_limits_keep_the_response_without_publishing_a_retry
    body = {error: {code: "insufficient_quota", message: "Out of quota"}}
    now = Time.utc(2026)
    [
      [{"x-should-retry" => "false", "retry-after-ms" => "500"}, {}, {}, :non_retryable],
      [{"x-should-retry" => " FALSE\t", "retry-after" => "600"}, {}, {}, :non_retryable],
      [{"x-should-retry" => "true"}, {}, {max_retries: 0}, :retries_exhausted],
      [{"retry-after" => "90"}, {}, {retry_deadline: now + 10}, :retry_delay_exceeded],
      [{}, {initial_retry_delay: 0.5}, {retry_deadline: now + 0.01}, :retry_delay_exceeded],
      [{"retry-after" => "-1"}, {initial_retry_delay: 0.5}, {retry_deadline: now + 0.01}, :retry_delay_exceeded],
      [{"retry-after-ms" => "8001"}, {max_retry_delay: 8}, {}, :retry_delay_exceeded],
      [{"retry-after" => "90", "x-should-retry" => "true"}, {max_retry_delay: 8}, {}, :retry_delay_exceeded],
      [{"retry-after" => "300"}, {max_retry_delay: 90}, {}, :retry_delay_exceeded],
      [{"retry-after" => "9" * 400}, {}, {}, :retry_delay_exceeded],
      [{"retry-after" => "90"}, {max_retry_delay: 5}, {}, :retry_delay_exceeded]
    ].each do |headers, defaults, options, reason|
      sends = 0
      sdk = client(**defaults) do
        sends += 1
        response(429, headers, body: JSON.generate(body))
      end

      error = sdk.stub(:sleep, -> (_) { flunk("unexpected wait") }) do
        assert_raises(OpenAI::Errors::RateLimitError) do
          Time.stub(:now, now) do
            OpenAI::Internal::Util.stub(:monotonic_secs, 0.0) do
              sdk.responses.create(model: "synthetic", input: "test", request_options: options)
            end
          end
        end
      end

      assert_equal(
        [429, body, "insufficient_quota", "req_429"],
        [error.status, error.body, error.code, error.request_id]
      )
      assert_equal(1, sends)
      assert_empty(@retries)
      assert_equal(1, @finished.length)
      event = @finished.shift
      assert_equal(
        [:error, reason, 1, 0, 0.0, 429, "req_429"],
        [
          event.outcome,
          event.stop_reason,
          event.attempts_sent,
          event.retries_sent,
          event.total_wait,
          event.status,
          event.request_id
        ]
      )
    end
  end

  def test_each_429_is_evaluated_independently_and_the_last_error_survives
    [false, true].each do |exhausted|
      replies = [
        response(429, {"retry-after-ms" => "250", "retry-after" => "1", "x-request-id" => "req_first"}),
        response(
          429,
          {"x-should-retry" => exhausted.to_s, "x-request-id" => "req_last"},
          body: "{\"error\":{\"code\":\"last\"}}"
        )
      ]
      sdk = client(max_retries: exhausted ? 1 : 2) { replies.shift }
      waits = []
      error = sdk.stub(:sleep, -> (delay) { waits << delay }) do
        assert_raises(OpenAI::Errors::RateLimitError) { sdk.models.list }
      end

      assert_equal(["last", "req_last"], [error.code, error.request_id])
      assert_equal([0.25], waits)
      assert_equal(["req_first"], @retries.map(&:request_id))
      assert_equal([exhausted ? :retries_exhausted : :non_retryable], @finished.map(&:stop_reason))
      assert_equal(
        [2, 1, "req_last"],
        [@finished.first.attempts_sent, @finished.first.retries_sent, @finished.first.request_id]
      )
      @retries.clear
      @finished.clear
    end
  end

  def test_429_hints_and_backoff_allow_recovery_before_stream_handoff
    now = Time.utc(2026)
    [
      ["rate_limit_exceeded", {"retry-after-ms" => "250", "retry-after" => "1"}, 0.25, :retry_after_ms],
      ["insufficient_quota", {"x-ratelimit-reset-tokens" => "60s"}, 0.375, :backoff],
      ["unknown", {"retry-after" => "-1", "retry-after-ms" => "NaN"}, 0.375, :backoff],
      ["rate_limit_exceeded", {"retry-after-ms" => "Infinity", "retry-after" => (now + 90).httpdate}, 90, :retry_after],
      ["flex_unavailable", {"retry-after" => "300", "retry-after-ms" => "300000"}, 300, :retry_after_ms],
      ["rate_limit_exceeded", {"retry-after" => "301"}, 301, :retry_after]
    ].each do |code, headers, expected, source|
      type = code == "flex_unavailable" ? "resource_unavailable" : "tokens"
      replies = [
        response(429, headers, body: JSON.generate(error: {code: code, type: type})),
        response(200, {"content-type" => "text/event-stream"}, body: "data: {}\n\n")
      ]
      sdk = client(initial_retry_delay: 0.5, timeout: 1) { replies.shift }
      waits = []
      options = OpenAI::RequestOptions.new(retry_deadline: now + 600)
      stream = Time.stub(:now, now) do
        sdk.stub(:rand, 1) do
          sdk.stub(:sleep, -> (delay) { waits << delay }) do
            sdk.request(method: :post, path: "stream", body: {}, stream: OpenAI::Internal::Stream, options: options)
          end
        end
      end

      assert_equal([expected], waits)
      assert_equal([source], @retries.map(&:delay_source))
      assert_equal(["req_429"], @retries.map(&:request_id))
      assert_equal(["req_200"], @finished.map(&:request_id))
      assert_equal([:success], @finished.map(&:outcome))
      assert_equal([{}], stream.to_a)
      assert_equal([1], @finished.map(&:retries_sent))
      @retries.clear
      @finished.clear
    end
  end

  def test_retry_override_respects_replay_safety
    replies = [response(404, {"x-should-retry" => "true"}), response(200)]
    sdk = client { replies.shift }
    sdk.models.list
    assert_equal([404], @retries.map(&:status))
    assert_equal([1], @finished.map(&:retries_sent))

    reader, writer = IO.pipe
    writer.close
    sdk = client { response(429, {"x-should-retry" => "true", "retry-after" => "90"}) }
    assert_raises(OpenAI::Errors::RateLimitError) do
      sdk.files.create(file: reader, purpose: :assistants)
    end

    assert_equal([404], @retries.map(&:status))
    assert_equal([1, 0], @finished.map(&:retries_sent))
    assert_equal(:streaming_body, @finished.last.stop_reason)
  ensure
    reader&.close
  end

  def test_a_dropped_error_body_preserves_the_wait_and_original_deadline
    dropped = Enumerator.new do
      raise OpenAI::Errors::APIConnectionError.new(url: URI("https://example.test"))
    end

    replies = [
      response(429, {"retry-after" => "1"}, body: dropped),
      response(429, {"retry-after" => "90", "x-request-id" => "req_last"}, body: "{\"error\":{\"code\":\"last\"}}")
    ]
    sdk = client { replies.shift }
    waits = []
    error = sdk.stub(:sleep, -> (delay) { waits << delay }) do
      assert_raises(OpenAI::Errors::RateLimitError) do
        sdk.request(
          method: :post,
          path: "stream",
          body: {},
          stream: OpenAI::Internal::Stream,
          options: {retry_deadline: Time.now + 10}
        )
      end
    end

    assert_equal("last", error.code)
    assert_equal("req_last", error.request_id)
    assert_equal([1], waits)
    assert_equal(["req_429"], @retries.map(&:request_id))
    assert_equal([2], @finished.map(&:attempts_sent))
    assert_equal([:retry_delay_exceeded], @finished.map(&:stop_reason))
  end

  def test_a_failed_error_body_read_does_not_override_a_stop_or_timeout
    [
      ["false", "1", OpenAI::Errors::APIConnectionError],
      ["true", "90", OpenAI::Errors::APIConnectionError],
      ["true", "90", OpenAI::Errors::APITimeoutError]
    ].each do |directive, delay, klass|
      failure = klass.new(url: URI("https://example.test"))
      sdk = client do
        response(429, {"x-should-retry" => directive, "retry-after" => delay}, body: Enumerator.new { raise failure })
      end

      error = assert_raises(klass) { sdk.models.list(request_options: {retry_deadline: Time.now + 10}) }
      assert_same(failure, error)
      assert_empty(@retries)
      assert_equal([429], @finished.map(&:status))
      assert_equal(["req_429"], @finished.map(&:request_id))
      assert_equal([1], @finished.map(&:attempts_sent))
      @finished.clear
    end
  end

  def test_a_refused_retry_keeps_the_429_if_the_body_times_out_after_the_retry_deadline
    ["1", "90"].each do |hint|
      clock = 0
      timeout = OpenAI::Errors::APITimeoutError.new(url: URI("https://example.test"))
      body = Enumerator.new do |chunks|
        chunks << "{\"error\":{\"code\":\"unconfirmed\"}}"
        clock = 15
        raise timeout
      end

      sdk = client { response(429, {"retry-after" => hint}, body: body) }
      error = OpenAI::Internal::Util.stub(:monotonic_secs, -> { clock }) do
        assert_raises(OpenAI::Errors::RateLimitError) {
          sdk.models.list(request_options: {retry_deadline: Time.now + 10})
        }
      end

      assert_equal([429, "req_429", hint], [error.status, error.request_id, error.headers["retry-after"]])
      assert_nil(error.body)
      assert_nil(error.code)
      assert_same(timeout, error.cause)
      assert_empty(@retries)
      assert_equal([:retry_delay_exceeded], @finished.map(&:stop_reason))
      assert_equal([1], @finished.map(&:attempts_sent))
      @finished.clear
    end
  end

  def test_an_explicit_eight_second_cap_survives_client_copies
    replies = []
    implicit = client { replies.shift }
    explicit = client(max_retry_delay: 8.0) { replies.shift }
    [
      [implicit.with_options(timeout: 1), true],
      [explicit, false],
      [explicit.with_options(timeout: 1), false],
      [implicit.with_options(max_retry_delay: 8), false],
      [explicit.with_options(max_retry_delay: 120), true]
    ].each do |sdk, retry_allowed|
      replies.replace([response(429, {"retry-after" => "90"}), response(200)])
      waits = []
      options = {retry_deadline: Time.now + 600}
      sdk.stub(:sleep, -> (delay) { waits << delay }) do
        if retry_allowed
          sdk.request(method: :get, path: "test", options: options)
        else
          assert_raises(OpenAI::Errors::RateLimitError) do
            sdk.request(method: :get, path: "test", options: options)
          end
        end
      end

      assert_equal(retry_allowed ? [90] : [], waits)
      assert_equal(waits, @retries.map(&:delay))
      assert_equal([retry_allowed ? :success : :retry_delay_exceeded], @finished.map(&:stop_reason))
      @retries.clear
      @finished.clear
    end
  end

  def test_body_reads_and_callbacks_count_toward_an_absolute_date
    now = Time.utc(2026)
    clock = 0.0
    reads = 0
    closes = 0
    body = Enumerator.new do |output|
      reads += 1
      clock += 2
      output << "{}"
    end

    body.define_singleton_method(:close) { closes += 1 }

    headers = {"retry-after" => (now + 9).httpdate, "content-length" => "70_000"}
    replies = [response(429, headers, body: body), response(200)]
    sdk = client(
      max_retry_delay: 30,
      on_retry: -> (event) {
        @retries << event
        clock += 2
      }
    ) do
      assert_equal(1, closes) if replies.length == 1
      replies.shift
    end

    OpenAI::Internal::Util.stub(:monotonic_secs, -> { clock }) do
      Time.stub(:now, -> { now + clock }) do
        sdk.stub(:sleep, -> (delay) { clock += delay }) do
          sdk.request(method: :get, path: "test", options: {retry_deadline: now + 10})
        end
      end
    end

    assert_equal(1, reads)
    assert_equal(1, closes)
    assert_equal([7], @retries.map(&:delay))
    assert_equal([5], @finished.map(&:total_wait))
    assert_equal(9, clock)
    assert_equal([:success], @finished.map(&:outcome))
  end

  def test_a_pause_between_the_wall_and_monotonic_clocks_does_not_cost_a_dated_retry
    now = Time.utc(2026)
    [:response, :callback].each do |stage|
      clock = 0.0
      pause = false
      wall_time = lambda do
        sampled = now + clock
        if pause
          pause = false
          clock += 0.060
        end

        sampled
      end

      sends = []
      sdk = client(
        on_retry: -> (event) {
          @retries << event
          pause = stage == :callback
        }
      ) do
        sends << clock
        if sends.length == 1
          pause = stage == :response
          response(429, {"retry-after" => (now + 9).httpdate})
        else
          response(200)
        end
      end

      OpenAI::Internal::Util.stub(:monotonic_secs, -> { clock }) do
        Time.stub(:now, wall_time) do
          sdk.stub(:sleep, -> (delay) { clock += delay }) do
            sdk.request(method: :get, path: "test", options: {retry_deadline: now + 9.05})
          end
        end
      end

      assert_equal([0.0, 9.0], sends)
      assert_equal([stage == :response ? 8.94 : 9.0], @retries.map(&:delay))
      assert_equal([8.94], @finished.map(&:total_wait))
      assert_equal([:success], @finished.map(&:outcome))
      @retries.clear
      @finished.clear
    end
  end

  def test_retry_deadline_includes_previous_attempts_callbacks_waits_and_preparation
    [:send, :observer, :wait, :prepare, :prepare_dropped].each do |expires_during|
      clock = 0.0
      if expires_during == :prepare_dropped
        failure = OpenAI::Errors::APIConnectionError.new(url: URI("https://example.test"))
      end

      sdk = client(
        on_retry: -> (event) {
          @retries << event
          clock += 5 if expires_during == :observer
        }
      ) do
        clock += 5 if expires_during == :send
        body = failure ? Enumerator.new { raise(failure) } : "{\"error\":{\"code\":\"original\"}}"
        response(429, {"retry-after" => "6"}, body: body)
      end

      sdk.define_singleton_method(:prepare_request) do |request, **context|
        clock += 5 if context.fetch(:retry_count) == 1
        super(request, **context)
      end

      error = OpenAI::Internal::Util.stub(:monotonic_secs, -> { clock }) do
        sdk.stub(:sleep, -> (delay) { clock += expires_during == :wait ? 11 : delay }) do
          assert_raises(failure ? failure.class : OpenAI::Errors::RateLimitError) do
            sdk.models.list(request_options: {retry_deadline: Time.now + 10})
          end
        end
      end

      failure ? assert_same(failure, error) : assert_equal("original", error.code)
      assert_equal(expires_during == :send ? 0 : 1, @retries.length)
      assert_equal([:retry_delay_exceeded], @finished.map(&:stop_reason))
      assert_equal([1], @finished.map(&:attempts_sent))
      assert_equal([429], @finished.map(&:status))
      assert_equal(["req_429"], @finished.map(&:request_id))
      assert_equal([{wait: 11, prepare: 6, prepare_dropped: 6}.fetch(expires_during, 0)], @finished.map(&:total_wait))
      @retries.clear
      @finished.clear
    end
  end

  def test_debug_logging_cannot_start_a_late_retry
    clock = 0
    logger = Logger.new(StringIO.new)
    logger.formatter = lambda do |_, _, _, message|
      clock = 11 if message.include?("request started") && message.include?("attempt=2")
      message
    end

    sends = 0
    sdk = client(logger: logger, log_level: :debug) do
      sends += 1
      response(429, {"retry-after" => "1"}, body: JSON.generate(error: {code: "original"}))
    end

    error = OpenAI::Internal::Util.stub(:monotonic_secs, -> { clock }) do
      sdk.stub(:sleep, -> (delay) { clock += delay }) do
        assert_raises(OpenAI::Errors::RateLimitError) do
          sdk.request(method: :post, path: "write", body: {}, options: {retry_deadline: Time.now + 10})
        end
      end
    end

    assert_equal(["original", "req_429"], [error.code, error.request_id])
    assert_equal(1, sends)
    assert_equal([:retry_delay_exceeded], @finished.map(&:stop_reason))
    assert_equal([1], @finished.map(&:attempts_sent))
    assert_equal([1], @retries.map(&:delay))
  end

  def test_closing_the_response_can_use_up_the_retry_budget
    clock = 0
    body = Enumerator.new { |output| output << "{\"error\":{\"code\":\"original\"}}" }
    body.define_singleton_method(:close) { clock = 11 }
    sdk = client { response(429, {"retry-after" => "1"}, body: body) }
    error = OpenAI::Internal::Util.stub(:monotonic_secs, -> { clock }) do
      sdk.stub(:sleep, -> (_) { flunk("unexpected wait") }) do
        assert_raises(OpenAI::Errors::RateLimitError) do
          sdk.models.list(request_options: {retry_deadline: Time.now + 10})
        end
      end
    end

    assert_equal(["original", "req_429"], [error.code, error.request_id])
    assert_empty(@retries)
    assert_equal([1], @finished.map(&:attempts_sent))
    assert_equal([:retry_delay_exceeded], @finished.map(&:stop_reason))
  end

  def test_large_streamed_errors_can_recover_or_keep_every_byte_when_time_runs_out
    message = "x" * 70_000
    json = JSON.generate(error: {code: "original", message: message})
    [:known, :unknown, :buffered, :logged].product([false, true]).each do |kind, late|
      headers = {"retry-after" => "1"}
      headers["content-length"] = json.bytesize.to_s unless kind == :unknown
      buffered = [:buffered, :logged].include?(kind)
      body = buffered ? json : json.scan(/.{1,4096}/).each
      replies = [response(429, headers, body: body), response(200)]
      clock = 0
      logging = kind == :logged ? {log_level: :debug, logger: Logger.new(StringIO.new)} : {}
      sdk = client(**logging) { replies.shift }
      options = {retry_deadline: Time.now + 10}
      options[:max_saved_error_bytes] = 0 if buffered
      OpenAI::Internal::Util.stub(:monotonic_secs, -> { clock }) do
        sdk.stub(:sleep, -> (delay) { clock += late ? 11 : delay }) do
          if late
            error = assert_raises(OpenAI::Errors::RateLimitError) do
              sdk.request(method: :get, path: "test", options: options)
            end

            assert_equal("original", error.code)
            assert_equal("req_429", error.request_id)
            assert_equal(message, error.body.dig(:error, :message))
            assert_equal([:retry_delay_exceeded], @finished.map(&:stop_reason))
            assert_equal([1], @finished.map(&:attempts_sent))
          else
            sdk.request(method: :get, path: "test", options: options)
            assert_equal([:success], @finished.map(&:outcome))
            assert_equal([2], @finished.map(&:attempts_sent))
          end
        end
      end

      assert_equal([1], @retries.map(&:delay))
      @retries.clear
      @finished.clear
    end
  end

  def test_a_request_can_save_a_larger_streamed_error_if_a_retry_expires
    message = "x" * (5 * 1024 * 1024)
    payload = JSON.generate(error: {message: message, code: "last_field"})
    clock = 0
    sdk = client { response(429, {"retry-after" => "1"}, body: [payload].each) }
    options = OpenAI::RequestOptions.new(retry_deadline: Time.now + 10, max_saved_error_bytes: 6 * 1024 * 1024)

    OpenAI::Internal::Util.stub(:monotonic_secs, -> { clock }) do
      sdk.stub(:sleep, -> (_) { clock = 11 }) do
        error = assert_raises(OpenAI::Errors::RateLimitError) { sdk.models.list(request_options: options) }
        assert_equal([429, "last_field", "req_429"], [error.status, error.code, error.request_id])
        assert_equal(message, error.body.dig(:error, :message))
      end
    end

    assert_equal([1], @retries.map(&:delay))
    assert_equal([:retry_delay_exceeded], @finished.map(&:stop_reason))
    assert_equal([1], @finished.map(&:attempts_sent))
  end

  def test_each_retry_dispatch_releases_the_previous_429_response
    previous = nil
    sends = 0
    sdk = client do
      if previous
        GC.start
        refute(previous.weakref_alive?)
      end

      sends += 1
      next response(200) if sends == 3

      json = JSON.generate(error: {code: "temporary", message: "x" * 70_000})
      denial = response(429, {"retry-after-ms" => "1"}, body: sends == 1 ? [json].each : json)
      previous = WeakRef.new(denial)
      denial
    end

    assert_equal({ok: true}, sdk.request(method: :get, path: "test", options: {retry_deadline: Time.now + 10}))
    assert_equal([2, 3], @retries.map(&:attempt))
    assert_equal([3], @finished.map(&:attempts_sent))
    assert_equal([:success], @finished.map(&:outcome))
  end

  def test_zero_saved_bytes_skips_the_stream_and_invalid_allowances_never_send
    body = Enumerator.new { raise "unexpected read" }
    replies = [response(429, {"retry-after" => "1"}, body: body), response(200)]
    sdk = client { replies.shift }
    [-1, 1.5, "2"].each do |value|
      assert_raises(ArgumentError) { sdk.models.list(request_options: {max_saved_error_bytes: value}) }
    end

    sdk.stub(:sleep, -> (_) { }) do
      sdk.models.list(request_options: {retry_deadline: Time.now + 10, max_saved_error_bytes: 0})
    end

    assert_equal([1], @retries.map(&:delay))
    assert_equal([:success], @finished.map(&:outcome))
    assert_equal([2], @finished.map(&:attempts_sent))
  end

  def test_optional_stream_copy_has_a_budget_without_limiting_recovery_or_terminal_reads
    %i[retry late stop read].each do |mode|
      clock = 0
      chunks = 0
      body = Enumerator.new do |out|
        # A truncated prefix could still parse as a complete error.
        error = "{\"error\":{\"code\":\"original\"}}"
        out << error unless mode == :read
        padding = " " * (1024 * 1024)
        6.times do
          chunks += 1
          clock = 11 if mode == :read && chunks == 5
          out << padding
        end

        out << error if mode == :read
      end

      headers = {"retry-after" => "1"}
      headers["content-length"] = "8" if mode == :late
      replies = [response(429, headers, body: body), response(200)]
      sdk = client { replies.shift }
      options = {retry_deadline: Time.now + (mode == :stop ? 0.5 : 10)}
      OpenAI::Internal::Util.stub(:monotonic_secs, -> { clock }) do
        sdk.stub(:sleep, -> (delay) { clock += mode == :late ? 11 : delay }) do
          if mode == :retry
            sdk.request(method: :get, path: "test", options: options)
            assert_equal([:success], @finished.map(&:outcome))
            assert_equal([2], @finished.map(&:attempts_sent))
          else
            error = assert_raises(OpenAI::Errors::RateLimitError) do
              sdk.request(method: :get, path: "test", options: options)
            end

            assert_equal([429, "req_429"], [error.status, error.request_id])
            mode == :late ? assert_nil(error.code) : assert_equal("original", error.code)
            assert_equal([:retry_delay_exceeded], @finished.map(&:stop_reason))
            assert_equal([1], @finished.map(&:attempts_sent))
          end
        end
      end

      if %i[retry late].include?(mode)
        assert_operator(chunks, :<, 6)
        assert_equal([1], @retries.map(&:delay))
      else
        assert_empty(@retries)
      end

      @retries.clear
      @finished.clear
    end
  end

  def test_failed_preparation_keeps_the_original_429_until_dispatch
    [5, 9.9, 11].each do |auth_time|
      clock = 0.0
      sdk = client(initial_retry_delay: 1) do
        response(429, {"retry-after" => "1"}, body: "{\"error\":{\"code\":\"original\"}}")
      end

      sdk.define_singleton_method(:prepare_request) do |request, **context|
        case context.fetch(:retry_count)
        when 1
          clock = auth_time
          raise OpenAI::Errors::APIConnectionError.new(url: request.fetch(:url))
        when 2
          clock = 11
        end

        super(request, **context)
      end

      error = OpenAI::Internal::Util.stub(:monotonic_secs, -> { clock }) do
        sdk.stub(:sleep, -> (delay) { clock += delay }) do
          assert_raises(OpenAI::Errors::RateLimitError) do
            sdk.models.list(request_options: {retry_deadline: Time.now + 10})
          end
        end
      end

      assert_equal("original", error.code)
      assert_equal(auth_time == 5 ? 2 : 1, @retries.size)
      assert_equal(1.0, @finished.first.total_wait) unless auth_time == 5
      assert_equal([:retry_delay_exceeded], @finished.map(&:stop_reason))
      assert_equal([1], @finished.map(&:attempts_sent))
      assert_equal([429], @finished.map(&:status))
      assert_equal(["req_429"], @finished.map(&:request_id))
      @retries.clear
      @finished.clear
    end
  end

  def test_safe_observer_has_immutable_fields_without_raw_details
    events = []
    retries = OpenAI::RetryEvent.observer do |event|
      events << event
      event.request_id&.replace("changed")
      raise "observer"
    end

    replies = [
      response(429, {"retry-after-ms" => "0", "set-cookie" => "private-cookie"}),
      nil,
      response(200, {"x-request-id" => "private id"})
    ]
    sdk = client(on_retry: retries, on_call_finished: -> (event) { events << event }) do |request|
      replies.shift || raise(OpenAI::Errors::APITimeoutError.new(url: request.url, message: "private timeout"))
    end

    sdk.models.list
    first, second, finished = events
    assert_equal([429, nil, 200], events.map(&:status))
    assert_equal(["req_429", nil, nil], events.map(&:request_id))
    assert_equal([finished.call_id], events.map(&:call_id).uniq)
    assert_equal([:http, :timeout], [first.reason, second.reason])
    assert_equal([2, 3, 3], [first.attempt, second.attempt, first.max_attempts])
    assert_equal([:retry_after_ms, 0.0, 0.0], [first.delay_source, first.server_delay, first.delay])
    assert_equal([:success, 3, 2], [finished.outcome, finished.attempts_sent, finished.retries_sent])
    events.each do |event|
      assert_predicate(event, :frozen?)
      refute_respond_to(event, :error)
      refute_respond_to(event, :response)
      refute_includes(event.to_h.inspect, "private")
      refute_includes(PP.pp(event, +""), event.call_id)
    end
  end

  def test_legacy_callback_cannot_change_a_transport_error_reused_on_the_last_attempt
    failure = OpenAI::Errors::APITimeoutError.new(
      url: URI("https://example.test"),
      message: +"original",
      headers: {"x-request-id" => +"req_timeout"}
    )
    sdk = client(
      on_retry: -> (event) {
        @retries << event
        event.error.url.host = "changed.test"
        event.error.message.replace("changed")
        event.error.headers["x-request-id"].replace("changed")
        raise "observer"
      }
    ) { raise failure }
    error = assert_raises(OpenAI::Errors::APITimeoutError) { sdk.models.list }
    assert_same(failure, error)
    assert_equal("example.test", error.url.host)
    assert_equal("original", error.message)
    assert_equal("req_timeout", error.request_id)
    assert_equal([:timeout, :timeout], @retries.map(&:reason))
    assert_instance_of(OpenAI::Errors::APITimeoutError, @retries.first.error)
    assert_equal([:retries_exhausted], @finished.map(&:stop_reason))
  end

  def test_interrupted_sleep_finishes_once_without_counting_unsent_retry
    clock = 0.0
    closes = 0
    body = Enumerator.new { |output| output << "{}" }
    body.define_singleton_method(:close) { closes += 1 }
    sdk = client { response(429, {"retry-after" => "6"}, body: body) }
    OpenAI::Internal::Util.stub(:monotonic_secs, -> { clock }) do
      sdk.stub(
        :sleep,
        lambda { |_delay|
          assert_equal(1, closes)
          clock += 0.5
          raise Interrupt
        }
      ) do
        assert_raises(Interrupt) { sdk.models.list(request_options: {retry_deadline: Time.now + 10}) }
      end
    end

    assert_equal(1, closes)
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
    failure = OpenAI::Errors::APIConnectionError.new(url: URI("https://example.test"))
    body = Enumerator.new do |output|
      output << "data: {}\n\n"
      raise failure
    end

    sends = 0
    sdk = client do
      sends += 1
      response(200, {"content-type" => "text/event-stream"}, body: body)
    end

    stream = sdk.request(method: :get, path: "stream", stream: OpenAI::Internal::Stream)
    assert_equal([:success], @finished.map(&:outcome))
    events = stream.to_enum
    assert_equal({}, events.next)
    assert_same(failure, assert_raises(OpenAI::Errors::APIConnectionError) { events.next })
    assert_equal(1, sends)
    assert_empty(@retries)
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
