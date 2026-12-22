# frozen_string_literal: true

require_relative "../test_helper"

class OpenAI::Test::X509ContractTest < Minitest::Test
  # These tests stub the process-wide monotonic clock.
  extend Minitest::Serial

  def setup
    super
    @native = OpenAI::NetHTTPClient.new
    @identity_options = {identity_provider_id: "idp_fake", service_account_id: "svc_acct_fake"}
  end

  def teardown
    @native.close
    super
  end

  def test_identity_builds_its_attested_transport_without_exposing_transport_assembly
    identity = OpenAI::Auth::X509WorkloadIdentity.new(**@identity_options, http_client: @native)
    client = OpenAI::Client.new(api_key: nil, workload_identity: identity)
    requests = []
    dispatch = lambda do |request|
      requests << request
      request.url.host == "mtls.auth.openai.com" ? token_response : model_response
    end

    @native.stub(:execute, dispatch) do
      assert_equal("fake-model", client.models.retrieve("fake-model").id)
    end

    assert_instance_of(OpenAI::Auth::X509Transport, client.requester)
    assert_equal("https://mtls.api.openai.com/v1", client.base_url.to_s)
    assert_equal(%w[mtls.auth.openai.com mtls.api.openai.com], requests.map { _1.url.host })
    assert_equal("Bearer fake-issued-token", requests.fetch(1).headers.fetch("authorization"))
    assert_predicate(identity, :frozen?)
  end

  def test_identity_supports_approved_regions_and_explicit_proxy_policy
    identity = OpenAI::Auth::X509WorkloadIdentity.new(
      **@identity_options,
      http_client: @native,
      api_origin: "https://mtls-eu.api.openai.com",
      proxy: :http_connect
    )
    client = OpenAI::Client.new(api_key: nil, workload_identity: identity, data_residency: :eu)

    assert_equal("https://mtls-eu.api.openai.com/v1", client.base_url.to_s)
    assert_equal(:http_connect, client.requester.proxy_mode)
    assert_raises(ArgumentError) { client.with_options(data_residency: :us) }
    assert_raises(ArgumentError) { client.with_options(data_residency: :ae) }
  end

  def test_identity_rejects_unapproved_native_clients_and_origins
    spoofed_client = Class
      .new(OpenAI::NetHTTPClient) do
        def instance_of?(expected_class)
          expected_class == OpenAI::NetHTTPClient || super
        end
      end
      .new
    invalid_clients = [Object.new, false, Class.new(OpenAI::NetHTTPClient).new, spoofed_client]
    invalid_clients.each do |http_client|
      error = assert_raises(ArgumentError) do
        OpenAI::Auth::X509WorkloadIdentity.new(**@identity_options, http_client: http_client)
      end

      assert_match(/caller-owned OpenAI::NetHTTPClient/, error.message)
      http_client.close if http_client.respond_to?(:close)
    end

    assert_raises(ArgumentError) do
      OpenAI::Auth::X509WorkloadIdentity.new(
        **@identity_options,
        http_client: @native,
        api_origin: "https://attacker.invalid"
      )
    end

    [
      {proxy: :http_connect},
      {api_origin: "https://mtls-eu.api.openai.com"}
    ].each do |options|
      error = assert_raises(ArgumentError) do
        OpenAI::Auth::X509WorkloadIdentity.new(**@identity_options, **options)
      end

      assert_match(/requires http_client:/, error.message)
    end
  end

  def test_configured_identity_rejects_transport_substitution
    identity = OpenAI::Auth::X509WorkloadIdentity.new(**@identity_options, http_client: @native)
    substituted = OpenAI::Auth::X509Transport.new(http_client: @native, certificate_identity: :static)

    error = assert_raises(ArgumentError) do
      OpenAI::Client.new(api_key: nil, workload_identity: identity, http_client: substituted)
    end

    assert_match(/configured X\.509 transport/, error.message)
  end

  def test_identity_subclasses_fail_at_client_construction
    transport = OpenAI::Auth::X509Transport.new(http_client: @native, certificate_identity: :static)
    identities = [
      Class.new(OpenAI::Auth::X509WorkloadIdentity).new(**@identity_options),
      Class
        .new(OpenAI::Auth::X509WorkloadIdentity) do
          def instance_of?(expected_class)
            expected_class == OpenAI::Auth::X509WorkloadIdentity || super
          end

          def is_a?(expected_class)
            expected_class != OpenAI::Auth::X509WorkloadIdentity && super
          end
        end
        .new(**@identity_options)
    ]

    identities.each do |identity|
      error = assert_raises(ArgumentError) do
        OpenAI::Client.new(api_key: nil, workload_identity: identity, http_client: transport)
      end

      assert_match(/X509WorkloadIdentity subclasses/, error.message)
    end
  end

  def test_scoped_copies_share_the_token_cache_and_refresh_coordinator
    identity = OpenAI::Auth::X509WorkloadIdentity.new(**@identity_options, http_client: @native)
    original = OpenAI::Client.new(api_key: nil, workload_identity: identity)
    scoped = original.with_options(timeout: 30.0)
    nested = scoped.with_options(default_headers: {"x-feature" => "scoped"})
    exchange_count = 0
    dispatch = lambda do |request|
      if request.url.host == "mtls.auth.openai.com"
        exchange_count += 1
        token_response
      else
        model_response
      end
    end

    @native.stub(:execute, dispatch) do
      [original, scoped, nested].each do |client|
        assert_equal("fake-model", client.models.retrieve("fake-model").id)
      end
    end

    assert_same(original.workload_identity_auth, scoped.workload_identity_auth)
    assert_same(original.workload_identity_auth, nested.workload_identity_auth)
    assert_equal(1, exchange_count)
  end

  def test_scoped_clients_never_republish_a_rejected_bearer
    identity = OpenAI::Auth::X509WorkloadIdentity.new(**@identity_options, http_client: @native)
    original = OpenAI::Client.new(api_key: nil, workload_identity: identity, max_retries: 0)
    scoped = original.with_options(timeout: 30.0)
    issued = ["fake-rejected-token", "fake-rejected-token", "fake-fresh-token"]
    api_headers = []
    dispatch = lambda do |request|
      if request.url.host == "mtls.auth.openai.com"
        token_response(issued.shift)
      else
        authorization = request.headers.fetch("authorization")
        api_headers << authorization
        authorization == "Bearer fake-rejected-token" ? unauthorized_response : model_response
      end
    end

    @native.stub(:execute, dispatch) do
      assert_equal("fake-model", original.models.retrieve("first").id)
      assert_equal("fake-model", scoped.models.retrieve("second").id)
    end

    assert_equal(
      ["Bearer fake-rejected-token", "Bearer fake-fresh-token", "Bearer fake-fresh-token"],
      api_headers
    )
    assert_empty(issued)
  end

  def test_reissued_rejected_bearers_fail_closed_after_a_bounded_shared_refresh
    identity = OpenAI::Auth::X509WorkloadIdentity.new(**@identity_options, http_client: @native)
    client = OpenAI::Client.new(api_key: nil, workload_identity: identity, max_retries: 0)
    issuer_attempts = 0
    api_headers = []
    dispatch = lambda do |request|
      if request.url.host == "mtls.auth.openai.com"
        issuer_attempts += 1
        token_response("fake-rejected-token")
      else
        api_headers << request.headers.fetch("authorization")
        unauthorized_response
      end
    end

    error = @native.stub(:execute, dispatch) do
      assert_raises(OpenAI::Errors::AuthenticationError) { client.models.retrieve("first") }
    end

    assert_equal(["Bearer fake-rejected-token"], api_headers)
    assert_equal(4, issuer_attempts)
    assert_equal("https://mtls.auth.openai.com/oauth/token", error.url.to_s)
    refute_match(/fake-rejected-token/, error.message)

    @native.stub(:execute, dispatch) do
      assert_raises(OpenAI::Errors::AuthenticationError) { client.models.retrieve("second") }
    end

    assert_equal(["Bearer fake-rejected-token"], api_headers)
    assert_equal(7, issuer_attempts, "issuer authentication failures must not trigger API replay")
  end

  def test_scoped_waiters_share_one_bounded_rejected_token_refresh
    identity = OpenAI::Auth::X509WorkloadIdentity.new(**@identity_options, http_client: @native)
    original = OpenAI::Client.new(api_key: nil, workload_identity: identity)
    scoped = original.with_options(timeout: 30.0)
    auth = original.workload_identity_auth
    issuer_attempts = 0
    refresh_started = Queue.new
    release_refresh = Queue.new
    leader = nil
    waiter = nil
    dispatch = lambda do |_request|
      issuer_attempts += 1
      if issuer_attempts == 2
        refresh_started << true
        release_refresh.pop
      end

      token_response("fake-rejected-token")
    end

    @native.stub(:execute, dispatch) do
      rejected = auth.get_token
      auth.invalidate_token(rejected)
      leader = Thread.new { auth.get_token }
      leader.report_on_exception = false
      Timeout.timeout(2) { refresh_started.pop }

      waiter = Thread.new { scoped.workload_identity_auth.get_token }
      waiter.report_on_exception = false
      Timeout.timeout(2) { Thread.pass until waiter.status == "sleep" }
      release_refresh << true

      leader_error = assert_raises(OpenAI::Errors::AuthenticationError) { leader.value }
      waiter_error = assert_raises(OpenAI::Errors::AuthenticationError) { waiter.value }
      assert_same(leader_error, waiter_error)
    end

    assert_equal(4, issuer_attempts)

  ensure
    release_refresh&.push(true) if leader&.alive?
    leader&.kill&.join if leader&.alive?
    waiter&.kill&.join if waiter&.alive?
  end

  def test_late_scoped_client_rejections_cannot_invalidate_a_newer_bearer
    identity = OpenAI::Auth::X509WorkloadIdentity.new(**@identity_options, http_client: @native)
    original = OpenAI::Client.new(api_key: nil, workload_identity: identity, max_retries: 0)
    scoped = original.with_options(timeout: 30.0)
    issuer_attempts = 0
    api_headers = []
    late_started = Queue.new
    release_late = Queue.new
    late_request = nil
    dispatch = lambda do |request|
      if request.url.host == "mtls.auth.openai.com"
        issuer_attempts += 1
        token_response(issuer_attempts <= 2 ? "fake-rejected-token" : "fake-fresh-token")
      else
        authorization = request.headers.fetch("authorization")
        api_headers << authorization
        if request.url.path.end_with?("/late") && authorization == "Bearer fake-rejected-token"
          late_started << true
          release_late.pop
        end

        authorization == "Bearer fake-rejected-token" ? unauthorized_response : model_response
      end
    end

    @native.stub(:execute, dispatch) do
      assert_equal("fake-rejected-token", original.workload_identity_auth.get_token)
      late_request = Thread.new { scoped.models.retrieve("late") }
      late_request.report_on_exception = false
      Timeout.timeout(2) { late_started.pop }

      assert_equal("fake-model", original.models.retrieve("first").id)
      release_late << true
      assert_equal("fake-model", Timeout.timeout(2) { late_request.value }.id)
    end

    assert_equal(3, issuer_attempts)
    assert_equal(2, api_headers.count("Bearer fake-rejected-token"))
    assert_equal(2, api_headers.count("Bearer fake-fresh-token"))

  ensure
    release_late&.push(true) if late_request&.alive?
    late_request&.kill&.join if late_request&.alive?
  end

  def test_first_late_rejection_after_proactive_rotation_stays_tombstoned
    identity = OpenAI::Auth::X509WorkloadIdentity.new(**@identity_options, http_client: @native)
    client = OpenAI::Client.new(api_key: nil, workload_identity: identity)
    auth = client.workload_identity_auth
    clock = {now: 100.0}
    issued = [
      {id: "fake-first-token", expires_in: 120},
      {id: "fake-rotated-token", expires_in: 10},
      {id: "fake-first-token", expires_in: 120},
      {id: "fake-fresh-token", expires_in: 120}
    ]
    fetch = lambda do |deadline:|
      assert_nil(deadline)
      issued.shift
    end

    OpenAI::Internal::Util.stub(:monotonic_secs, -> { clock.fetch(:now) }) do
      auth.stub(:fetch_token_from_exchange, fetch) do
        assert_equal("fake-first-token", auth.get_token)
        clock[:now] = 161.0
        assert_equal("fake-rotated-token", auth.get_token)

        auth.invalidate_token("fake-first-token")
        assert_equal("fake-rotated-token", auth.get_token)

        clock[:now] = 167.0
        assert_equal("fake-fresh-token", auth.get_token)
      end
    end

    assert_empty(issued)
  end

  def test_scoped_regional_copies_preserve_the_same_token_cache
    identity = OpenAI::Auth::X509WorkloadIdentity.new(
      **@identity_options,
      http_client: @native,
      api_origin: "https://mtls-eu.api.openai.com"
    )
    original = OpenAI::Client.new(api_key: nil, workload_identity: identity, data_residency: :eu)

    copied = original.with_options(data_residency: :eu, timeout: 30.0)

    assert_same(original.requester, copied.requester)
    assert_same(original.workload_identity_auth, copied.workload_identity_auth)
  end

  def test_changing_identity_or_transport_never_shares_a_token_cache
    identity = OpenAI::Auth::X509WorkloadIdentity.new(**@identity_options)
    transport = OpenAI::Auth::X509Transport.new(http_client: @native, certificate_identity: :static)
    original = OpenAI::Client.new(api_key: nil, workload_identity: identity, http_client: transport)
    other_identity = OpenAI::Auth::X509WorkloadIdentity.new(
      identity_provider_id: "idp_other",
      service_account_id: "svc_acct_other"
    )
    other_transport = OpenAI::Auth::X509Transport.new(http_client: @native, certificate_identity: :static)

    refute_same(
      original.workload_identity_auth,
      original.with_options(workload_identity: other_identity).workload_identity_auth
    )
    refute_same(
      original.workload_identity_auth,
      original.with_options(http_client: other_transport).workload_identity_auth
    )
  end

  def test_authenticator_adoption_rejects_different_identity_and_transport
    identity = OpenAI::Auth::X509WorkloadIdentity.new(**@identity_options, http_client: @native)
    original = OpenAI::Client.new(api_key: nil, workload_identity: identity)
    other_native = OpenAI::NetHTTPClient.new
    other_identity = OpenAI::Auth::X509WorkloadIdentity.new(
      identity_provider_id: "idp_other",
      service_account_id: "svc_acct_other",
      http_client: other_native
    )
    other = OpenAI::Client.new(api_key: nil, workload_identity: other_identity)
    original_authenticator = original.workload_identity_auth

    error = assert_raises(ArgumentError) do
      original.adopt_workload_identity_auth!(other.workload_identity_auth)
    end

    assert_match(/identity and attested transport/, error.message)
    assert_same(original_authenticator, original.workload_identity_auth)

    same_identity = OpenAI::Auth::X509WorkloadIdentity.new(**@identity_options)
    first_transport = OpenAI::Auth::X509Transport.new(http_client: @native, certificate_identity: :static)
    second_transport = OpenAI::Auth::X509Transport.new(http_client: @native, certificate_identity: :static)
    first = OpenAI::Client.new(api_key: nil, workload_identity: same_identity, http_client: first_transport)
    second = OpenAI::Client.new(api_key: nil, workload_identity: same_identity, http_client: second_transport)

    assert_raises(ArgumentError) { first.adopt_workload_identity_auth!(second.workload_identity_auth) }
  ensure
    other_native&.close
  end

  def test_with_options_adopts_a_configured_identity_and_its_transport
    client = OpenAI::Client.new(api_key: nil, admin_api_key: "fake-admin-key")
    identity = OpenAI::Auth::X509WorkloadIdentity.new(**@identity_options, http_client: @native)

    adopted = client.with_options(workload_identity: identity)

    assert_same(identity.transport, adopted.requester)
    assert_equal("https://mtls.api.openai.com/v1", adopted.base_url.to_s)
    assert_raises(ArgumentError) do
      client.with_options(workload_identity: identity, http_client: @native)
    end
  end

  def test_with_options_rotates_configured_identity_and_regional_transport
    identity = OpenAI::Auth::X509WorkloadIdentity.new(**@identity_options, http_client: @native)
    original = OpenAI::Client.new(api_key: nil, workload_identity: identity)
    other_native = OpenAI::NetHTTPClient.new
    replacement = OpenAI::Auth::X509WorkloadIdentity.new(
      identity_provider_id: "idp_rotated",
      service_account_id: "svc_acct_rotated",
      http_client: other_native,
      api_origin: "https://mtls-eu.api.openai.com"
    )

    rotated = original.with_options(workload_identity: replacement)

    assert_same(replacement.transport, rotated.requester)
    assert_equal("https://mtls-eu.api.openai.com/v1", rotated.base_url.to_s)
    refute_same(original.workload_identity_auth, rotated.workload_identity_auth)
    assert_same(identity.transport, original.requester)
  ensure
    other_native&.close
  end

  def test_issuer_exchange_honors_configured_and_disabled_request_timeouts
    [nil, 30.0, 120.0].each do |timeout|
      identity = OpenAI::Auth::X509WorkloadIdentity.new(**@identity_options, http_client: @native)
      client = OpenAI::Client.new(api_key: nil, workload_identity: identity, timeout: timeout)
      issuer_request = nil
      dispatch = lambda do |request|
        if request.url.host == "mtls.auth.openai.com"
          issuer_request = request
          token_response
        else
          model_response
        end
      end

      @native.stub(:execute, dispatch) { client.models.retrieve("fake-model") }

      if timeout.nil?
        assert_nil(issuer_request.timeout)
      else
        assert_operator(issuer_request.timeout, :>, timeout - 1)
        assert_operator(issuer_request.timeout, :<=, timeout)
      end
    end
  end

  def test_per_request_timeout_overrides_the_issuer_exchange_deadline
    identity = OpenAI::Auth::X509WorkloadIdentity.new(**@identity_options, http_client: @native)
    client = OpenAI::Client.new(api_key: nil, workload_identity: identity, timeout: 120.0)
    issuer_request = nil
    dispatch = lambda do |request|
      if request.url.host == "mtls.auth.openai.com"
        issuer_request = request
        token_response
      else
        model_response
      end
    end

    @native.stub(:execute, dispatch) do
      client.models.retrieve("fake-model", request_options: {timeout: 30.0})
    end

    assert_operator(issuer_request.timeout, :>, 29.0)
    assert_operator(issuer_request.timeout, :<=, 30.0)
  end

  def test_api_retry_backoff_never_sleeps_past_the_original_deadline
    identity = OpenAI::Auth::X509WorkloadIdentity.new(**@identity_options, http_client: @native)
    retry_events = []
    client = OpenAI::Client.new(
      api_key: nil,
      workload_identity: identity,
      timeout: 0.05,
      max_retries: 1,
      on_retry: -> (event) { retry_events << event }
    )
    api_attempts = 0
    dispatch = lambda do |request|
      if request.url.host == "mtls.auth.openai.com"
        token_response
      else
        api_attempts += 1
        OpenAI::HTTPClient::Response.new(
          status: 429,
          headers: {"content-type" => "application/json", "retry-after" => "1", "x-request-id" => "req_429"},
          body: "{\"error\":{\"code\":\"rate_limit_exceeded\"}}"
        )
      end
    end

    delays = []
    Thread.current.thread_variable_set(:mock_sleep, delays)

    error = @native.stub(:execute, dispatch) do
      assert_raises(OpenAI::Errors::RateLimitError) { client.models.retrieve("fake-model") }
    end

    assert_equal(1, api_attempts)
    assert_empty(delays)
    assert_empty(retry_events)
    assert_equal([429, "rate_limit_exceeded", "req_429"], [error.status, error.code, error.request_id])
    assert_equal("https://mtls.api.openai.com/v1/models/fake-model", error.url.to_s)
    assert_nil(error.cause)
  ensure
    Thread.current.thread_variable_set(:mock_sleep, nil)
  end

  def test_shared_timeout_distinguishes_omitted_and_explicit_limits_on_a_copy
    [:default, :client, :request, :deadline, :cap, :late_callback].each do |mode|
      clock = api_calls = 0
      events = []
      waits = []
      identity = OpenAI::Auth::X509WorkloadIdentity.new(**@identity_options, http_client: @native)
      client = OpenAI::Client
        .new(
          api_key: nil,
          workload_identity: identity,
          on_retry: lambda do |event|
            events << [event.server_delay, event.delay]
            clock = 593 if mode == :late_callback
          end
        )
        .with_options
      client = client.with_options(timeout: 600) if mode == :client
      client = client.with_options(max_retry_delay: 8) if mode == :cap
      assert_equal(600, client.timeout)
      dispatch = lambda do |request|
        next token_response if request.url.host == "mtls.auth.openai.com"

        api_calls += 1
        next model_response if api_calls > 1

        OpenAI::HTTPClient::Response.new(
          status: 429,
          headers: {"content-type" => "application/json", "retry-after" => "601", "x-request-id" => "req_429"},
          body: JSON.generate(error: {code: "flex_unavailable"})
        )
      end

      OpenAI::Internal::Util.stub(:monotonic_secs, -> { clock }) do
        @native.stub(:execute, dispatch) do
          client.stub(
            :sleep,
            -> (seconds) {
              waits << seconds
              clock += seconds
            }
          ) do
            options = mode == :request ? {timeout: 600} : {}
            options[:retry_deadline] = Time.now + 720 if mode == :deadline
            request = -> { client.models.retrieve("fake-model", request_options: options) }
            if mode == :default
              assert_equal("fake-model", request.call.id)
            else
              error = assert_raises(OpenAI::Errors::RateLimitError) { request.call }
              assert_equal([429, "flex_unavailable", "req_429"], [error.status, error.code, error.request_id])
            end
          end
        end
      end

      assert_equal([:default, :late_callback].include?(mode) ? [[601, 8]] : [], events)
      assert_equal(mode == :default ? [8] : [], waits)
      assert_equal(mode == :default ? 2 : 1, api_calls)
    end
  end

  def test_initial_issuer_429_obeys_the_retry_deadline_without_counting_an_api_send
    inherited = [:default, :default_late_callback, :default_late_wake]
    explicit = [:short, :timeout, :cap, :stop, :pause, :late_callback, :late_wake, :cancel, :late_token, :ample]
    (explicit + inherited).each do |mode|
      identity = OpenAI::Auth::X509WorkloadIdentity.new(**@identity_options, http_client: @native)
      clock = issuer_calls = api_calls = closes = 0
      retries = []
      finished = []
      client = OpenAI::Client.new(
        api_key: nil,
        workload_identity: identity,
        on_retry: lambda do |event|
          retries << [event.reason, event.server_delay, event.delay, event.attempts_sent]
          clock = 31 if mode == :late_callback
          clock += 2 if mode == :default_late_callback
          raise Interrupt if mode == :cancel
        end,
        on_call_finished: -> (event) { finished << event }
      )
      client = client.with_options(max_retry_delay: 8) if mode == :cap
      if mode == :pause
        # The first check passes. The shared clock then advances before the
        # SDK schedules the wait, leaving 89.99 seconds for a 90-second hint.
        client.define_singleton_method(:admitted_retry_delay) do |*args|
          super(*args).tap { clock = 0.060 }
        end
      end

      dispatch = lambda do |request|
        if request.url.host == "mtls.auth.openai.com"
          issuer_calls += 1
          if issuer_calls == 1
            # The inherited timeout leaves 9 seconds for the capped 8-second wait.
            clock = 591 if inherited.include?(mode)
            headers = {"retry-after" => "90", "x-request-id" => "issuer_429"}
            headers["x-should-retry"] = "false" if mode == :stop
            body = Enumerator.new do |chunks|
              chunks << JSON.generate(error: "private issuer error")
              raise OpenAI::Errors::APITimeoutError.new(url: request.url)
            end

            body.define_singleton_method(:close) { closes += 1 }
            next OpenAI::HTTPClient::Response.new(status: 429, headers:, body:)
          end

          clock = 121 if mode == :late_token
          token_response
        else
          api_calls += 1
          model_response
        end
      end

      waits = []
      sleep = lambda do |seconds|
        waits << seconds
        clock = mode == :late_wake ? 121 : clock + seconds
        clock = 601 if mode == :default_late_wake
      end

      recovered = [:default, :ample, :late_token].include?(mode)
      OpenAI::Internal::Util.stub(:monotonic_secs, -> { clock }) do
        @native.stub(:execute, dispatch) do
          client.stub(:sleep, sleep) do
            options = inherited.include?(mode) ? {} : {retry_deadline: Time.now + (mode == :short ? 5 : 120)}
            options[:timeout] = 90.05 if mode == :pause
            options = {timeout: 10} if mode == :timeout
            request = -> { client.models.retrieve("fake-model", request_options: options) }
            if recovered
              assert_equal("fake-model", request.call.id)
              assert_equal([:success], finished.map(&:stop_reason))
            elsif mode == :cancel
              assert_raises(Interrupt) { request.call }
              assert_equal([:cancelled], finished.map(&:stop_reason))
            else
              error = assert_raises(OpenAI::Errors::APIError) { request.call }
              assert_equal([429, "issuer_429", nil], [error.status, error.request_id, error.body])
              refute_includes(error.message, "private issuer error")
              assert_equal([mode == :stop ? :non_retryable : :retry_delay_exceeded], finished.map(&:stop_reason))
            end
          end
        end
      end

      planned = inherited.include?(mode) ? 8 : 90
      assert_equal(1, closes)
      assert_equal([:short, :timeout, :cap, :stop].include?(mode) ? [] : [[:authentication, 90, planned, 0]], retries)
      assert_equal(recovered || [:late_wake, :default_late_wake].include?(mode) ? [planned] : [], waits)
      assert_equal(recovered ? [2, 1] : [1, 0], [issuer_calls, api_calls])
      assert_equal([api_calls], finished.map(&:attempts_sent))
      assert_equal([recovered ? 200 : nil], finished.map(&:status))
      assert_equal([nil], finished.map(&:request_id))
    end
  end

  def test_an_issuer_429_keeps_its_deadline_through_later_exchange_failures
    cases = {
      slow_response: [1],
      slow_callback: [1],
      slow_wake: [1, 8],
      cancel: [1],
      connection: [1],
      unsafe: [1],
      renewal: [1, 1],
      on_time: [1, 8],
      ample: [1, 8],
      default: [1, 8],
      only_503: [1, 8]
    }
    cases.each do |mode, expected_waits|
      clock = exchanges = sends = 0
      waits = []
      finished = []
      renew = mode == :renewal
      success = [:on_time, :ample, :default, :only_503].include?(mode)
      identity = OpenAI::Auth::X509WorkloadIdentity.new(**@identity_options, http_client: @native)
      client = OpenAI::Client.new(
        api_key: nil,
        workload_identity: identity,
        max_retries: 3,
        on_retry: lambda do |event|
          next unless event.status == 503

          clock += 2 if mode == :slow_callback
          raise Interrupt if mode == :cancel
        end,
        on_call_finished: -> (event) { finished << event }
      )
      dispatch = lambda do |request|
        if request.url.host == "mtls.auth.openai.com"
          exchanges += 1
          case exchanges - (renew ? 1 : 0)
          when 1
            status = mode == :only_503 ? 503 : 429
            OpenAI::HTTPClient::Response.new(status: status, headers: {"retry-after" => "1"}, body: "{}")
          when 2
            if [:connection, :unsafe].include?(mode)
              clock = 11
              raise(
                OpenAI::Errors::APIConnectionError.new(
                  url: request.url,
                  request_may_have_been_sent: mode == :unsafe
                )
              )
            end

            clock += 2 if [:slow_response, :ample, :default, :only_503, :renewal].include?(mode)
            OpenAI::HTTPClient::Response.new(
              status: 503,
              headers: {"retry-after" => "90", "x-request-id" => "issuer_503"},
              body: "{}"
            )
          else
            token_response
          end
        else
          sends += 1
          next model_response unless renew

          OpenAI::HTTPClient::Response.new(
            status: 429,
            headers: {"retry-after" => "1", "x-request-id" => "api_429"},
            body: "{}"
          )
        end
      end

      sleep = lambda do |seconds|
        waits << seconds
        clock = renew && clock.zero? ? 121 : clock + seconds
        clock += 2 if mode == :slow_wake && seconds == 8
      end

      OpenAI::Internal::Util.stub(:monotonic_secs, -> { clock }) do
        @native.stub(:execute, dispatch) do
          client.stub(:sleep, sleep) do
            budget = (renew ? 121 : 0) + (mode == :ample ? 120 : 10)
            options = mode == :default ? {} : {retry_deadline: Time.now + budget}
            send = -> { client.models.retrieve("fake-model", request_options: options) }
            if success
              assert_equal("fake-model", send.call.id)
            elsif mode == :cancel
              assert_raises(Interrupt) { send.call }
            elsif [:connection, :unsafe].include?(mode)
              assert_raises(OpenAI::Errors::APIConnectionError) { send.call }
            else
              error = assert_raises(OpenAI::Errors::APIError) { send.call }
              assert_equal(renew ? [429, "api_429"] : [503, "issuer_503"], [error.status, error.request_id])
              assert_nil(error.body) unless renew
            end
          end
        end
      end

      stop = {cancel: :cancelled, unsafe: :unsafe_replay}.fetch(mode, success ? :success : :retry_delay_exceeded)
      assert_equal(expected_waits, waits)
      assert_equal(renew || success ? 3 : 2, exchanges)
      assert_equal(renew || success ? 1 : 0, sends)
      assert_equal([sends], finished.map(&:attempts_sent))
      assert_equal([renew ? "api_429" : nil], finished.map(&:request_id))
      assert_equal([stop], finished.map(&:stop_reason))
    end
  end

  def test_refresh_uses_the_429_deadline_only_until_api_dispatch
    issuer_hints = {
      issuer_wait: [503, "5", 125],
      issuer_limit: [429, "90", 136],
      issuer_default: [429, "9", nil],
      inherited_timeout: [429, "601", nil],
      issuer_timeout: [429, "90", nil],
      issuer_pause: [429, "5", nil],
      issuer_callback: [429, "9", nil],
      no_timeout_default: [429, "9", nil],
      no_timeout: [429, "9", nil],
      no_timeout_unread: [429, "9", nil],
      no_timeout_recovery: [429, "9", nil],
      issuer_cap: [429, "9", 136],
      issuer_recovery: [429, "9", 136]
    }
    [:timeout, *issuer_hints.keys, :after_401].each do |refresh|
      status, delay, budget = issuer_hints[refresh]
      untimed = refresh.to_s.start_with?("no_timeout")
      clipped = [:issuer_default, :inherited_timeout, :no_timeout_default].include?(refresh)
      recovered = clipped || [:issuer_recovery, :no_timeout_recovery].include?(refresh)
      identity = OpenAI::Auth::X509WorkloadIdentity.new(**@identity_options, http_client: @native)
      retries = []
      finished = []
      clock = api_calls = issuer_calls = 0
      client = OpenAI::Client.new(
        api_key: nil,
        workload_identity: identity,
        **(refresh == :inherited_timeout ? {} : {timeout: untimed ? nil : 150}),
        on_retry: lambda do |event|
          retries << event.delay
          # Leave enough time for the capped 8 seconds but less than the 9-second hint.
          clock = 141.5 if refresh == :issuer_callback && event.reason == :authentication
        end,
        on_call_finished: -> (event) { finished << event }
      )
      if [:issuer_cap, :no_timeout, :no_timeout_unread].include?(refresh)
        client = client.with_options(max_retry_delay: 8)
      end

      client = client.with_options(max_retry_delay: 9) if refresh == :no_timeout_recovery
      if refresh == :issuer_pause
        client = client.with_options(timeout: 126.05)
        client.define_singleton_method(:admitted_retry_delay) do |*args|
          super(*args).tap { |wait| clock += 0.060 if wait == 5 }
        end
      end

      dispatch = lambda do |request|
        if request.url.host == "mtls.auth.openai.com"
          issuer_calls += 1
          if issuer_calls == 2
            if status
              body = status == 429 ? Enumerator.new { flunk("read a discarded issuer body") } : "{}"
              next OpenAI::HTTPClient::Response.new(status: status, headers: {"retry-after" => delay}, body:)
            end

            clock = refresh == :timeout ? 151 : 11
          end

          token_response("token-#{issuer_calls}")
        else
          api_calls += 1
          case api_calls
          when 1
            body = if [:no_timeout_unread, :no_timeout_recovery].include?(refresh)
              Enumerator.new { flunk("read a live body without a timeout") }
            else
              JSON.generate(error: {code: "rate_limit_exceeded"})
            end

            OpenAI::HTTPClient::Response.new(
              status: 429,
              headers: {"content-type" => "application/json", "retry-after" => "1", "x-request-id" => "req_429"},
              body: body
            )
          when 2
            recovered ? model_response : unauthorized_response
          when 3
            model_response
          end
        end
      end

      OpenAI::Internal::Util.stub(:monotonic_secs, -> { clock }) do
        @native.stub(:execute, dispatch) do
          # The first token expires at 120. Either the wait outlives the token
          # or a new 401 invalidates it after the first retry was sent.
          sleep = -> (seconds) { clock = clock.zero? && refresh != :after_401 ? 121 : clock + seconds }
          client.stub(:sleep, sleep) do
            options = budget ? {retry_deadline: Time.now + budget} : {}
            options[:extra_query] = {"signature" => "synthetic"} if untimed
            if refresh != :after_401 && !recovered
              error = assert_raises(OpenAI::Errors::RateLimitError) do
                client.models.retrieve("fake-model", request_options: options)
              end

              assert_nil(error.url.query)
              code = refresh == :no_timeout_unread ? nil : "rate_limit_exceeded"
              assert_equal([429, code, "req_429"], [error.status, error.code, error.request_id])
              assert_nil(error.cause)
              assert_equal([:retry_delay_exceeded], finished.map(&:stop_reason))
              assert_equal(["req_429"], finished.map(&:request_id))
              assert_equal(1, api_calls)
            else
              options = {retry_deadline: Time.now + 10} if refresh == :after_401
              assert_equal("fake-model", client.models.retrieve("fake-model", request_options: options).id)
              assert_equal([:success], finished.map(&:outcome))
              assert_equal([200], finished.map(&:status))
              assert_equal(refresh == :after_401 ? 3 : 2, api_calls)
            end
          end
        end
      end

      assert_equal(recovered ? 3 : 2, issuer_calls)
      if recovered
        assert_equal([1.0, clipped ? 8.0 : 9.0], retries)
        assert_equal(121 + retries.last, clock)
      elsif refresh == :issuer_callback
        assert_equal([1.0, 8.0], retries)
        assert_equal(141.5, clock)
      elsif refresh == :issuer_pause
        assert_equal([1.0, 5.0], retries)
        assert_equal(121.060, clock)
      else
        assert_equal([1.0], retries)
      end

      assert_equal([api_calls], finished.map(&:attempts_sent))
    end
  end

  private def token_response(token = "fake-issued-token")
    OpenAI::HTTPClient::Response.new(
      status: 200,
      headers: {},
      body: JSON.generate(
        access_token: token,
        issued_token_type: "urn:ietf:params:oauth:token-type:access_token",
        token_type: "Bearer",
        expires_in: 120
      )
    )
  end

  private def unauthorized_response
    OpenAI::HTTPClient::Response.new(
      status: 401,
      headers: {"content-type" => "application/json"},
      body: JSON.generate(error: {message: "invalid authentication"})
    )
  end

  private def model_response
    OpenAI::HTTPClient::Response.new(
      status: 200,
      headers: {"content-type" => "application/json"},
      body: JSON.generate(id: "fake-model", created: 1, object: "model", owned_by: "openai")
    )
  end
end
