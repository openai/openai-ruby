# frozen_string_literal: true

require "async/http/server"
require "async/queue"
require "async/websocket/adapters/http"
require "async/websocket/server"
require "socket"
require "traces/backend/capture"
require "traces"

Traces.extend(Traces::Backend::Capture::Interface)
require "traces/provider/async/pool/controller"
require "traces/provider/protocol/http1"

require_relative "../test_helper"

class OpenAI::Test::RealtimeNetworkInvariantsTest < Minitest::Test
  extend Minitest::Serial

  def test_protocol_http1_traces_redact_headers_and_only_record_sdk_owned_query
    wire_headers = nil
    wire_target = nil
    Traces::Backend::Capture.spans.clear
    handler = lambda do |connection|
      connection.write(Protocol::WebSocket::TextMessage.generate(type: "session.created"))
      connection.flush
    end

    with_server(
      handler,
      wrap: lambda { |websocket|
        lambda do |request|
          wire_headers = request.headers.to_h
          wire_target = request.path
          websocket.call(request)
        end
      }
    ) do |url|
      base_url = url.dup
      base_url.scheme = "http"
      base_url.path = "/v1"
      client = OpenAI::Client.new(
        api_key: "origin-secret",
        base_url: base_url.to_s,
        default_headers: {
          "Sec-WebSocket-Extensions" => "permessage-deflate",
          "api-key" => "azure-secret",
          "PrOxY-AuThOrIzAtIoN" => "Basic proxy-secret",
          "x-observable" => "fake-opaque",
          "x-gateway-auth" => "fake-gateway",
          "x-callback-url" => "https://example.com/?sig=fake-signature"
        },
        timeout: 2
      )
      client.realtime.connect(model: "gpt-realtime-2.1") { |_connection| nil }
    end

    assert_equal("Bearer origin-secret", Array(wire_headers.fetch("authorization")).first)
    assert_equal("azure-secret", Array(wire_headers.fetch("api-key")).first)
    refute(wire_headers.key?("proxy-authorization"))
    refute(wire_headers.key?("sec-websocket-extensions"))
    traced = traced_request_headers(method: "GET")
    assert_equal("[REDACTED]", traced.fetch("authorization"))
    assert_equal("[REDACTED]", traced.fetch("api-key"))
    refute(traced.key?("proxy-authorization"))
    assert_equal("fake-opaque", Array(wire_headers.fetch("x-observable")).first)
    assert_equal("fake-gateway", Array(wire_headers.fetch("x-gateway-auth")).first)
    assert_equal("[REDACTED]", traced.fetch("x-observable"))
    assert_equal("[REDACTED]", traced.fetch("x-gateway-auth"))
    refute_includes(traced.fetch("x-callback-url"), "fake-signature")
    traced_target = traced_request_target(method: "GET")
    assert_instance_of(String, traced_target)
    assert_equal("/v1/realtime?model=gpt-realtime-2.1", wire_target)
    assert_equal(wire_target, traced_target)
    refute_includes(traced_target, "access_token")
    refute_includes(traced_target, "signature")
  end

  def test_generic_websocket_traces_hide_live_session_ids_and_query_credentials
    Traces::Backend::Capture.spans.clear
    wire_target = nil
    handler = -> (_connection) { nil }

    with_server(
      handler,
      wrap: lambda { |websocket|
        lambda do |request|
          wire_target = request.path
          websocket.call(request)
        end
      }
    ) do |url|
      url.path = "/v1/live/sessions/fake-session-id/sideband"
      url.query = "safe=1;access_token=fake-query-token"
      transport = OpenAI::Realtime::Transports::AsyncWebSocket.new
      transport.open(url: url, headers: {}, timeout: 2) { |_socket| nil }
    end

    assert_equal("/v1/live/sessions/fake-session-id/sideband?safe=1;access_token=fake-query-token", wire_target)
    assert_equal(
      "/v1/live/sessions/%5BREDACTED%5D/sideband?safe=1;access_token=[REDACTED]",
      traced_request_target(method: "GET")
    )
    Traces::Backend::Capture.spans.each do |span|
      refute_includes(span.attributes.to_s, "fake-query-token")
      refute_includes(span.attributes.to_s, "fake-session-id")
    end
  end

  def test_sideband_traces_redact_call_identifiers_and_credentials
    wire_headers = nil
    wire_target = nil
    Traces::Backend::Capture.spans.clear
    handler = -> (_connection) { nil }

    with_server(
      handler,
      wrap: lambda { |websocket|
        lambda do |request|
          wire_headers = request.headers.to_h
          wire_target = request.path
          websocket.call(request)
        end
      }
    ) do |url|
      client = OpenAI::Client.new(
        api_key: "origin-secret",
        base_url: "http://127.0.0.1:#{url.port}/v1",
        default_headers: {"api-key" => "azure-secret"},
        timeout: 2
      )

      client.realtime.connect_to_call(call_id: "rtc_resource_identifier") do |_connection|
        nil
      end
    end

    assert_equal("/v1/realtime?call_id=rtc_resource_identifier", wire_target)
    assert_equal(
      "/v1/realtime?call_id=[REDACTED]",
      traced_request_target(method: "GET")
    )
    assert_equal("Bearer origin-secret", Array(wire_headers.fetch("authorization")).first)
    assert_equal("azure-secret", Array(wire_headers.fetch("api-key")).first)
    traced_headers = traced_request_headers(method: "GET")
    assert_equal("[REDACTED]", traced_headers.fetch("authorization"))
    assert_equal("[REDACTED]", traced_headers.fetch("api-key"))
    Traces::Backend::Capture.spans.each do |span|
      refute_includes(span.attributes.to_s, "rtc_resource_identifier")
      refute_includes(span.attributes.to_s, "origin-secret")
      refute_includes(span.attributes.to_s, "azure-secret")
    end
  end

  def test_binary_encoded_json_is_sent_as_a_text_frame
    message_class = nil
    handler = lambda do |connection|
      message = connection.read
      message_class = message.class
    end

    with_server(handler) do |url|
      transport = OpenAI::Realtime::Transports::AsyncWebSocket.new
      socket = nil
      transport.open(url: url, headers: {}, timeout: 2) do |opened|
        socket = opened
        connection = OpenAI::Realtime::Connection.new(socket: socket, url: url)
        connection.send_raw(JSON.generate(type: "session.update").b)
      end
    end

    assert_equal(Protocol::WebSocket::TextMessage, message_class)
  end

  def test_sideband_traces_redact_encoded_and_repeated_call_identifier_keys
    handler = -> (_connection) { nil }

    with_server(handler) do |url|
      transport = OpenAI::Realtime::Transports::AsyncWebSocket.new
      queries = {
        "call%5Fid=rtc_encoded_identifier" => "call%5Fid=[REDACTED]",
        "call_id=rtc_first_identifier&call_id=rtc_second_identifier" => "call_id=[REDACTED]&call_id=[REDACTED]"
      }

      queries.each do |wire_query, trace_query|
        Traces::Backend::Capture.spans.clear
        target = url.dup
        target.query = wire_query

        transport.open(url: target, headers: {}, timeout: 2) { |_socket| nil }

        assert_equal("/v1/realtime?#{trace_query}", traced_request_target(method: "GET"))
        Traces::Backend::Capture.spans.each do |span|
          refute_includes(span.attributes.to_s, "rtc_encoded_identifier")
          refute_includes(span.attributes.to_s, "rtc_first_identifier")
          refute_includes(span.attributes.to_s, "rtc_second_identifier")
        end
      end
    end
  end

  def test_transport_normalizes_empty_paths_for_standard_and_sideband_connections
    request_targets = []
    handler = -> (_connection) { nil }

    with_server(
      handler,
      wrap: lambda { |websocket|
        lambda do |request|
          request_targets << request.path
          websocket.call(request)
        end
      }
    ) do |url|
      transport = OpenAI::Realtime::Transports::AsyncWebSocket.new

      ["model=gpt-realtime", "call_id=rtc_example"].each do |query|
        target = url.dup
        target.path = ""
        target.query = query
        transport.open(url: target, headers: {}, timeout: 2) { |_socket| nil }
      end
    end

    assert_equal(["/?model=gpt-realtime", "/?call_id=rtc_example"], request_targets)
  end

  def test_ipv6_websocket_handshake_uses_a_bracketed_authority
    authority = nil
    handler = -> (_connection) { nil }
    port = available_port("::1")
    endpoint = Async::HTTP::Endpoint.parse("http://[::1]:#{port}")
    server = nil

    Sync do |task|
      fallback = -> (_request) { Protocol::HTTP::Response[404, {}, []] }
      websocket = Async::WebSocket::Server.new(fallback, &handler)
      app = lambda do |request|
        authority = request.authority
        websocket.call(request)
      end

      server = Async::HTTP::Server.new(app, endpoint)
      server_task = task.async { server.run.wait }
      client = OpenAI::Client.new(
        api_key: "test-key",
        base_url: "http://[::1]:#{port}/v1",
        timeout: 2
      )

      client.realtime.connect(model: "gpt-realtime-2.1") { |_connection| nil }
      assert_equal("[::1]:#{port}", authority)
    ensure
      server_task&.stop
    end

  rescue SocketError, Errno::EADDRNOTAVAIL
    skip("IPv6 loopback is unavailable")
  end

  def test_http_proxy_uses_connect_and_isolates_proxy_and_origin_credentials
    Traces::Backend::Capture.spans.clear
    origin_headers = nil
    connect_request = nil
    handler = lambda do |connection|
      connection.write(Protocol::WebSocket::TextMessage.generate(type: "session.created"))
      connection.flush
    end

    with_server(
      handler,
      wrap: lambda { |websocket|
        lambda do |request|
          origin_headers = request.headers.to_h
          websocket.call(request)
        end
      }
    ) do |target_url|
      proxy = TCPServer.new("127.0.0.1", 0)
      proxy_thread = Thread.new do
        downstream = proxy.accept
        connect_request = read_http_headers(downstream)
        upstream = TCPSocket.new("127.0.0.1", target_url.port)
        downstream.write("HTTP/1.1 200 Connection Established\r\n\r\n")
        relay(downstream, upstream)
      ensure
        downstream&.close
        upstream&.close
      end

      env = {
        "http_proxy" => "http://proxy-user:proxy-pass@127.0.0.1:#{proxy.local_address.ip_port}",
        "HTTP_PROXY" => nil,
        "no_proxy" => "",
        "NO_PROXY" => ""
      }
      with_env(env) do
        url = target_url.dup
        url.host = "realtime-proxy-test.invalid"
        transport = OpenAI::Realtime::Transports::AsyncWebSocket.new
        transport.open(
          url: url,
          headers: {"authorization" => "Bearer origin-secret"},
          timeout: 2
        ) { |socket| socket.read }
      end

      proxy_thread.join(2)
      refute_predicate(proxy_thread, :alive?)
      assert_match(%r{\ACONNECT realtime-proxy-test\.invalid:\d+ HTTP/1\.1\r\n}, connect_request)
      assert_includes(connect_request.downcase, "proxy-authorization: basic ")
      refute_includes(connect_request.downcase, "authorization: bearer origin-secret")
      assert_equal("Bearer origin-secret", origin_headers.fetch("authorization"))
      refute(origin_headers.key?("proxy-authorization"))
      assert_equal(
        "[REDACTED]",
        traced_request_headers(method: "CONNECT").fetch("proxy-authorization")
      )
      assert_equal("[REDACTED]", traced_request_headers(method: "GET").fetch("authorization"))
    ensure
      proxy&.close
      proxy_thread&.kill
      proxy_thread&.join
    end
  end

  def test_no_proxy_bypasses_the_configured_proxy
    handler = lambda do |connection|
      connection.write(Protocol::WebSocket::TextMessage.generate(type: "session.created"))
      connection.flush
    end

    with_server(handler) do |url|
      with_env(
        "http_proxy" => "http://127.0.0.1:1",
        "HTTP_PROXY" => nil,
        "no_proxy" => "127.0.0.1",
        "NO_PROXY" => nil
      ) do
        transport = OpenAI::Realtime::Transports::AsyncWebSocket.new
        message = transport.open(url: url, headers: {}, timeout: 2, &:read)
        assert_equal("{\"type\":\"session.created\"}", message.to_str)
      end
    end
  end

  def test_translation_proxy_uses_default_ports_when_the_sdk_request_did_not_supply_one
    [["https", 443], ["http", 80]].each do |scheme, expected_port|
      proxy = TCPServer.new("127.0.0.1", 0)
      request = Queue.new
      proxy_thread = Thread.new do
        downstream = proxy.accept
        request << read_http_headers(downstream)
        downstream.write("HTTP/1.1 407 Proxy Authentication Required\r\nContent-Length: 0\r\n\r\n")
      ensure
        downstream&.close
      end

      url = "http://proxy-user:proxy-pass@127.0.0.1:#{proxy.local_address.ip_port}"
      with_env(
        "http_proxy" => url,
        "https_proxy" => url,
        "HTTP_PROXY" => nil,
        "HTTPS_PROXY" => nil,
        "no_proxy" => "",
        "NO_PROXY" => ""
      ) do
        client = OpenAI::Client.new(
          api_key: "origin-secret",
          base_url: "#{scheme}://realtime-proxy-test.invalid/v1",
          timeout: 2,
          max_retries: 0
        )
        assert_raises(OpenAI::Errors::TranslationConnectionError) do
          client.realtime.connect_translation(model: "gpt-realtime-translate") { flunk("Proxy rejected the tunnel") }
        end
      end

      connect = request.pop(timeout: 1)
      refute_nil(connect)
      assert_match(%r{\ACONNECT realtime-proxy-test\.invalid:#{expected_port} HTTP/1\.1\r\n}, connect)
      assert_includes(connect.downcase, "proxy-authorization: basic ")
      refute_includes(connect, "origin-secret")
    ensure
      proxy_thread&.kill
      proxy_thread&.join
      proxy&.close
    end
  end

  def test_sideband_proxy_keeps_call_ids_and_both_credentials_out_of_traces
    Traces::Backend::Capture.spans.clear
    wire_target = nil
    handler = -> (_connection) { nil }

    with_server(
      handler,
      wrap: lambda { |websocket|
        lambda do |request|
          wire_target = request.path
          websocket.call(request)
        end
      }
    ) do |target_url|
      proxy = TCPServer.new("127.0.0.1", 0)
      proxy_thread = Thread.new do
        downstream = proxy.accept
        read_http_headers(downstream)
        upstream = TCPSocket.new("127.0.0.1", target_url.port)
        downstream.write("HTTP/1.1 200 Connection Established\r\n\r\n")
        relay(downstream, upstream)
      ensure
        downstream&.close
        upstream&.close
      end

      with_env(
        "http_proxy" => "http://proxy-user:proxy-pass@127.0.0.1:#{proxy.local_address.ip_port}",
        "HTTP_PROXY" => nil,
        "no_proxy" => "",
        "NO_PROXY" => ""
      ) do
        client = OpenAI::Client.new(
          api_key: "origin-secret",
          base_url: "http://realtime-proxy-test.invalid:#{target_url.port}/v1",
          timeout: 2
        )

        client.realtime.connect_to_call(call_id: "rtc_proxied_identifier") do |_connection|
          nil
        end
      end

      proxy_thread.join(2)
      refute_predicate(proxy_thread, :alive?)
      assert_equal("/v1/realtime?call_id=rtc_proxied_identifier", wire_target)
      assert_equal("/v1/realtime?call_id=[REDACTED]", traced_request_target(method: "GET"))
      assert_equal("[REDACTED]", traced_request_headers(method: "GET").fetch("authorization"))
      assert_equal(
        "[REDACTED]",
        traced_request_headers(method: "CONNECT").fetch("proxy-authorization")
      )

      Traces::Backend::Capture.spans.each do |span|
        refute_includes(span.attributes.to_s, "rtc_proxied_identifier")
        refute_includes(span.attributes.to_s, "origin-secret")
        refute_includes(span.attributes.to_s, "proxy-pass")
      end

    ensure
      proxy&.close
      proxy_thread&.kill
      proxy_thread&.join
    end
  end

  def test_abort_interrupts_a_writer_even_if_close_does_not_wake_the_scheduler
    Sync do |task|
      blocked = Async::Queue.new
      framer = Object.new
      def framer.abort = nil
      connection = Object.new
      connection.define_singleton_method(:framer) { framer }
      connection.define_singleton_method(:write) { |_message| nil }
      flushed = false
      connection.define_singleton_method(:flush) do
        blocked.dequeue if flushed
        flushed = true
      end

      socket = OpenAI::Realtime::Transports::AsyncWebSocket::Socket.new(connection, url: URI("ws://localhost"))
      previous = task.async do
        socket.write("already sent")
        blocked.dequeue
      end

      writer = task.async do
        socket.write("test")
      rescue OpenAI::Errors::RealtimeConnectionError
        :interrupted
      end

      refute_predicate(writer, :finished?)
      socket.abort
      assert_predicate(writer, :finished?)
      assert_equal(:interrupted, writer.wait)
      refute_predicate(previous, :finished?)
      blocked.enqueue(:resumed)
      assert_equal(:resumed, previous.wait)
    ensure
      previous&.stop
      writer&.stop
    end
  end

  def test_exceptional_cleanup_hard_closes_a_congested_websocket
    release = Async::Queue.new
    handler = -> (_connection) { release.dequeue }
    writer = nil

    with_server(handler) do |url|
      client = OpenAI::Client.new(
        api_key: "test-key",
        base_url: "http://127.0.0.1:#{url.port}/v1",
        timeout: 2
      )

      error = assert_raises(RuntimeError) do
        Async::Task.current.with_timeout(1) do
          client.realtime.connect(model: "gpt-realtime-2.1") do |connection|
            writer = Async::Task.current.async do
              connection.send_raw("x" * (16 * 1_024 * 1_024))
            rescue Async::Stop, OpenAI::Errors::RealtimeConnectionError
              nil
            end

            sleep(0.05)
            raise "application failed"
          end
        end
      end

      assert_equal("application failed", error.message)
      assert_predicate(writer, :finished?)
      release.enqueue(true)
    end

  ensure
    release&.enqueue(true)
  end

  def test_workload_identity_retries_one_real_upgrade_after_a_401
    attempts = []
    deadlines = []
    invalidations = 0
    tokens = ["stale-token", "fresh-token"]
    handler = -> (_connection) { nil }

    with_server(
      handler,
      wrap: lambda { |websocket|
        lambda do |request|
          attempts << request.headers["authorization"]
          if attempts.one?
            Protocol::HTTP::Response[401, {"content-type" => "text/plain"}, ["expired"]]
          else
            websocket.call(request)
          end
        end
      }
    ) do |url|
      client = workload_identity_client(url)
      get_token = lambda do |deadline:|
        deadlines << deadline
        tokens.shift
      end

      client.workload_identity_auth.stub(:get_token, get_token) do
        client.workload_identity_auth.stub(:invalidate_token, -> { invalidations += 1 }) do
          client.realtime.connect(model: "gpt-realtime-2.1") { |_connection| nil }
        end
      end
    end

    assert_equal(["Bearer stale-token", "Bearer fresh-token"], attempts)
    assert_equal(1, deadlines.uniq.length)
    assert_equal(1, invalidations)
  end

  private def with_server(handler, wrap: nil)
    port = available_port("127.0.0.1")
    endpoint = Async::HTTP::Endpoint.parse("http://127.0.0.1:#{port}")
    server = nil
    Sync do |task|
      fallback = -> (_request) { Protocol::HTTP::Response[404, {}, []] }
      websocket = Async::WebSocket::Server.new(fallback, &handler)
      app = wrap ? wrap.call(websocket) : websocket
      server = Async::HTTP::Server.new(app, endpoint)
      server_task = task.async { server.run.wait }
      yield(URI("ws://127.0.0.1:#{port}/v1/realtime"))
    ensure
      server_task&.stop
    end
  end

  private def workload_identity_client(url)
    provider = OpenAI::Auth::SubjectTokenProviders::K8sServiceAccountTokenProvider.new(
      token_path: "/not-read-by-this-test"
    )
    config = OpenAI::Auth::WorkloadIdentity.new(
      identity_provider_id: "idp_123",
      service_account_id: "sa_123",
      provider: provider
    )
    OpenAI::Client.new(
      api_key: nil,
      workload_identity: config,
      organization: "org_123",
      base_url: "http://127.0.0.1:#{url.port}/v1",
      timeout: 2
    )
  end

  private def available_port(host)
    socket = TCPServer.new(host, 0)
    socket.local_address.ip_port
  ensure
    socket&.close
  end

  private def traced_request_headers(method:)
    traced_request(method: method).attributes.fetch(:headers)
  end

  private def traced_request_target(method:)
    traced_request(method: method).attributes.fetch(:target)
  end

  private def traced_request(method:)
    span = Traces::Backend::Capture.spans.reverse.find do |candidate|
      candidate.name == "protocol.http1.connection.write_request" &&
        candidate.attributes[:method] == method
    end

    refute_nil(span)
    span
  end

  private def read_http_headers(io)
    buffer = +""
    buffer << io.readpartial(1_024) until buffer.include?("\r\n\r\n")
    buffer
  end

  private def relay(left, right)
    threads = [
      Thread.new { IO.copy_stream(left, right) },
      Thread.new { IO.copy_stream(right, left) }
    ]
    threads.each(&:join)
  rescue IOError, SystemCallError
    nil
  ensure
    left.close unless left.closed?
    right.close unless right.closed?
  end

  private def with_env(values)
    previous = values.to_h { |name, _value| [name, ENV[name]] }
    values.each { |name, value| value.nil? ? ENV.delete(name) : ENV[name] = value }
    yield
  ensure
    previous&.each { |name, value| value.nil? ? ENV.delete(name) : ENV[name] = value }
  end
end
