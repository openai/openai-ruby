# frozen_string_literal: true

require "async/http/server"
require "async/websocket/adapters/http"
require "async/queue"
require "io/endpoint/bound_endpoint"

require_relative "../test_helper"
require_relative "../../../examples/responses/websocket_workflows"

class OpenAI::Test::ResponsesWebSocketSessionTest < Minitest::Test
  def test_preview_example_admits_an_exact_terminal_and_rejects_one_utf8_byte_less
    created = {type: "response.created", stream_id: "left", sequence_number: 0, response: {id: "resp_left"}}
    final = {
      type: "response.completed",
      stream_id: "left",
      sequence_number: 1,
      response: {
        id: "resp_left",
        status: "completed",
        output: [
          {
            type: "message",
            id: "m1",
            role: "assistant",
            status: "completed",
            content: [{type: "output_text", text: "早 🌍 é", annotations: []}]
          }
        ],
        opaque: {key: "préservé 🌍"}
      }
    }
    bytes = JSON.generate(created).bytesize + JSON.generate(final).bytesize
    assert_operator(bytes, :>, JSON.generate(created).length + JSON.generate(final).length)

    [bytes, bytes - 1].each do |budget|
      handler = lambda do |socket, _request|
        assert_equal(%w[left right], [read(socket)["stream_id"], read(socket)["stream_id"]])
        write(socket, **created)
        write(socket, type: "response.future", stream_id: "right", payload: "unrelated")
        write(socket, **final)
        terminal(socket, "right")
        assert_equal("left", read(socket)["stream_id"])
        terminal(socket, "left", id: "resp_next")
      end

      with_server(handler) do |client|
        OpenAI::Responses::Session
          .open(
            client: client,
            limits: limits,
            transport_options: {max_message_bytes: 32 * 1024}
          ) do |session|
            left = session.lane("left")
            right = session.lane("right")
            left.send_event(type: "response.create")
            right.send_event(type: "response.create")
            result = OpenAI::Examples::ResponsesWebSocketWorkflows.preview_lane(left, max_bytes: budget, seconds: 2)
            if budget == bytes
              assert_equal(:terminal, result.fetch(:outcome))
              refute(result.key?(:last_received_event))
              assert_equal(
                final,
                JSON.parse(JSON.generate(result.fetch(:terminal_event).deep_to_h), symbolize_names: true)
              )
            else
              assert_equal(:budget_exceeded, result.fetch(:outcome))
              refute(result.key?(:terminal_event))
              assert_equal(
                final,
                JSON.parse(JSON.generate(result.fetch(:last_received_event).deep_to_h), symbolize_names: true)
              )
            end

            assert_equal("unrelated", right.receive.to_h.fetch(:payload))
            assert_equal("resp_right", right.get_final_response.id)
            assert_equal("resp_left", left.get_final_response.id)
            left.send_event(type: "response.create")
            assert_equal("resp_next", left.get_final_response.id)
          end
      end
    end
  end

  def test_preview_example_charges_unknown_and_error_before_admission
    created = {type: "response.created", stream_id: "left", sequence_number: 0, response: {id: "resp_left"}}
    events = [
      {type: "response.future", stream_id: "left", opaque: "privé 🌍"},
      {
        type: "error",
        stream_id: "left",
        sequence_number: 1,
        error: {type: "invalid_request_error", code: "synthetic", message: "privé 🌍", param: nil}
      }
    ]
    events.each do |stopped|
      handler = lambda do |socket, _request|
        assert_equal("left", read(socket)["stream_id"])
        write(socket, **created)
        write(socket, **stopped)
        terminal(socket, "left") unless stopped[:type] == "error"
        assert_equal("right", read(socket)["stream_id"])
        terminal(socket, "right")
      end

      with_server(handler) do |client|
        OpenAI::Responses::Session
          .open(client: client, limits: limits, transport_options: {max_message_bytes: 32 * 1024}) do |session|
            left = session.lane("left")
            right = session.lane("right")
            left.send_event(type: "response.create")
            bytes = JSON.generate(created).bytesize + JSON.generate(stopped).bytesize - 1
            result = OpenAI::Examples::ResponsesWebSocketWorkflows.preview_lane(left, max_bytes: bytes, seconds: 2)
            assert_equal(:budget_exceeded, result.fetch(:outcome), stopped[:type])
            refute(result.key?(:terminal_event))
            last = result.fetch(:last_received_event)
            data = last.is_a?(OpenAI::Responses::UnknownServerEvent) ? last.to_h : last.deep_to_h
            assert_equal(stopped, JSON.parse(JSON.generate(data), symbolize_names: true))
            if stopped[:type] == "error"
              assert_raises(OpenAI::Responses::RequestError) { left.get_final_response }
            else
              assert_equal("resp_left", left.get_final_response.id)
            end

            right.send_event(type: "response.create")
            assert_equal("resp_right", right.get_final_response.id)
          end
      end
    end
  end

  def test_preview_example_timeout_releases_the_wait_but_does_not_close_the_source
    handler = lambda do |socket, _request|
      assert_equal("left", read(socket)["stream_id"])
      # A create on the other lane proves preview returned while this one was idle.
      assert_equal("right", read(socket)["stream_id"])
      terminal(socket, "right")
      terminal(socket, "left")
    end

    with_server(handler) do |client|
      OpenAI::Responses::Session.open(client: client, limits: limits) do |session|
        left = session.lane("left")
        right = session.lane("right")
        left.send_event(type: "response.create")
        result = OpenAI::Examples::ResponsesWebSocketWorkflows.preview_lane(left, max_bytes: 4096, seconds: 0.03)
        assert_equal({outcome: :timeout}, result)
        right.send_event(type: "response.create")
        assert_equal("resp_right", right.get_final_response.id)
        assert_equal("resp_left", left.get_final_response.id)
      end
    end
  end

  def test_preview_counts_deep_unknown_events_without_adding_a_nesting_limit
    schema = 105.times.reduce({type: "string"}) { |value, _| {nested: value} }
    future = {type: "response.future", stream_id: "left", schema: schema}
    wire = JSON.generate(future, max_nesting: false)

    [4096, wire.bytesize - 1].each do |budget|
      handler = lambda do |socket, _request|
        assert_equal("left", read(socket)["stream_id"])
        socket.write(::Protocol::WebSocket::TextMessage.new(wire))
        socket.flush
        terminal(socket, "left")
      end

      with_server(handler) do |client|
        OpenAI::Responses::Session.open(client: client, limits: limits) do |session|
          left = session.lane("left")
          left.send_event(type: "response.create")
          result = OpenAI::Examples::ResponsesWebSocketWorkflows.preview_lane(left, max_bytes: budget, seconds: 2)
          if budget == 4096
            assert_equal(:terminal, result.fetch(:outcome))
            assert_equal("resp_left", result.fetch(:terminal_event).response.id)
          else
            assert_equal(:budget_exceeded, result.fetch(:outcome))
            assert_equal(future, result.fetch(:last_received_event).to_h)
          end

          assert_equal("resp_left", left.get_final_response.id)
        end
      end
    end
  end

  def test_preview_example_does_not_reclassify_outer_cancellation
    handler = lambda do |socket, _request|
      assert_equal("left", read(socket)["stream_id"])
      assert_equal("right", read(socket)["stream_id"])
      terminal(socket, "right")
    end

    with_server(handler) do |client|
      OpenAI::Responses::Session.open(client: client, limits: limits) do |session|
        left = session.lane("left")
        right = session.lane("right")
        left.send_event(type: "response.create")
        assert_raises(Async::TimeoutError) do
          Async::Task.current.with_timeout(0.03) do
            OpenAI::Examples::ResponsesWebSocketWorkflows.preview_lane(left, max_bytes: 4096, seconds: 2)
          end
        end

        right.send_event(type: "response.create")
        assert_equal("resp_right", right.get_final_response.id)
      end
    end
  end

  def test_preview_timeout_includes_synchronous_terminal_materialization
    preview = OpenAI::Responses::IncrementalResponse.new
    def preview.terminal_event
      result = super
      # Model terminal copying that crosses the lifetime without yielding to Async.
      finish_at = Process.clock_gettime(Process::CLOCK_MONOTONIC) + 2.1
      nil while Process.clock_gettime(Process::CLOCK_MONOTONIC) < finish_at
      result
    end

    handler = lambda do |socket, _request|
      assert_equal("left", read(socket)["stream_id"])
      terminal(socket, "left")
    end

    with_server(handler) do |client|
      OpenAI::Responses::Session.open(client: client, limits: limits) do |session|
        left = session.lane("left")
        left.send_event(type: "response.create")
        result = OpenAI::Responses::IncrementalResponse.stub(:new, preview) do
          OpenAI::Examples::ResponsesWebSocketWorkflows.preview_lane(left, max_bytes: 4096, seconds: 2)
        end

        assert_equal(:timeout, result.fetch(:outcome))
        refute(result.key?(:terminal_event))
        assert_equal("resp_left", result.fetch(:last_received_event).response.id)
        assert_nil(preview.phase)
        assert_equal("resp_left", left.get_final_response.id)
      end
    end
  end

  def test_preview_example_rejects_unbounded_or_invalid_configuration
    [0, -1, 1.5, nil].each do |budget|
      assert_raises(ArgumentError) {
        OpenAI::Examples::ResponsesWebSocketWorkflows.preview_lane(nil, max_bytes: budget, seconds: 1)
      }
    end

    [0, -1, 10 ** 1000, Float::INFINITY, Float::NAN, nil].each do |seconds|
      assert_raises(ArgumentError) {
        OpenAI::Examples::ResponsesWebSocketWorkflows.preview_lane(nil, max_bytes: 4096, seconds: seconds)
      }
    end
  end

  def test_preview_example_cli_reports_only_outcome_and_never_the_terminal_contents
    handler = lambda do |socket, _request|
      request = read(socket)
      assert_equal("preview", request["stream_id"])
      write(
        socket,
        type: "response.failed",
        stream_id: "preview",
        sequence_number: 0,
        response: {id: "resp_failed", status: "failed", error: {code: "synthetic", message: "PRIVATE_EXAMPLE_🌍"}}
      )
    end

    with_server(handler) do |client|
      output = StringIO.new
      OpenAI::Examples::ResponsesWebSocketWorkflows.run(
        client: client,
        model: "example-model",
        workflow: "preview",
        timeout: 2,
        output: output
      )
      assert_equal("Responses WebSocket preview: terminal.\n", output.string)
      refute_includes(output.string, "PRIVATE_EXAMPLE")
      refute_includes(output.string, "completed")
    end
  end

  extend Minitest::Serial

  class UncertainWriteTransport
    class Socket
      def initialize(socket, fail_on_write)
        @socket = socket
        @fail_on_write = fail_on_write
        @writes = 0
      end

      def read = @socket.read
      def closed? = @socket.closed?
      def close(**options) = @socket.close(**options)
      def abort = @socket.abort

      def write(data)
        result = @socket.write(data)
        @writes += 1
        raise IOError, "Synthetic failure after an accepted write." if @writes == @fail_on_write

        result
      end
    end

    def initialize(fail_on_write: 1)
      @fail_on_write = fail_on_write
    end

    def open(**options)
      OpenAI::Responses::Transports::AsyncWebSocket.new.open(**options) do |socket|
        yield(Socket.new(socket, @fail_on_write))
      end
    end
  end

  def test_buffer_commands_and_acknowledgments_use_the_named_lane
    audio = {type: "input_audio", format: {type: "audio/wav"}}
    events = [
      [
        {type: "content_part_buffer.create", buffer_id: "b", content: audio},
        {type: "content_part_buffer.created", buffer_id: "b", content: audio, expires_at: 123}
      ],
      [
        {type: "content_part_buffer.append", buffer_id: "b", data: "AA=="},
        {type: "content_part_buffer.appended", buffer_id: "b", expires_at: 123}
      ],
      [{type: "content_part_buffer.delete", buffer_id: "b"}, {type: "content_part_buffer.deleted", buffer_id: "b"}]
    ]
    handler = lambda do |socket, _request|
      events.each do |command, ack|
        assert_equal(JSON.parse(JSON.generate(command.merge(stream_id: "voice"))), read(socket))
        write(socket, **ack, stream_id: "voice")
      end
    end

    with_server(handler) do |client|
      OpenAI::Responses::Session.open(client: client, limits: limits) do |session|
        lane = session.lane("voice")
        events.each do |command, ack|
          lane.send_event(command)
          event = lane.receive
          assert_equal(ack[:type], event.type.to_s)
          assert_equal("voice", event.stream_id)
          refute(command.key?(:stream_id))
          assert_raises(ArgumentError) { lane.send_event(command.merge(stream_id: "other")) }
        end
      end
    end
  end

  def test_buffer_error_before_response_created_keeps_the_pending_lane_reserved
    send_created = Async::Queue.new
    cases = [nil, "other", "expired"].product([true, false])
    handler = lambda do |socket, _request|
      cases.each_with_index do |(_reference, include_id), i|
        assert_equal("content_part_buffer.delete", read(socket)["type"])
        assert_equal("response.create", read(socket)["type"])
        write(
          socket,
          type: "error",
          stream_id: "voice",
          error: {
            type: "invalid_request_error",
            code: "buffer_not_found",
            message: "missing",
            param: "buffer_id",
            **(include_id ? {details: {buffer_id: "expired"}} : {})
          }
        )
        send_created.dequeue
        write(socket, type: "response.created", stream_id: "voice", sequence_number: 0, response: {id: "resp_#{i}"})
        terminal(socket, "voice", id: "resp_#{i}")
      end
    end

    with_server(handler) do |client|
      OpenAI::Responses::Session.open(client: client, limits: limits) do |session|
        lane = session.lane("voice")
        cases.each_with_index do |(reference, include_id), i|
          ref = {type: "content_part_buffer_reference", buffer_id: reference}
          input = reference ? [{role: "user", content: [ref]}] : "text"
          lane.send_event(type: "content_part_buffer.delete", buffer_id: "expired")
          lane.send_event(type: "response.create", input: input)
          error = lane.receive.error
          assert_equal("buffer_not_found", error.code)
          assert_equal("expired", error.details.buffer_id) if include_id
          assert_raises(OpenAI::Responses::SessionError) { lane.send_event(type: "response.create", input: "second") }
          send_created.enqueue(true)
          assert_equal("resp_#{i}", lane.get_final_response.id)
        end
      end
    end
  end

  def test_buffer_command_cannot_hide_a_subsequent_create_rejection
    [nil, "voice"].each { |stream_id| assert_buffer_create_rejection(stream_id) }
  end

  private def assert_buffer_create_rejection(stream_id)
    error = {
      type: "error",
      error: {type: "invalid_request_error", code: "buffer_not_found", message: "missing", param: "buffer_id"}
    }
    ack = {type: "content_part_buffer.deleted", buffer_id: "b"}
    if stream_id
      error[:stream_id] = stream_id
      ack[:stream_id] = stream_id
    end

    handler = lambda do |socket, _request|
      [ack, error].each do |reply|
        assert_equal("content_part_buffer.delete", read(socket)["type"])
        assert_equal("response.create", read(socket)["type"])
        write(socket, **reply)
        write(socket, **error)
      end
    end

    with_server(handler) do |client|
      OpenAI::Responses::Session.open(client: client, limits: limits) do |session|
        lane = stream_id ? session.lane(stream_id) : session.default
        ref = {type: "content_part_buffer_reference", buffer_id: "b"}
        [ack, error].each do |reply|
          lane.send_event(type: "content_part_buffer.delete", buffer_id: "b")
          lane.send_event(type: "response.create", input: [{role: "user", content: [ref]}])
          assert_equal(reply[:type], lane.receive.type.to_s)
          assert_raises(OpenAI::Responses::RequestError) { lane.get_final_response }
        end
      end
    end
  end

  def test_answered_steer_cannot_leave_a_phantom_buffer_command
    handler = lambda do |socket, _request|
      assert_equal("response.steer", read(socket)["type"])
      write(
        socket,
        type: "response.steer.failed",
        stream_id: "neighbor",
        sequence_number: 1,
        steer: {previous_response_id: "resp_neighbor", input: "change"},
        error: {type: "invalid_request_error", code: "invalid_input", message: "bad steer"}
      )
      assert_equal("content_part_buffer.append", read(socket)["type"])
      write(socket, type: "error", error: {type: "invalid_request_error", code: "invalid_value", message: "bad audio"})
      assert_equal("response.create", read(socket)["type"])
      write(
        socket,
        type: "error",
        error: {
          type: "invalid_request_error",
          code: "buffer_not_found",
          message: "missing",
          details: {buffer_id: "missing"}
        }
      )
      assert_equal("retry", read(socket)["input"])
      terminal(socket, nil, id: "resp_retry")
    end

    with_server(handler) do |client|
      OpenAI::Responses::Session.open(client: client, limits: limits) do |session|
        neighbor = session.lane("neighbor")
        neighbor.send_event(type: "response.steer", previous_response_id: "resp_neighbor", input: "change")
        assert_equal("response.steer.failed", neighbor.receive.type.to_s)
        lane = session.default
        lane.send_event(type: "content_part_buffer.append", buffer_id: "b", data: "AA==")
        assert_equal("invalid_value", lane.receive.error.code)
        ref = {type: "content_part_buffer_reference", buffer_id: "missing"}
        lane.send_event(type: "response.create", input: [{role: "user", content: [ref]}])
        rejection = lane.receive
        assert_equal("buffer_not_found", rejection.error.code)
        assert_same(rejection, assert_raises(OpenAI::Responses::RequestError) { lane.get_final_response }.event)
        lane.send_event(type: "response.create", input: "retry")
        assert_equal("resp_retry", lane.get_final_response.id)
      end
    end
  end

  def test_plain_rejection_releases_the_only_outstanding_steer
    handler = lambda do |socket, _request|
      assert_equal("response.steer", read(socket)["type"])
      write(
        socket,
        type: "error",
        error: {type: "invalid_request_error", code: "bad_command", param: "previous_response_id", message: "missing"}
      )
      assert_equal("response.create", read(socket)["type"])
      write(socket, type: "response.created", response: {id: "resp_active", status: "in_progress", output: []})
      assert_equal("content_part_buffer.append", read(socket)["type"])
      write(socket, type: "error", error: {type: "invalid_request_error", code: "invalid_value", message: "bad audio"})
      terminal(socket, nil, id: "resp_active")
    end

    with_server(handler) do |client|
      OpenAI::Responses::Session.open(client: client, limits: limits) do |session|
        lane = session.default
        session.lane("neighbor").send_event(type: "response.steer", previous_response_id: "missing", input: "change")
        assert_equal("previous_response_id", lane.receive.error.param)
        lane.send_event(type: "response.create", input: "next")
        assert_equal("response.created", lane.receive.type.to_s)
        lane.send_event(type: "content_part_buffer.append", buffer_id: "b", data: "AA==")
        assert_equal("invalid_value", lane.receive.error.code)
        assert_raises(OpenAI::Responses::SessionError) { lane.send_event(type: "response.create", input: "too early") }
        assert_equal("resp_active", lane.get_final_response.id)
      end
    end
  end

  def test_steer_rejection_behind_queued_completion_leaves_the_result_intact
    handler = lambda do |socket, _request|
      assert_equal("response.create", read(socket)["type"])
      assert_equal("response.steer", read(socket)["type"])
      terminal(socket, nil, id: "resp_first")
      write(
        socket,
        type: "error",
        error: {type: "invalid_request_error", code: "bad_command", param: "previous_response_id", message: "missing"}
      )
      write(socket, type: "response.future", stream_id: "neighbor", marker: "queued")
      assert_equal("response.create", read(socket)["type"])
      write(socket, type: "response.created", response: {id: "resp_next", status: "in_progress", output: []})
      assert_equal("content_part_buffer.append", read(socket)["type"])
      write(socket, type: "error", error: {type: "invalid_request_error", code: "invalid_value", message: "bad audio"})
      terminal(socket, nil, id: "resp_next")
    end

    with_server(handler) do |client|
      OpenAI::Responses::Session.open(client: client, limits: limits) do |session|
        lane = session.default
        neighbor = session.lane("neighbor")
        lane.send_event(type: "response.create", input: "first")
        neighbor.send_event(type: "response.steer", previous_response_id: "missing", input: "change")
        assert_equal("queued", neighbor.receive.to_h[:marker])
        assert_raises(OpenAI::Responses::SessionError) { lane.send_event(type: "response.create", input: "too early") }
        assert_equal("response.completed", lane.receive.type.to_s)
        assert_equal("previous_response_id", lane.receive.error.param)
        assert_equal("resp_first", lane.get_final_response.id)

        lane.send_event(type: "response.create", input: "next")
        assert_equal("response.created", lane.receive.type.to_s)
        lane.send_event(type: "content_part_buffer.append", buffer_id: "b", data: "AA==")
        assert_equal("invalid_value", lane.receive.error.code)
        assert_equal("resp_next", lane.get_final_response.id)
      end
    end
  end

  def test_queued_steer_rejection_cannot_release_a_later_create
    handler = lambda do |socket, _request|
      assert_equal("response.steer", read(socket)["type"])
      write(
        socket,
        type: "error",
        error: {type: "invalid_request_error", code: "bad_command", param: "previous_response_id", message: "missing"}
      )
      write(socket, type: "response.future", stream_id: "neighbor", marker: "queued")
      assert_equal("response.create", read(socket)["type"])
      # Hold response.created until the client has checked the reservation.
      assert_equal("content_part_buffer.append", read(socket)["type"])
      write(socket, type: "response.created", response: {id: "resp_next", status: "in_progress", output: []})
      terminal(socket, nil, id: "resp_next")
    end

    with_server(handler) do |client|
      OpenAI::Responses::Session.open(client: client, limits: limits) do |session|
        lane = session.default
        neighbor = session.lane("neighbor")
        neighbor.send_event(type: "response.steer", previous_response_id: "missing", input: "change")
        assert_equal("queued", neighbor.receive.to_h[:marker])
        lane.send_event(type: "response.create", input: "next")
        assert_equal("previous_response_id", lane.receive.error.param)
        assert_raises(OpenAI::Responses::SessionError) { lane.send_event(type: "response.create", input: "too early") }
        lane.send_event(type: "content_part_buffer.append", buffer_id: "b", data: "AA==")
        assert_equal("resp_next", lane.get_final_response.id)
      end
    end
  end

  def test_second_steer_keeps_an_idle_buffer_error_ambiguous
    assert_idle_buffer_error_with_unanswered_steer(ambiguous: true)
    assert_idle_buffer_error_with_unanswered_steer(ambiguous: true, details: "diagnostic")
  end

  def test_empty_buffer_details_keep_the_default_lane_usable_with_an_unanswered_steer
    assert_idle_buffer_error_with_unanswered_steer(ambiguous: false, details: {})
  end

  private def assert_idle_buffer_error_with_unanswered_steer(ambiguous:, **context)
    handler = lambda do |socket, _request|
      2.times { assert_equal("response.steer", read(socket)["type"]) }
      steer = {id: "s1", previous_response_id: "resp_neighbor"}
      write(socket, type: "response.steer.accepted", stream_id: "neighbor", sequence_number: 1, steer: steer)
      write(
        socket,
        type: "response.steer.failed",
        stream_id: "neighbor",
        sequence_number: 2,
        steer: steer.merge(input: "first"),
        error: {type: "invalid_request_error", code: "successor_creation_failed", message: "failed"}
      )
      assert_equal("content_part_buffer.append", read(socket)["type"])
      write(
        socket,
        type: "error",
        error: {type: "invalid_request_error", code: "invalid_value", message: "bad audio", param: nil, **context}
      )
      unless ambiguous
        assert_equal("next", read(socket)["input"])
        terminal(socket, nil, id: "resp_next")
      end
    end

    with_server(handler) do |client|
      OpenAI::Responses::Session.open(client: client, limits: limits) do |session|
        neighbor = session.lane("neighbor")
        %w[first second].each do |input|
          neighbor.send_event(type: "response.steer", previous_response_id: "resp_neighbor", input: input)
        end

        lane = session.default
        lane.send_event(type: "content_part_buffer.append", buffer_id: "b", data: "AA==")
        error = lane.receive
        assert_equal("invalid_value", error[:error][:code])
        if ambiguous
          blocked = assert_raises(OpenAI::Responses::RequestError) { lane.send_event(type: "response.create") }
          assert_same(error, blocked.event)
        else
          lane.send_event(type: "response.create", input: "next")
          assert_equal("resp_next", lane.get_final_response.id)
        end

        assert_equal("response.steer.accepted", neighbor.receive.type.to_s)
        assert_equal("response.steer.failed", neighbor.receive.type.to_s)
      end
    end
  end

  def test_empty_buffer_details_do_not_release_an_unanswered_steer
    handler = lambda do |socket, _request|
      assert_equal("response.create", read(socket)["type"])
      assert_equal("response.steer", read(socket)["type"])
      terminal(socket, "neighbor")
      write(
        socket,
        type: "error",
        error: {type: "invalid_request_error", code: "invalid_value", message: "late error", details: {}}
      )
    end

    with_server(handler) do |client|
      OpenAI::Responses::Session.open(client: client, limits: limits) do |session|
        neighbor = session.lane("neighbor")
        neighbor.send_event(type: "response.create", input: "first")
        neighbor.send_event(type: "response.steer", previous_response_id: "resp_neighbor", input: "change")
        assert_equal("resp_neighbor", neighbor.get_final_response.id)
        assert_equal("invalid_value", session.default.receive.error.code)
        assert_raises(OpenAI::Responses::SessionError) { neighbor.send_event(type: "response.create", input: "next") }
      end
    end
  end

  def test_buffer_error_during_a_response_does_not_complete_or_release_the_lane
    [{details: {buffer_id: "missing"}}, {details: {}}, {}].each do |context|
      assert_buffer_error_preserves_active_response(context)
    end

    assert_buffer_error_preserves_active_response({param: "data", code: "invalid_value", details: {expires_at: 123}})
    assert_buffer_error_preserves_active_response({param: "data", code: "invalid_value"})
    assert_buffer_error_preserves_active_response({param: nil, code: "invalid_value"})
  end

  private def assert_buffer_error_preserves_active_response(context)
    handler = lambda do |socket, _request|
      assert_equal("response.create", read(socket)["type"])
      write(socket, type: "response.created", stream_id: "voice", sequence_number: 0, response: {id: "resp_voice"})
      assert_equal("content_part_buffer.append", read(socket)["type"])
      write(
        socket,
        type: "error",
        stream_id: "voice",
        error: {
          type: "invalid_request_error",
          code: "buffer_not_found",
          message: "missing",
          param: "buffer_id",
          **context
        }.compact
      )
      terminal(socket, "voice")
    end

    with_server(handler) do |client|
      OpenAI::Responses::Session.open(client: client, limits: limits) do |session|
        lane = session.lane("voice")
        lane.send_event(type: "response.create", input: "first")
        assert_equal("response.created", lane.receive.type.to_s)
        lane.send_event(type: "content_part_buffer.append", buffer_id: "missing", data: "AA==", stream_id: "voice")
        error = lane.receive.error
        param = context.fetch(:param, "buffer_id")
        param ? assert_equal(param, error.param) : assert_nil(error.param)
        assert_equal("missing", error.details.buffer_id) if context.dig(:details, :buffer_id)
        assert_equal(123, error.details.expires_at) if context.dig(:details, :expires_at)
        assert_raises(OpenAI::Responses::SessionError) { lane.send_event(type: "response.create", input: "second") }
        assert_equal("resp_voice", lane.get_final_response.id)
      end
    end
  end

  def test_malformed_buffer_reference_is_rejected_before_reserving_or_writing_a_create
    handler = lambda do |socket, _request|
      assert_equal("first", read(socket)["input"])
      terminal(socket, "voice", id: "resp_first")
      assert_equal("retry", read(socket)["input"])
      terminal(socket, "voice", id: "resp_retry")
    end

    with_server(handler) do |client|
      OpenAI::Responses::Session.open(client: client, limits: limits) do |session|
        lane = session.lane("voice")
        lane.send_event(type: "response.create", input: "first")
        assert_equal("response.completed", lane.receive.type.to_s)
        [{}, {buffer_id: nil}, {buffer_id: ""}, {buffer_id: 42}].each do |fields|
          ref = {type: :content_part_buffer_reference, **fields}
          assert_raises(OpenAI::Errors::ResponsesClientEventError) do
            lane.send_event(type: "response.create", input: [{role: "user", content: [ref]}])
          end
        end

        assert_equal("resp_first", lane.get_final_response.id)
        lane.send_event(type: "response.create", input: "retry")
        assert_equal("resp_retry", lane.get_final_response.id)
      end
    end
  end

  def test_symbolic_buffer_id_matches_the_create_rejection_on_the_wire
    handler = lambda do |socket, _request|
      assert_equal("clip", read(socket).dig("input", 0, "content", 0, "buffer_id"))
      write(
        socket,
        type: "error",
        stream_id: "voice",
        error: {
          type: "invalid_request_error",
          code: "buffer_not_found",
          message: "missing",
          details: {buffer_id: "clip"}
        }
      )
      assert_equal("retry", read(socket)["input"])
      terminal(socket, "voice")
    end

    with_server(handler) do |client|
      OpenAI::Responses::Session.open(client: client, limits: limits) do |session|
        lane = session.lane("voice")
        ref = {type: :content_part_buffer_reference, buffer_id: :clip}
        lane.send_event(type: "response.create", input: [{role: "user", content: [ref]}])
        assert_equal("buffer_not_found", lane.receive.error.code)
        lane.send_event(type: "response.create", input: "retry")
        assert_equal("resp_voice", lane.get_final_response.id)
      end
    end
  end

  def test_buffer_failure_does_not_replace_a_create_rejection
    handler = lambda do |socket, _request|
      assert_equal("response.create", read(socket)["type"])
      assert_equal("content_part_buffer.delete", read(socket)["type"])
      %w[previous_response_id buffer_id].each do |param|
        write(
          socket,
          type: "error",
          stream_id: "voice",
          error: {type: "invalid_request_error", message: "missing", param: param}
        )
      end
    end

    with_server(handler) do |client|
      OpenAI::Responses::Session.open(client: client, limits: limits) do |session|
        lane = session.lane("voice")
        lane.send_event(type: "response.create", previous_response_id: "missing")
        lane.send_event(type: "content_part_buffer.delete", buffer_id: "missing")
        rejection = lane.receive
        assert_equal("previous_response_id", rejection.error.param)
        assert_equal("buffer_id", lane.receive.error.param)
        assert_same(rejection, assert_raises(OpenAI::Responses::RequestError) { lane.get_final_response }.event)
      end
    end
  end

  def test_unrecognized_buffer_error_details_do_not_stop_the_shared_reader
    handler = lambda do |socket, _request|
      assert_equal("voice", read(socket)["stream_id"])
      assert_equal("other", read(socket)["stream_id"])
      write(
        socket,
        type: "error",
        stream_id: "voice",
        error: {type: "invalid_request_error", message: "missing", details: "diagnostic"}
      )
      terminal(socket, "other")
    end

    with_server(handler) do |client|
      OpenAI::Responses::Session.open(client: client, limits: limits) do |session|
        lane = session.lane("voice")
        other = session.lane("other")
        lane.send_event(type: "response.create", input: "first")
        other.send_event(type: "response.create", input: "second")
        assert_raises(OpenAI::Responses::RequestError) { lane.get_final_response }
        assert_equal("resp_other", other.get_final_response.id)
      end
    end
  end

  def test_buffer_command_does_not_mask_an_earlier_create_or_sequenced_error
    [false, true].each do |accepted|
      handler = lambda do |socket, _request|
        assert_equal("response.create", read(socket)["type"])
        if accepted
          write(socket, type: "response.created", stream_id: "voice", sequence_number: 0, response: {id: "resp_voice"})
        end

        assert_equal("content_part_buffer.append", read(socket)["type"])
        write(
          socket,
          type: "error",
          stream_id: "voice",
          error: {type: "invalid_request_error", code: "invalid_value", message: "invalid request"},
          **(accepted ? {sequence_number: 1} : {})
        )
      end

      with_server(handler) do |client|
        OpenAI::Responses::Session.open(client: client, limits: limits) do |session|
          lane = session.lane("voice")
          lane.send_event(type: "response.create", input: "first")
          assert_equal("response.created", lane.receive.type.to_s) if accepted
          lane.send_event(type: "content_part_buffer.append", buffer_id: "b", data: "AA==")
          rejection = assert_raises(OpenAI::Responses::RequestError) { lane.get_final_response }
          assert_equal("invalid_value", rejection.event.error.code)
        end
      end
    end
  end

  def test_late_buffer_error_keeps_the_final_response_and_required_tool_output
    [{details: {buffer_id: "missing"}}, {}].each do |context|
      assert_late_buffer_error_keeps_final_response(context)
    end
  end

  private def assert_late_buffer_error_keeps_final_response(context)
    error = {
      type: "error",
      stream_id: "voice",
      error: {
        type: "invalid_request_error",
        code: "buffer_not_found",
        message: "missing",
        param: "buffer_id",
        **context
      }
    }
    handler = lambda do |socket, _request|
      assert_equal("response.create", read(socket)["type"])
      write(socket, type: "response.created", stream_id: "voice", sequence_number: 0, response: {id: "resp_voice"})
      assert_equal("response.steer", read(socket)["type"])
      assert_equal("content_part_buffer.append", read(socket)["type"])
      call = {type: "function_call", call_id: "call_1", name: "lookup", arguments: "{}", status: "completed"}
      write(
        socket,
        type: "response.completed",
        stream_id: "voice",
        sequence_number: 1,
        response: {id: "resp_voice", status: "completed", output: [call]}
      )
      write(socket, **error)
      assert_equal("call_1", read(socket).dig("input", 0, "call_id"))
      terminal(socket, "voice", id: "resp_next")
      assert_equal("missing", read(socket).dig("input", 0, "content", 0, "buffer_id"))
      write(socket, **error)
    end

    with_server(handler) do |client|
      OpenAI::Responses::Session.open(client: client, limits: limits) do |session|
        lane = session.lane("voice")
        lane.send_event(type: "response.create", input: "first")
        assert_equal("response.created", lane.receive.type.to_s)
        lane.send_event(type: "response.steer", previous_response_id: "resp_voice", input: "follow up")
        lane.send_event(type: "content_part_buffer.append", buffer_id: "missing", data: "AA==")
        assert_equal("response.completed", lane.receive.type.to_s)
        assert_equal("buffer_not_found", lane.receive.error.code)
        assert_equal("resp_voice", lane.get_final_response.id)

        # Pending steering admits the required tool output, but not a new turn.
        assert_raises(OpenAI::Responses::SessionError) { lane.send_event(type: "response.create", input: "other") }
        result = {type: "function_call_output", call_id: "call_1", output: "ok"}
        lane.send_event(type: "response.create", previous_response_id: "resp_voice", input: [result])
        assert_equal("resp_next", lane.get_final_response.id)

        ref = {type: "content_part_buffer_reference", buffer_id: "missing"}
        lane.send_event(type: "response.create", input: [{role: "user", content: [ref]}])
        assert_raises(OpenAI::Responses::RequestError) { lane.get_final_response }
      end
    end
  end

  def test_interleaved_lanes_continuation_and_raw_unknown_events
    handler = lambda do |socket, _request|
      first, second = [read(socket), read(socket)]
      assert_equal(%w[left right], [first["stream_id"], second["stream_id"]])
      assert_equal("resp_prior", second["previous_response_id"])
      write(socket, type: "response.future", stream_id: "right", nested: {value: 7})
      terminal(socket, "left")
      write(socket, type: "response.future", marker: "default")
      assert_equal("response.create", read(socket)["type"])
      terminal(socket, "right")
      terminal(socket, nil)
    end

    with_server(handler) do |client|
      OpenAI::Responses::Session.open(client: client, limits: limits) do |session|
        left = session.lane("left")
        right = session.lane("right")
        left.send_event(type: "response.create", input: "synthetic")
        right.send_event(type: "response.create", previous_response_id: "resp_prior")
        assert_equal({value: 7}, right.receive.to_h[:nested])
        assert_equal("resp_left", left.get_final_response.id)
        left.close
        left.close
        assert_equal("default", session.default.receive.to_h[:marker])
        session.default.send_event(type: "response.create")
        assert_equal("resp_right", right.get_final_response.id)
        assert_equal("resp_default", session.default.get_final_response.id)
      end
    end
  end

  def test_session_preserves_the_same_nested_unknown_event_as_direct_receive
    schema = 105.times.reduce({type: "string"}) { |value, _| {nested: value} }
    wire = JSON.generate({type: "response.future", schema: schema}, max_nesting: false)
    assert_operator(wire.bytesize, :<, 2_000)
    handler = lambda do |socket, _request|
      assert_equal("response.create", read(socket).fetch("type"))
      socket.write(::Protocol::WebSocket::TextMessage.new(wire))
      socket.flush
    end

    with_server(handler) do |client|
      client.responses.connect do |connection|
        connection.response.create(input: "synthetic")
        event = connection.receive
        assert_equal(schema, event.to_h.fetch(:schema))
      end

      OpenAI::Responses::Session.open(client: client, limits: limits) do |session|
        session.default.send_event(type: "response.create", input: "synthetic")
        event = session.default.receive
        assert_equal(:"response.future", event.type)
        assert_equal(schema, event.to_h.fetch(:schema))
      end
    end
  end

  def test_session_serializer_failure_wakes_all_lanes_and_rejects_later_sends
    handler = lambda do |socket, _request|
      assert_equal("response.create", read(socket).fetch("type"))
      write(socket, type: "response.future", marker: "synthetic event")
    end

    with_server(handler) do |client|
      OpenAI::Responses::Session.open(client: client, limits: limits) do |session|
        def session.generate_json(_value)
          raise SystemStackError, "synthetic private event contents"
        end

        other = session.lane("other")
        waiter = Async::Task.current.async do
          assert_raises(OpenAI::Responses::SessionError) { other.receive }
        end

        session.default.send_event(type: "response.create", input: "synthetic")
        error = assert_raises(OpenAI::Responses::SessionError) { session.default.receive }
        assert_same(error, waiter.wait)
        assert_same(
          error,
          assert_raises(OpenAI::Responses::SessionError) { other.send_event(type: "response.create") }
        )
        refute_includes(error.full_message, "synthetic private event contents")
      end
    end
  end

  def test_collection_serializer_failure_retains_the_received_event_and_reports_final_error
    handler = lambda do |socket, _request|
      assert_equal("response.create", read(socket).fetch("type"))
      write(socket, type: "response.created", sequence_number: 0, response: {id: "resp_test"})
      write(
        socket,
        type: "response.output_item.done",
        sequence_number: 1,
        output_index: 0,
        item: {type: "function_call", id: "fc_test", call_id: "call_test", name: "f", arguments: "{}"}
      )
      terminal(socket, nil)
    end

    with_server(handler) do |client|
      OpenAI::Responses::Session.open(client: client, limits: limits) do |session|
        lane = session.default
        lane.send_event(type: "response.create")
        assert_equal(:"response.created", lane.receive.type)
        collector = lane.instance_variable_get(:@accumulator)
        def collector.generate_json(_value)
          raise SystemStackError, "synthetic private event contents"
        end

        assert_equal(:"response.output_item.done", lane.receive.type)
        error = assert_raises(OpenAI::Responses::SessionError) { lane.get_final_response }
        refute_includes(error.full_message, "synthetic private event contents")
      end
    end
  end

  def test_incremental_serializer_failure_is_a_sanitized_session_error
    handler = lambda do |socket, _request|
      assert_equal("response.create", read(socket).fetch("type"))
      terminal(socket, nil)
    end

    with_server(handler) do |client|
      OpenAI::Responses::Session.open(client: client, limits: limits) do |session|
        preview = OpenAI::Responses::IncrementalResponse.new
        def preview.generate_json(_value)
          raise SystemStackError, "synthetic private event contents"
        end

        session.default.send_event(type: "response.create")
        event = session.default.receive
        error = assert_raises(OpenAI::Responses::SessionError) { preview.add(event) }
        refute_includes(error.full_message, "synthetic private event contents")
      end
    end
  end

  def test_nested_output_items_are_collected_without_mutable_event_aliases
    schema = 105.times.reduce({type: +"string"}) { |value, _| {nested: value} }
    item = {
      type: "function_call",
      id: "fc_test",
      call_id: "call_test",
      name: "f",
      arguments: "{}",
      schema: schema
    }
    wire = JSON.generate(
      {type: "response.output_item.done", sequence_number: 1, output_index: 0, item: item},
      max_nesting: false
    )
    assert_operator(wire.bytesize, :<, 2_000)
    handler = lambda do |socket, _request|
      assert_equal("response.create", read(socket).fetch("type"))
      write(socket, type: "response.created", sequence_number: 0, response: {id: "resp_test"})
      socket.write(::Protocol::WebSocket::TextMessage.new(wire))
      socket.flush
      terminal = JSON.generate(
        {
          type: "response.completed",
          sequence_number: 2,
          response: {id: "resp_test", status: "completed", schema: schema}
        },
        max_nesting: false
      )
      socket.write(::Protocol::WebSocket::TextMessage.new(terminal))
      socket.flush
    end

    with_server(handler) do |client|
      OpenAI::Responses::Session.open(client: client, limits: limits) do |session|
        lane = session.default
        lane.send_event(type: "response.create", input: "synthetic")
        assert_equal(:"response.created", lane.receive.type)
        event = lane.receive
        assert_equal(schema, event.item.to_h.fetch(:schema))
        event.item.arguments.replace("caller change")
        response = lane.get_final_response
        assert_equal("{}", response.output.first.arguments)
        assert_equal(schema, response.output.first.to_h.fetch(:schema))
        assert_equal(schema, response.to_h.fetch(:schema))
      end
    end
  end

  def test_incremental_terminal_copy_accepts_nested_data_from_direct_receive
    schema = 105.times.reduce({type: +"string"}) { |value, _| {nested: value} }
    wire = JSON.generate(
      {
        type: "response.completed",
        sequence_number: 1,
        response: {id: "resp_test", status: "completed", output: [], schema: schema}
      },
      max_nesting: false
    )
    assert_operator(wire.bytesize, :<, 2_000)
    handler = lambda do |socket, _request|
      assert_equal("response.create", read(socket).fetch("type"))
      socket.write(::Protocol::WebSocket::TextMessage.new(wire))
      socket.flush
    end

    with_server(handler) do |client|
      client.responses.connect do |connection|
        connection.response.create(input: "synthetic")
        event = connection.receive
        assert_equal(schema, event.response.to_h.fetch(:schema))
        preview = OpenAI::Responses::IncrementalResponse.new
        preview.add(event)
        assert_equal(:terminal, preview.phase)
        copy = preview.terminal_event
        assert_equal(schema, copy.response.to_h.fetch(:schema))
        copy.response.id.replace("snapshot change")
        event.response.id.replace("event change")
        assert_equal("resp_test", preview.terminal_event.response.id)
      end
    end
  end

  def test_caller_fed_preview_reset_does_not_steal_a_reader_or_replace_lane_finals
    handler = lambda do |socket, _request|
      assert_equal(%w[left right], [read(socket)["stream_id"], read(socket)["stream_id"]])
      write(socket, type: "response.created", stream_id: "left", sequence_number: 0, response: {id: "resp_left"})
      write(socket, type: "response.future", stream_id: "right", metadata: {value: "raw"})
      write(
        socket,
        type: "response.output_item.added",
        stream_id: "left",
        sequence_number: 1,
        output_index: 0,
        item: {type: "function_call", id: "fc", call_id: "call", name: "data_only", arguments: ""}
      )
      terminal(socket, "right")
      write(
        socket,
        type: "response.function_call_arguments.delta",
        stream_id: "left",
        sequence_number: 2,
        item_id: "fc",
        output_index: 0,
        delta: "{\"preview\":true}"
      )
      write(
        socket,
        type: "response.incomplete",
        stream_id: "left",
        sequence_number: 3,
        response: {id: "resp_left", status: "incomplete", incomplete_details: {reason: "max_output_tokens"}}
      )
      assert_equal("response.create", read(socket)["type"])
      terminal(socket, "left", id: "resp_reused")
    end

    with_server(handler) do |client|
      OpenAI::Responses::Session.open(client: client, limits: limits) do |session|
        left = session.lane("left")
        right = session.lane("right")
        preview = OpenAI::Responses::IncrementalResponse.new
        left.send_event(type: "response.create")
        right.send_event(type: "response.create")
        received = 3.times.map {
          event = left.receive
          preview.add(event)
          event
        }
        assert_equal({value: "raw"}, right.receive.to_h[:metadata])
        assert_equal("resp_right", right.get_final_response.id)
        assert_equal("{\"preview\":true}", preview.output.first.arguments)
        assert_equal("", received.fetch(1).item.arguments)
        preview.reset
        incomplete = left.receive
        preview.add(incomplete)
        assert_equal(incomplete.to_h, preview.terminal_event.to_h)
        assert_nil(preview.terminal_event.response.output)
        assert_nil(preview.output)
        # The existing lane collector owns its own final response and may safely
        # normalize omitted output to its done items. The optional helper does not.
        assert_empty(left.get_final_response.output)
        left.send_event(type: "response.create")
        assert_equal("resp_reused", left.get_final_response.id)
      end
    end
  end

  def test_preview_rejects_invalid_created_response_without_losing_last_valid_state
    malformed = [{}, {response: nil}, {response: 42}, {response: {id: "bad", output: "invalid"}}]
    handler = lambda do |socket, _request|
      write(
        socket,
        type: "response.created",
        sequence_number: 0,
        response: {
          id: "resp_valid",
          output: [
            {
              type: "message",
              id: "msg",
              content: [
                {type: "output_text", text: "retained", annotations: []}
              ]
            }
          ]
        }
      )
      malformed.each do |data|
        write(socket, type: "response.in_progress", sequence_number: 1, **data)
        write(socket, type: "response.created", sequence_number: 2, **data)
      end

      write(
        socket,
        type: "response.output_text.delta",
        sequence_number: 3,
        item_id: "msg",
        output_index: 0,
        content_index: 0,
        delta: " after"
      )
      terminal(socket, nil, id: "resp_valid")
    end

    with_server(handler) do |client|
      client.responses.connect do |connection|
        preview = OpenAI::Responses::IncrementalResponse.new
        preview.add(connection.receive)
        before = preview.output.map(&:to_h)
        malformed.each do |_data|
          # Malformed selected lifecycle snapshots reject before replacing the
          # last valid observations, just like a malformed created snapshot.
          in_progress = connection.receive
          assert_kind_of(OpenAI::Responses::ResponseInProgressEvent, in_progress)
          assert_raises(OpenAI::Responses::SessionError) { preview.add(in_progress) }
          assert_equal(before, preview.output.map(&:to_h))
          created = connection.receive
          assert_kind_of(OpenAI::Responses::ResponseCreatedEvent, created)
          error = assert_raises(OpenAI::Responses::SessionError) { preview.add(created) }
          assert_equal("Invalid Responses WebSocket created response.", error.message)
          assert_equal(:provisional, preview.phase)
          assert_equal(before, preview.output.map(&:to_h))
          assert_nil(preview.terminal_event)
        end

        preview.add(connection.receive)
        assert_equal("retained after", preview.output.first.content.first.text)
        preview.add(connection.receive)
        assert_equal("resp_valid", preview.terminal_event.response.id)
      end
    end
  end

  def test_preview_applies_typed_mcp_argument_progress_from_the_connection
    fixture = JSON.parse(File.read(File.join(__dir__, "fixtures/websocket_scenarios.json")), symbolize_names: true)
    item = {type: "mcp_call", id: "item", name: "data_only", arguments: "{\"seed\":", server_label: "test"}
    response = fixture.fetch(:scenarios).first.fetch(:turns).first.fetch(:frames).first.fetch(:response).merge(
      access_programs: nil,
      error: nil,
      incomplete_details: nil,
      instructions: nil,
      metadata: nil,
      temperature: nil,
      top_p: nil,
      model: "synthetic-fixture-model",
      output: [item]
    )
    handler = lambda do |socket, _request|
      write(socket, type: "response.created", sequence_number: 0, response: response)
      write(
        socket,
        type: "response.mcp_call_arguments.delta",
        sequence_number: 1,
        output_index: 0,
        item_id: "item",
        delta: "true}"
      )
      write(
        socket,
        type: "response.mcp_call_arguments.done",
        sequence_number: 2,
        output_index: 0,
        item_id: "item",
        arguments: "{\"corrected\":true}"
      )
      write(
        socket,
        type: "response.completed",
        sequence_number: 3,
        response: response.merge(status: "completed", output: [])
      )
    end

    with_server(handler) do |client|
      client.responses.connect do |connection|
        preview = OpenAI::Responses::IncrementalResponse.new
        preview.add(connection.receive)
        update = connection.receive
        assert_kind_of(OpenAI::Responses::ResponseMcpCallArgumentsDeltaEvent, update)
        preview.add(update)
        assert_equal(:provisional, preview.phase)
        assert_equal("{\"seed\":true}", preview.output.first.arguments)
        before_done = preview.output
        done = connection.receive
        assert_kind_of(OpenAI::Responses::ResponseMcpCallArgumentsDoneEvent, done)
        raw_done = done.to_h
        preview.add(done)
        assert_equal(:provisional, preview.phase)
        assert_equal("{\"corrected\":true}", preview.output.first.arguments)
        assert_equal("{\"seed\":true}", before_done.first.arguments)
        assert_equal(raw_done, done.to_h)
        assert_equal("data_only", preview.output.first.name)
        assert_equal("test", preview.output.first.server_label)
        final = connection.receive
        preview.add(final)
        assert_equal(:terminal, preview.phase)
        assert_equal(response.fetch(:id), preview.terminal_event.response.id)
        assert_equal(final.to_h, preview.terminal_event.to_h)
        assert_nil(preview.output)
      end
    end
  end

  def test_rich_output_updates_from_the_connection_preserve_raw_and_corrected_views
    frames = [
      [
        {type: "reasoning", id: "item", summary: []},
        {
          type: "response.reasoning_summary_part.added",
          summary_index: 0,
          part: {type: "summary_text", text: "new"}
        }
      ],
      [
        {
          type: "code_interpreter_call",
          id: "item",
          code: nil,
          container_id: "cn_synthetic",
          status: "in_progress",
          outputs: []
        },
        {type: "response.code_interpreter_call_code.delta", delta: "print('data only')"}
      ],
      [
        {type: "reasoning", id: "item", summary: [], content: [{type: "reasoning_text", text: ""}]},
        {type: "response.reasoning_text.done", content_index: 0, text: "corrected"}
      ],
      [
        {
          type: "shell_call",
          id: "item",
          call_id: "call_synthetic",
          action: {commands: []},
          environment: {type: "local"},
          status: "in_progress"
        },
        {type: "response.shell_call_command.added", command_index: 0, command: "data only"}
      ],
      [
        {type: "image_generation_call", id: "item", status: "generating", result: nil},
        {
          type: "response.image_generation_call.partial_image",
          partial_image_index: 0,
          partial_image_b64: "c3ludGhldGlj"
        }
      ]
    ]
    fixture = JSON.parse(File.read(File.join(__dir__, "fixtures/websocket_scenarios.json")), symbolize_names: true)
    base = fixture.fetch(:scenarios).first.fetch(:turns).first.fetch(:frames).first.fetch(:response).merge(
      model: "synthetic-fixture-model",
      access_programs: nil,
      error: nil,
      incomplete_details: nil,
      instructions: nil,
      metadata: nil,
      temperature: nil,
      top_p: nil
    )
    handler = lambda do |socket, _request|
      frames.each_with_index do |(item, update), index|
        tool = case item[:type]
        when "code_interpreter_call"
          {type: "code_interpreter", container: {type: "auto"}}
        when "shell_call"
          {type: "shell", environment: {type: "local"}}
        when "image_generation_call"
          {type: "image_generation"}
        end

        response = base.merge(id: "resp_rich_#{index}", output: [item], tools: tool ? [tool] : [])
        write(socket, type: "response.created", sequence_number: 0, response: response)
        write(socket, type: "response.in_progress", sequence_number: 1, response: response)
        write(socket, type: "response.future.delta", output_index: 0, sequence_number: 2, opaque: "available")
        identity = update[:type].start_with?("response.shell_call_command") ? {} : {item_id: item[:id]}
        write(socket, output_index: 0, sequence_number: 3, **identity, **update)
        if item[:type] == "image_generation_call"
          write(
            socket,
            type: "response.image_generation_call.completed",
            sequence_number: 4,
            output_index: 0,
            item_id: item[:id]
          )
        end

        write(
          socket,
          type: "response.incomplete",
          sequence_number: item[:type] == "image_generation_call" ? 5 : 4,
          response: response.merge(status: "incomplete", incomplete_details: {reason: "max_output_tokens"}, output: [])
        )
      end
    end

    with_server(handler) do |client|
      client.responses.connect do |connection|
        preview = OpenAI::Responses::IncrementalResponse.new
        frames.each do |_item, update|
          preview.add(connection.receive)
          initial = preview.output
          preview.add(connection.receive)
          raw_future = connection.receive
          assert_kind_of(OpenAI::Responses::UnknownServerEvent, raw_future)
          preview.add(raw_future)
          assert_equal("available", raw_future.to_h.fetch(:opaque))
          assert_equal(initial, preview.output)
          assert_equal(:provisional, preview.phase)
          event = connection.receive
          refute_kind_of(OpenAI::Responses::UnknownServerEvent, event)
          before = event.to_h
          preview.add(event)
          assert_equal(:provisional, preview.phase, update[:type])
          item = preview.output.first
          case update[:type]
          when "response.reasoning_summary_part.added"
            assert_equal("new", item.summary.first.text)
          when "response.code_interpreter_call_code.delta"
            assert_equal("print('data only')", item.code)
          when "response.reasoning_text.done"
            assert_equal("corrected", item.content.first.text)
          when "response.shell_call_command.added"
            assert_equal(["data only"], item.action.commands)
          when "response.image_generation_call.partial_image"
            assert_equal(:generating, item.status)
          end

          assert_equal(before, event.to_h)
          if update[:type] == "response.image_generation_call.partial_image"
            preview.add(connection.receive)
            assert_equal(:completed, preview.output.first.status)
            assert_equal(:generating, initial.first.status)
          end

          terminal = connection.receive
          preview.add(terminal)
          assert_equal(:terminal, preview.phase)
          assert_equal(terminal.to_h, preview.terminal_event.to_h)
          assert_nil(preview.output)
          preview.add(event)
          assert_equal(terminal.to_h, preview.terminal_event.to_h)
        end
      end
    end
  end

  def test_warmup_continuation_waits_for_fork_readiness_before_advancing_source
    handler = lambda do |socket, _request|
      warmup = read(socket)
      assert_equal("response.create", warmup["type"])
      assert_equal(false, warmup["generate"])
      refute(warmup.key?("previous_response_id"))
      terminal(socket, nil, id: "resp_warm")
      continuation = read(socket)
      assert_equal("resp_warm", continuation["previous_response_id"])
      assert_equal("Continue", continuation["input"])
      refute(continuation.key?("generate"))
      terminal(socket, nil, id: "resp_parent")
      fork = read(socket)
      assert_equal(["fork", "resp_parent", false], fork.values_at("stream_id", "previous_response_id", "store"))
      write(
        socket,
        type: "response.created",
        stream_id: "fork",
        response: {id: "resp_fork", status: "in_progress", output: []}
      )
      write(
        socket,
        type: "response.in_progress",
        stream_id: "fork",
        response: {id: "resp_fork", status: "in_progress", output: []}
      )
      advance = read(socket)
      assert_equal("resp_parent", advance["previous_response_id"])
      refute(advance.key?("stream_id"))
      terminal(socket, nil, id: "resp_source")
      terminal(socket, "fork", id: "resp_fork")
    end

    with_server(handler) do |client|
      OpenAI::Responses::Session.open(client: client, limits: limits) do |session|
        source = session.default
        source.send_event(type: "response.create", model: "gpt-4o-mini", input: "Seed", generate: false)
        warmup = source.get_final_response
        assert_empty(warmup.output)
        source.send_event(
          type: "response.create",
          model: "gpt-4o-mini",
          input: "Continue",
          previous_response_id: warmup.id
        )
        parent = source.get_final_response
        fork = session.lane("fork")
        fork.send_event(
          type: "response.create",
          model: "gpt-4o-mini",
          input: "Alternative",
          previous_response_id: parent.id,
          store: false
        )
        assert_equal("response.created", fork.receive.type.to_s)
        assert_equal("response.in_progress", fork.receive.type.to_s)
        source.send_event(
          type: "response.create",
          model: "gpt-4o-mini",
          input: "Advance",
          previous_response_id: parent.id
        )
        assert_equal("resp_source", source.get_final_response.id)
        assert_equal("resp_fork", fork.get_final_response.id)
      end
    end
  end

  def test_http_compaction_window_starts_a_fresh_websocket_chain
    output = [
      {
        "type" => "message",
        "id" => "msg_kept",
        "role" => "user",
        "status" => "completed",
        "content" => [{"type" => "input_text", "text" => "Keep this"}]
      },
      {"type" => "compaction", "id" => "cmp_item", "encrypted_content" => "opaque", "future_field" => "preserve"}
    ]
    http_handler = lambda do |request|
      assert_equal("POST", request.method)
      command = JSON.parse(request.body.join)
      assert_equal("gpt-4o-mini", command["model"])
      assert_equal("Compact this conversation", command["input"])
      body = {
        id: "cmp_resource",
        object: "response.compaction",
        created_at: 1,
        output: output,
        usage: {input_tokens: 1, output_tokens: 1, total_tokens: 2}
      }
      Protocol::HTTP::Response[200, {"content-type" => "application/json"}, [JSON.generate(body)]]
    end

    handler = lambda do |socket, _request|
      command = read(socket)
      assert_equal("response.create", command["type"])
      assert_equal(output, command["input"])
      refute(command.key?("previous_response_id"))
      terminal(socket, nil, id: "resp_fresh")
    end

    with_server(handler, http_handler: http_handler) do |client|
      compacted = client.responses.compact(model: "gpt-4o-mini", input: "Compact this conversation")
      OpenAI::Responses::Session.open(client: client, limits: limits) do |session|
        session.default.send_event(type: "response.create", model: "gpt-4o-mini", input: compacted.output)
        assert_equal("resp_fresh", session.default.get_final_response.id)
      end
    end
  end

  def test_named_lane_steering_and_automatic_successor
    command = {type: "response.steer", previous_response_id: "resp_parent", input: "Change course"}
    handler = lambda do |socket, _request|
      assert_equal(command.transform_keys(&:to_s), read(socket))
      terminal(socket, "steering", status: "incomplete", id: "resp_parent")
      write(
        socket,
        type: "response.created",
        sequence_number: 2,
        stream_id: "steering",
        response: {id: "resp_successor", status: "in_progress", output: []}
      )
      terminal(socket, "steering", id: "resp_successor")
    end

    with_server(handler) do |client|
      OpenAI::Responses::Session.open(client: client, limits: limits) do |session|
        lane = session.lane("steering")
        lane.send_event(command)
        assert_equal("resp_parent", lane.get_final_response.id)
        assert_equal("response.created", lane.receive.type.to_s)
        error = assert_raises(OpenAI::Responses::SessionError) do
          lane.send_event(type: "response.create", input: "Too early")
        end

        assert_match(/Consume the current response/, error.message)
        assert_equal("resp_successor", lane.get_final_response.id)
        refute(command.key?(:stream_id))
      end
    end
  end

  def test_cached_final_response_remains_owned_by_the_session_thread
    handler = lambda do |socket, _request|
      read(socket)
      terminal(socket, nil)
    end

    with_server(handler) do |client|
      OpenAI::Responses::Session.open(client: client, limits: limits) do |session|
        lane = session.default
        lane.send_event(type: "response.create")
        assert_equal("response.completed", lane.receive.type.to_s)
        result = Thread
          .new do
            lane.get_final_response
          rescue OpenAI::Responses::SessionError => error
            error
          end
          .value

        assert_instance_of(OpenAI::Responses::SessionError, result)
        assert_match(/single-thread owned/, result.message)
        assert_equal("resp_default", lane.get_final_response.id)
      end
    end
  end

  def test_get_final_response_consumes_queued_automatic_successor
    handler = lambda do |socket, _request|
      read(socket)
      terminal(socket, "steering", status: "incomplete", id: "resp_parent")
      write(
        socket,
        type: "response.created",
        stream_id: "steering",
        response: {id: "resp_successor", status: "in_progress", output: []}
      )
      terminal(socket, "steering", id: "resp_successor")
      write(socket, type: "response.future", marker: "successor queued")
      assert_equal("response.create", read(socket)["type"])
      terminal(socket, "steering", id: "resp_next")
    end

    with_server(handler) do |client|
      OpenAI::Responses::Session.open(client: client, limits: limits) do |session|
        lane = session.lane("steering")
        lane.send_event(type: "response.steer", previous_response_id: "resp_parent", input: "Change course")
        assert_equal("successor queued", session.default.receive.to_h[:marker])
        assert_equal("resp_parent", lane.get_final_response.id)
        assert_raises(OpenAI::Responses::SessionError) { lane.send_event(type: "response.create") }
        assert_equal("resp_successor", lane.get_final_response.id)
        lane.send_event(type: "response.create")
        assert_equal("resp_next", lane.get_final_response.id)
      end
    end
  end

  def test_get_final_response_waits_for_delayed_automatic_successor
    release = Async::Queue.new
    handler = lambda do |socket, _request|
      read(socket)
      terminal(socket, nil, id: "resp_parent")
      release.dequeue
      write(
        socket,
        type: "response.created",
        response: {id: "resp_successor", status: "in_progress", output: []}
      )
      terminal(socket, nil, id: "resp_successor")
    end

    with_server(handler) do |client|
      OpenAI::Responses::Session.open(client: client, limits: limits) do |session|
        lane = session.default
        lane.send_event(type: "response.steer", previous_response_id: "resp_parent", input: "Change course")
        parent = lane.get_final_response
        assert_equal("resp_parent", parent.id)
        parent.id.replace("caller_mutation")
        assert_raises(OpenAI::Responses::SessionError) do
          lane.send_event(type: "response.create", input: "Must not overlap the successor")
        end

        waiter = Async::Task.current.async { lane.get_final_response }
        refute_predicate(waiter, :finished?)
        release.enqueue(true)
        assert_equal("resp_successor", waiter.wait.id)
      end
    end
  end

  def test_typed_create_preserves_discriminator_and_lane_state
    handler = lambda do |socket, _request|
      [nil, "typed"].each do |stream_id|
        command = read(socket)
        assert_equal("response.create", command["type"])
        if stream_id
          assert_equal(stream_id, command["stream_id"])
        else
          assert_nil(command["stream_id"])
        end

        assert_equal("example-model", command["model"])
        terminal(socket, stream_id)
      end
    end

    with_server(handler) do |client|
      OpenAI::Responses::Session.open(client: client, limits: limits) do |session|
        [session.default, session.lane("typed")].each do |lane|
          command = OpenAI::Responses::ResponsesClientEvent::ResponseCreate.new(model: "example-model")
          lane.send_event(command)
          assert_raises(OpenAI::Responses::SessionError) { lane.send_event(command) }
          assert_equal("resp_#{lane.stream_id || "default"}", lane.get_final_response.id)
          refute(command.to_h.key?(:stream_id))
        end
      end
    end
  end

  def test_early_steering_function_result_on_default_lane
    assert_early_steering_required_input(nil, false)
  end

  def test_early_steering_function_result_on_named_lane
    assert_early_steering_required_input("steering", false)
  end

  def test_early_steering_approval_on_default_lane
    assert_early_steering_required_input(nil, true)
  end

  def test_early_steering_approval_on_named_lane
    assert_early_steering_required_input("steering", true)
  end

  def test_early_steering_uncertain_result_is_not_replayed
    assert_early_steering_required_input(nil, false, uncertain: true)
  end

  def test_early_steering_client_search_and_local_shell_results
    assert_early_steering_required_input(nil, false, owned_tools: true)
  end

  def test_early_steering_client_video_metadata_on_default_lane
    assert_early_steering_required_input(nil, false, video: "video_metadata_call")
  end

  def test_early_steering_client_video_metadata_on_named_lane
    assert_early_steering_required_input("steering", false, video: "video_metadata_call")
  end

  def test_early_steering_client_video_metadata_without_execution
    assert_early_steering_required_input("steering", false, video: "video_metadata_call", omit_execution: true)
  end

  def test_early_steering_client_video_read_on_default_lane
    assert_early_steering_required_input(nil, false, video: "video_read_call")
  end

  def test_early_steering_client_video_read_on_named_lane
    assert_early_steering_required_input("steering", false, video: "video_read_call")
  end

  def test_early_steering_client_video_read_without_call_execution
    assert_early_steering_required_input("steering", false, video: "video_read_call", omit_call_execution: true)
  end

  private def assert_early_steering_required_input(
    stream_id,
    approval,
    uncertain: false,
    owned_tools: false,
    video: nil,
    omit_execution: false,
    omit_call_execution: false
  )
    fixture = JSON.parse(File.read(File.join(__dir__, "fixtures/websocket_scenarios.json")), symbolize_names: true)
    tools = [
      {
        type: "function",
        name: "lookup",
        description: "Synthetic local tool",
        parameters: {type: "object", properties: {}, additionalProperties: false},
        strict: true
      }
    ]
    if approval
      tools <<
        {type: "mcp", server_label: "fake", server_url: "https://example.invalid/mcp", require_approval: "always"}
    end

    if owned_tools
      tools << {type: "shell", environment: {type: "local"}}
      tools <<
        {
          type: "tool_search",
          execution: "client",
          description: "Synthetic search",
          parameters: {type: "object", properties: {}, additionalProperties: false}
        }
    else
      tools << {type: "tool_search", execution: "server"}
      tools << {type: "shell", environment: {type: "container_reference", container_id: "cntr_fixture"}}
    end

    tools = [{type: "video_read", execution: "client"}] if video

    response = fixture.fetch(:scenarios).first.fetch(:turns).first.fetch(:frames).first.fetch(:response).merge(
      id: "resp_parent",
      status: "in_progress",
      output: [],
      access_programs: nil,
      error: nil,
      incomplete_details: nil,
      instructions: "Original settings",
      metadata: {},
      temperature: nil,
      top_p: nil,
      model: "synthetic-fixture-model",
      tools: tools
    )
    item = if video
      {type: video, id: "video_1", call_id: "call_1", execution: "client", video_id: "clip"}.tap do |call|
        call[:status] = "completed" if video == "video_read_call"
      end
    elsif approval
      {type: "mcp_approval_request", id: "approval_1", arguments: "{}", name: "lookup", server_label: "fake"}
    else
      {type: "function_call", id: "fc_1", call_id: "call_1", name: "lookup", arguments: "{}", status: "completed"}
    end

    item.delete(:execution) if omit_call_execution
    item.delete(:status) if stream_id.nil? && !approval && !video
    result = if video
      output = if video == "video_metadata_call"
        {duration_seconds: 1.0, width: 320, height: 240, source_fps: 24.0, has_audio: false}
      else
        "Synthetic video read diagnostic"
      end

      {type: "#{video}_output", call_id: "call_1", execution: "client", output: output}.tap do |data|
        data[:status] = "completed" if video == "video_read_call"
      end
    elsif approval
      {type: "mcp_approval_response", approval_request_id: "approval_1", approve: stream_id.nil?}
    else
      {type: "function_call_output", call_id: "call_1", output: "{\"found\":true}"}
    end

    result.delete(:execution) if omit_execution

    resume = {
      type: "response.create",
      previous_response_id: "resp_parent",
      input: [result],
      model: "synthetic-fixture-model",
      instructions: "Explicit settings",
      temperature: 0.25,
      tools: [],
      store: false
    }
    fulfilled_call = {
      type: "function_call",
      id: "fc_done",
      call_id: "call_done",
      name: "lookup",
      arguments: "{}",
      status: "completed"
    }
    fulfilled_result = {
      type: "function_call_output",
      id: "out_done",
      call_id: "call_done",
      output: "done",
      status: "completed"
    }
    if video
      fulfilled_call = item.merge(id: "video_done", call_id: "call_done")
      fulfilled_result = result.merge(id: "out_done", call_id: "call_done")
    end

    hosted_search = {
      type: "tool_search_call",
      id: "search_hosted",
      arguments: {},
      call_id: "call_search_hosted",
      execution: "server",
      status: "completed"
    }
    hosted_shell = {
      type: "shell_call",
      id: "shell_hosted",
      call_id: "call_shell_hosted",
      action: {commands: ["echo fixture"]},
      environment: {type: "container_reference", container_id: "cntr_fixture"},
      status: "completed"
    }
    parent_output = [item, fulfilled_call, fulfilled_result]
    if video
      parent_output <<
        item.reject { |key, _| key == :video_id }.merge(
          id: "video_hosted",
          call_id: "call_hosted",
          execution: "server",
          file_id: "file-video"
        )
      if video == "video_read_call"
        parent_output << item.merge(id: "video_pending", call_id: "call_pending", status: "in_progress")
        if omit_call_execution
          parent_output <<
            item
              .reject { |key, _| key == :video_id }
              .merge(id: "video_file", call_id: "call_file", file_id: "file-video")
          parent_output << item.merge(id: "video_mixed", call_id: "call_mixed", file_id: "file-video")
          parent_output << item.merge(id: "video_server", call_id: "call_server", execution: "server")
        end
      end
    end

    if owned_tools
      parent_output << hosted_search.merge(id: "search_client", call_id: "call_search_client", execution: "client")
      parent_output << hosted_shell.merge(id: "shell_local", call_id: "call_shell_local", environment: {type: "local"})
      resume[:input] += [
        {type: "tool_search_output", call_id: "call_search_client", execution: "client", tools: []},
        {type: "shell_call_output", call_id: "call_shell_local", output: []}
      ]
    else
      parent_output += [hosted_search, hosted_shell]
    end

    terminal_ready = Async::Queue.new
    commands = []
    handler = lambda do |socket, _request|
      commands << read(socket)
      write(socket, type: "response.created", stream_id: stream_id, sequence_number: 0, response: response)
      commands << read(socket)
      assert_equal(
        {"type" => "response.steer", "previous_response_id" => "resp_parent", "input" => "Change course"},
        commands.last
      )
      write(
        socket,
        type: "response.steer.accepted",
        stream_id: stream_id,
        sequence_number: 1,
        steer: {id: "steer_0123456789abcdef0123456789abcdef", previous_response_id: "resp_parent"}
      )
      terminal_ready.dequeue
      write(
        socket,
        type: "response.completed",
        stream_id: stream_id,
        sequence_number: 2,
        response: response.merge(
          status: "completed",
          output: parent_output
        )
      )
      commands << read(socket)
      expected = resume.merge(stream_id: stream_id) unless stream_id.nil?
      assert_equal(JSON.parse(JSON.generate(expected || resume)), commands.last)
      if uncertain
        assert_nil(socket.read, "An uncertain accepted continuation must not be replayed")
        next
      end

      successor = response.merge(
        id: "resp_successor",
        previous_response_id: "resp_parent",
        instructions: "Explicit settings",
        tools: [],
        temperature: 0.25,
        store: false
      )
      write(socket, type: "response.created", stream_id: stream_id, sequence_number: 3, response: successor)
      write(
        socket,
        type: "response.completed",
        stream_id: stream_id,
        sequence_number: 4,
        response: successor.merge(status: "completed")
      )
      assert_nil(socket.read, "Completion must not replay the steer or create another successor")
    end

    with_server(handler, wait_for_close: false) do |client|
      transport = UncertainWriteTransport.new(fail_on_write: 3) if uncertain
      OpenAI::Responses::Session.open(client: client, limits: limits, transport: transport) do |session|
        lane = stream_id.nil? ? session.default : session.lane(stream_id)
        lane.send_event(
          type: "response.create",
          model: "synthetic-fixture-model",
          input: "Original request",
          instructions: "Original settings",
          tools: tools
        )
        assert_equal("resp_parent", lane.receive.response.id)
        lane.send_event(type: "response.steer", previous_response_id: "resp_parent", input: "Change course")
        accepted = lane.receive
        assert_equal("response.steer.accepted", accepted.type.to_s)
        assert_equal("resp_parent", accepted.steer.previous_response_id)
        assert_raises(OpenAI::Responses::SessionError) { lane.send_event(resume) }
        terminal_ready.enqueue(true)
        parent = lane.get_final_response
        assert_equal("resp_parent", parent.id)
        assert_equal(item.fetch(:type).to_s, parent.output.first.type.to_s)
        # Caller mutation must not change which required input belongs to the parent.
        if approval
          parent.output.first.id.replace("changed")
        else
          parent.output.first.call_id.replace("changed")
        end

        wrong_id = approval ? result.merge(approval_request_id: "unrelated") : result.merge(call_id: "unrelated")
        invalid_inputs = [
          [],
          "unrelated text",
          [wrong_id],
          [fulfilled_result],
          [result, result],
          [result, {role: "user", content: "unrelated"}]
        ]
        if video
          other_type = video == "video_read_call" ? "video_metadata_call_output" : "video_read_call_output"
          invalid_inputs += [
            [result.except(:output)],
            [result.merge(output: nil)],
            [result.merge(output: 42)],
            [result.merge(execution: "server")],
            [result.merge(execution: nil)],
            [result.merge(type: other_type)],
            [result.merge(call_id: "call_hosted")]
          ]
          if video == "video_read_call"
            invalid_inputs += [
              [result.merge(call_id: "call_pending")],
              [result.except(:execution)],
              [result.except(:status)],
              [result.merge(status: "in_progress")]
            ]
            if omit_call_execution
              invalid_inputs += %w[call_file call_mixed call_server].map { |id| [result.merge(call_id: id)] }
            end
          else
            metadata = result.fetch(:output)
            [
              [OpenAI::Responses::ResponseVideoMetadataCallOutputInput, OpenAI::Responses::ResponseVideoMetadataInput],
              [OpenAI::Beta::BetaResponseVideoMetadataCallOutputInput, OpenAI::Beta::BetaResponseVideoMetadataInput]
            ].each do |output_type, metadata_type|
              missing_fps = metadata_type.new(**metadata.except(:source_fps))
              invalid_inputs << [output_type.new(call_id: "call_1", output: "unavailable")]
              invalid_inputs << [output_type.new(call_id: "call_1", output: missing_fps)]
            end

            invalid_inputs << [result.merge(output: "unavailable")]
            [nil, 0, -1, "24"].each do |fps|
              invalid_inputs << [result.merge(output: metadata.merge(source_fps: fps))]
            end
          end
        end

        unless owned_tools
          invalid_inputs += [
            [{type: "tool_search_output", call_id: "call_search_hosted", execution: "client", tools: []}],
            [{type: "shell_call_output", call_id: "call_shell_hosted", output: []}]
          ]
        end

        invalid_inputs.each do |input|
          assert_raises(OpenAI::Responses::SessionError) { lane.send_event(resume.merge(input: input)) }
        end

        assert_raises(OpenAI::Responses::SessionError) do
          lane.send_event(resume.merge(previous_response_id: "resp_other"))
        end

        assert_raises(ArgumentError) { lane.send_event(resume.merge(stream_id: "other")) }
        if owned_tools
          assert_raises(OpenAI::Responses::SessionError) do
            lane.send_event(
              resume.merge(
                input: [
                  {
                    type: "tool_search_output",
                    call_id: "call_search_client",
                    execution: "server",
                    tools: []
                  }
                ]
              )
            )
          end
        end

        cycle = []
        cycle << cycle
        assert_raises(OpenAI::Errors::ResponsesClientEventError) do
          lane.send_event(resume.merge(input: [result.merge(output: cycle)]))
        end

        if uncertain
          assert_raises(OpenAI::Errors::ResponsesSendError) { lane.send_event(resume) }
          assert_raises(OpenAI::Responses::SessionError) { lane.send_event(resume) }
          assert_raises(OpenAI::Errors::ResponsesSendError) { lane.receive }
          next
        end

        lane.send_event(resume)
        assert_raises(OpenAI::Responses::SessionError) { lane.send_event(resume) }
        final = lane.get_final_response
        assert_equal("resp_successor", final.id)
        assert_equal("resp_parent", final.previous_response_id)
        assert_equal("Explicit settings", final.instructions)
        assert_equal([], final.tools)
        assert_equal(0.25, final.temperature)
      end
    end

    assert_equal(%w[response.create response.steer response.create], commands.map { |command| command.fetch("type") })
  end

  def test_steering_outcomes_release_admission_after_all_submissions_are_resolved
    %w[response.steer.failed response.steer.pending].each do |outcome|
      release = Async::Queue.new
      handler = lambda do |socket, _request|
        assert_equal("response.create", read(socket)["type"])
        write(
          socket,
          type: "response.created",
          stream_id: "steering",
          response: {id: "resp_parent", status: "in_progress", output: []}
        )
        2.times { assert_equal("response.steer", read(socket)["type"]) }
        terminal(socket, "steering", id: "resp_parent")
        2.times do |index|
          release.dequeue
          details = if outcome == "response.steer.pending"
            {reason: "waiting_for_required_input", required_input: []}
          else
            {error: {type: "invalid_request_error", code: "steering_not_supported", message: "Synthetic"}}
          end

          write(
            socket,
            type: outcome,
            stream_id: "steering",
            sequence_number: index + 2,
            steer: {id: "steer_#{index}", previous_response_id: "resp_parent", input: "Change course"},
            **details
          )
          if outcome == "response.steer.pending" && index.zero?
            write(
              socket,
              type: "response.steer.failed",
              stream_id: "steering",
              sequence_number: 3,
              steer: {id: "steer_0", previous_response_id: "resp_parent", input: "Change course"},
              error: {type: "invalid_request_error", code: "successor_creation_failed", message: "Synthetic"}
            )
          end
        end

        assert_equal("resp_parent", read(socket)["previous_response_id"])
        terminal(socket, "steering", id: "resp_next")
      end

      with_server(handler) do |client|
        OpenAI::Responses::Session.open(client: client, limits: limits) do |session|
          lane = session.lane("steering")
          lane.send_event(type: "response.create")
          [lane, session.default].each do |sender|
            sender.send_event(type: "response.steer", previous_response_id: "resp_parent", input: "Change course")
          end

          assert_equal("resp_parent", lane.get_final_response.id)
          2.times do |index|
            assert_raises(OpenAI::Responses::SessionError) { lane.send_event(type: "response.create") }
            release.enqueue(true)
            assert_equal(outcome, lane.receive.type.to_s)
            if outcome == "response.steer.pending" && index.zero?
              assert_equal("response.steer.failed", lane.receive.type.to_s)
            end

            if index.zero?
              # The other submission is unresolved; completed IDs must not accumulate behind it.
              assert_empty(session.instance_variable_get(:@pending_steers).fetch("resp_parent").fetch(:outcomes))
            end
          end

          lane.send_event(type: "response.create", previous_response_id: "resp_parent", input: [])
          assert_equal("resp_next", lane.get_final_response.id)
        end
      end
    end
  end

  def test_unsolicited_steering_ids_cannot_spend_other_reservations
    release = Async::Queue.new
    handler = lambda do |socket, _request|
      read(socket)
      write(socket, type: "response.created", response: {id: "resp_parent", status: "in_progress", output: []})
      read(socket)
      terminal(socket, nil, id: "resp_parent")
      32.times do |index|
        release.dequeue
        write(
          socket,
          type: "response.steer.pending",
          sequence_number: index + 2,
          steer: {id: "steer_#{index}", previous_response_id: "resp_parent"},
          reason: "waiting_for_required_input",
          required_input: []
        )
      end

      read(socket)
      2.times do
        release.dequeue
        write(
          socket,
          type: "response.steer.failed",
          sequence_number: 35,
          steer: {id: "steer_0", previous_response_id: "resp_parent", input: "first"},
          error: {type: "invalid_request_error", code: "successor_creation_failed", message: "Synthetic"}
        )
      end

      socket.read
    end

    with_server(handler, wait_for_close: false) do |client|
      OpenAI::Responses::Session.open(client: client, limits: limits(max_events: 1)) do |session|
        lane = session.default
        lane.send_event(type: "response.create")
        lane.receive
        lane.send_event(type: "response.steer", previous_response_id: "resp_parent", input: "first")
        lane.get_final_response
        32.times do
          release.enqueue(true)
          assert_equal("response.steer.pending", lane.receive.type.to_s)
        end

        pending = session.instance_variable_get(:@pending_steers).fetch("resp_parent")
        assert_equal(0, pending[:count])
        assert_equal(["steer_0"], pending[:outcomes].keys)
        lane.send_event(type: "response.steer", previous_response_id: "resp_parent", input: "second")
        2.times do
          release.enqueue(true)
          assert_equal("response.steer.failed", lane.receive.type.to_s)
        end

        assert_empty(pending[:outcomes])
        assert_equal(1, pending[:count])
        assert_raises(OpenAI::Responses::SessionError) { lane.send_event(type: "response.create") }
      end
    end
  end

  def test_pending_failure_after_later_submission
    handler = lambda do |socket, _request|
      assert_equal("response.create", read(socket)["type"])
      write(socket, type: "response.created", response: {id: "resp_parent", status: "in_progress", output: []})
      assert_equal("response.steer", read(socket)["type"])
      terminal(socket, nil, id: "resp_parent")
      write(
        socket,
        type: "response.steer.pending",
        sequence_number: 2,
        steer: {id: "steer_a", previous_response_id: "resp_parent"},
        reason: "waiting_for_required_input",
        required_input: []
      )
      assert_equal("response.steer", read(socket)["type"])
      write(
        socket,
        type: "response.steer.failed",
        sequence_number: 3,
        steer: {id: "steer_a", previous_response_id: "resp_parent", input: "first"},
        error: {type: "invalid_request_error", code: "successor_creation_failed", message: "Synthetic"}
      )
      socket.read
    end

    with_server(handler, wait_for_close: false) do |client|
      OpenAI::Responses::Session.open(client: client, limits: limits) do |session|
        lane = session.default
        lane.send_event(type: "response.create")
        assert_equal("response.created", lane.receive.type.to_s)
        lane.send_event(type: "response.steer", previous_response_id: "resp_parent", input: "first")
        assert_equal("resp_parent", lane.get_final_response.id)
        assert_equal("response.steer.pending", lane.receive.type.to_s)
        lane.send_event(type: "response.steer", previous_response_id: "resp_parent", input: "second")
        assert_equal("response.steer.failed", lane.receive.type.to_s)
        assert_raises(OpenAI::Responses::SessionError) do
          lane.send_event(type: "response.create", previous_response_id: "resp_parent", input: [])
        end
      end
    end
  end

  def test_detached_lane_events_remain_visible_without_changing_default_response
    release = Async::Queue.new
    handler = lambda do |socket, _request|
      2.times { read(socket) }
      release.dequeue
      write(
        socket,
        type: "response.created",
        sequence_number: 0,
        response: {id: "resp_default", status: "in_progress", output: []}
      )
      write(
        socket,
        type: "response.created",
        sequence_number: 1,
        stream_id: "detached",
        response: {id: "resp_detached", status: "in_progress", output: []}
      )
      terminal(socket, "detached")
      terminal(socket, nil)
    end

    with_server(handler) do |client|
      OpenAI::Responses::Session.open(client: client, limits: limits) do |session|
        detached = session.lane("detached")
        session.default.send_event(type: "response.create")
        detached.send_event(type: "response.create")
        detached.close
        release.enqueue(true)
        assert_equal("resp_default", session.default.receive.response.id)
        assert_equal("resp_detached", session.default.receive.response.id)
        assert_equal("resp_detached", session.default.receive.response.id)
        assert_raises(OpenAI::Responses::SessionError) { session.default.send_event(type: "response.create") }
        assert_equal("resp_default", session.default.get_final_response.id)
      end
    end
  end

  def test_canceled_wait_does_not_steal_a_later_event
    release = Async::Queue.new
    handler = lambda do |socket, _request|
      release.dequeue
      terminal(socket, "waiting")
      terminal(socket, "other")
    end

    with_server(handler) do |client|
      OpenAI::Responses::Session.open(client: client, limits: limits) do |session|
        lane = session.lane("waiting")
        other = session.lane("other")
        waiter = Async::Task.current.async { lane.get_final_response }
        waiter.stop
        release.enqueue(true)
        assert_equal("resp_waiting", lane.get_final_response.id)
        lane.close
        assert_equal("resp_other", other.get_final_response.id)
      end
    end
  end

  def test_detached_lane_ids_remain_reserved_through_terminals_and_automatic_successors
    %w[completed incomplete].each do |status|
      release = Async::Queue.new
      handler = lambda do |socket, _request|
        read(socket)
        release.dequeue
        write(
          socket,
          type: "response.#{status}",
          stream_id: "same",
          response: {id: "resp_prior", status: status, output: [], incomplete_details: {reason: "steered"}}
        )
        release.dequeue
        write(
          socket,
          type: "response.created",
          stream_id: "same",
          response: {id: "resp_successor", status: "in_progress", output: []}
        )
        terminal(socket, "same", id: "resp_successor")
      end

      with_server(handler) do |client|
        OpenAI::Responses::Session.open(client: client, limits: limits(max_lanes: 2)) do |session|
          prior = session.lane("same")
          prior.send_event(type: "response.create")
          prior.close
          assert_raises(ArgumentError) { session.lane("same") }
          release.enqueue(true)
          assert_equal("resp_prior", session.default.receive.response.id)
          assert_raises(ArgumentError) { session.lane("same") }
          release.enqueue(true)
          assert_equal("resp_successor", session.default.receive.response.id)
          assert_equal("resp_successor", session.default.receive.response.id)
          assert_raises(ArgumentError) { session.lane("same") }
          assert_raises(OpenAI::Responses::BufferError) { session.lane("another") }
        end
      end
    end
  end

  def test_closed_default_accessor_cannot_be_replaced_before_reconnect
    with_server(-> (_socket, _request) { nil }) do |client|
      OpenAI::Responses::Session.open(client: client, limits: limits) do |session|
        prior = session.default
        prior.close
        assert_raises(ArgumentError) { session.lane(nil) }
        assert_same(prior, session.default)
        assert_raises(OpenAI::Responses::SessionError) { session.default.receive }
      end
    end
  end

  def test_headers_and_explicit_recovery_refresh_without_replay
    requests = []
    handler = lambda do |socket, request|
      headers = request.headers
      assert_equal(["retained"], headers["x-client-only"])
      if headers["authorization"] == "Bearer fresh-key"
        assert_equal(["fresh connection"], headers["x-override"])
        assert_equal(["fresh"], headers["x-new-header"])
      else
        assert_equal("Bearer fake-key", headers["authorization"])
        assert_equal(["connection"], headers["x-override"])
      end

      requests << read(socket)
      terminal(socket, nil, id: "resp_#{requests.length}")
    end

    with_server(handler, headers: {"x-override" => "client", "X-Client-Only" => "retained"}) do |client|
      OpenAI::Responses::Session
        .open(
          client: client,
          limits: limits,
          request_options: {extra_headers: {"X-Override" => "connection"}}
        ) do |session|
          old = session.default
          old.send_event(type: "response.create", input: "first")
          assert_equal("resp_1", old.get_final_response.id)
          fresh = OpenAI::Client.new(
            api_key: "fresh-key",
            base_url: client.base_url,
            default_headers: {"X-Client-Only" => "retained", "x-override" => "new client"}
          )
          session.reconnect(
            client: fresh,
            request_options: {extra_headers: {"X-Override" => "fresh connection", "X-New-Header" => "fresh"}},
            restore: -> (current) {
              current.default.send_event(type: "response.create", input: "explicit restoration")
            }
          )
          assert_raises(OpenAI::Responses::StateLostError) { old.receive }
          assert_raises(OpenAI::Responses::StateLostError) { old.send_event(type: "response.create") }
          assert_equal("resp_2", session.default.get_final_response.id)
        end
    end

    assert_equal(["first", "explicit restoration"], requests.map { |request| request["input"] })
  end

  def test_reconnect_releases_detached_lane_ids_without_replaying_pending_work
    requests = []
    handler = lambda do |socket, _request|
      request = read(socket)
      requests << request["input"]
      if request["input"] == "restored"
        terminal(socket, "same", id: "resp_replacement")
      else
        write(socket, type: "response.future", marker: "accepted")
      end
    end

    with_server(handler) do |client|
      OpenAI::Responses::Session.open(client: client, limits: limits) do |session|
        prior = session.lane("same")
        prior.send_event(type: "response.create", input: "pending")
        assert_equal("accepted", session.default.receive.to_h[:marker])
        prior.close
        replacement = nil
        session.reconnect(
          restore: -> (current) {
            replacement = current.lane("same")
            replacement.send_event(type: "response.create", input: "restored")
          }
        )
        assert_equal("resp_replacement", replacement.get_final_response.id)
      end
    end

    assert_equal(%w[pending restored], requests)
  end

  def test_terminal_states_and_nested_errors_leave_connection_usable
    handler = lambda do |socket, _request|
      %w[failed incomplete completed].each do |status|
        read(socket)
        terminal(socket, nil, status: status)
      end

      read(socket)
      write(
        socket,
        type: "error",
        status: 400,
        error: {type: "invalid_request_error", code: "bad_input", message: "synthetic private text"}
      )
      read(socket)
      terminal(socket, nil)
    end

    with_server(handler) do |client|
      OpenAI::Responses::Session.open(client: client, limits: limits) do |session|
        %w[failed incomplete completed].each do |status|
          session.default.send_event(type: "response.create")
          assert_equal(status, session.default.get_final_response.status.to_s)
        end

        session.default.send_event(type: "response.create")
        error = assert_raises(OpenAI::Responses::RequestError) { session.default.get_final_response }
        assert_equal("bad_input", error.event.error.code)
        refute_includes(error.message, "synthetic private text")
        session.default.send_event(type: "response.create")
        assert_equal("completed", session.default.get_final_response.status.to_s)
      end
    end
  end

  def test_ambiguous_unscoped_error_fails_only_the_default_lane
    [false, true].product([false, true], [false, true]).each do |created, send_on_neighbor, deleting|
      handler = lambda do |socket, _request|
        assert_equal("response.create", read(socket)["type"])
        if created
          write(
            socket,
            type: "response.created",
            response: {id: "resp_parent", status: "in_progress", output: []}
          )
        end

        assert_equal("response.steer", read(socket)["type"])
        assert_equal("content_part_buffer.delete", read(socket)["type"]) if deleting
        write(
          socket,
          type: "error",
          status: 400,
          error: {type: "invalid_request_error", code: "bad_command", message: "Synthetic raw command"}
        )
        write(socket, type: "content_part_buffer.deleted", buffer_id: "clip") if deleting
        terminal(socket, nil, id: "resp_parent")
        assert_equal("neighbor", read(socket)["stream_id"])
        terminal(socket, "neighbor")
      end

      with_server(handler) do |client|
        OpenAI::Responses::Session.open(client: client, limits: limits) do |session|
          lane = session.default
          neighbor = session.lane("neighbor")
          lane.send_event(type: "response.create", input: "first")
          assert_equal("response.created", lane.receive.type.to_s) if created
          sender = send_on_neighbor ? neighbor : lane
          sender.send_event(type: "response.steer", input: "Missing parent")
          lane.send_event(type: "content_part_buffer.delete", buffer_id: "clip") if deleting
          event = lane.receive
          assert_equal("error", event.type.to_s)
          error = assert_raises(OpenAI::Responses::RequestError) do
            lane.send_event(type: "response.create", input: "Must not overlap")
          end

          assert_same(event, error.event)
          assert_same(error, assert_raises(OpenAI::Responses::RequestError) { lane.get_final_response })
          assert_same(error, assert_raises(OpenAI::Responses::RequestError) { lane.receive })
          neighbor.send_event(type: "response.create")
          assert_equal("resp_neighbor", neighbor.get_final_response.id)
        end
      end
    end
  end

  def test_failed_default_lane_discards_unclaimed_traffic_before_shared_budgets
    release = Async::Queue.new
    handler = lambda do |socket, _request|
      read(socket)
      read(socket)
      write(
        socket,
        type: "error",
        status: 400,
        error: {type: "invalid_request_error", code: "bad_command", message: "Synthetic raw rejection"}
      )
      release.dequeue
      assert_equal("neighbor", read(socket)["stream_id"])
      write(socket, type: "response.future", payload: "x" * 1024)
      terminal(socket, "neighbor")
    end

    with_server(handler) do |client|
      OpenAI::Responses::Session.open(client: client, limits: limits(max_bytes: 512)) do |session|
        lane = session.default
        neighbor = session.lane("neighbor")
        lane.send_event(type: "response.create")
        lane.send_event(type: "response.steer", input: "Missing parent")
        event = lane.receive
        assert_equal("error", event.type.to_s)
        error = assert_raises(OpenAI::Responses::RequestError) { lane.receive }
        assert_same(event, error.event)
        assert_same(lane, session.default)
        assert_raises(ArgumentError) { session.lane(nil) }
        neighbor.send_event(type: "response.create")
        release.enqueue(true)
        assert_equal("resp_neighbor", neighbor.get_final_response.id)
        assert_same(error, assert_raises(OpenAI::Responses::RequestError) { lane.get_final_response })
      end
    end
  end

  def test_raw_command_before_create_keeps_uncertainty_until_reconnect
    handler = lambda do |socket, _request|
      command = read(socket)
      if command["type"] == "response.steer"
        assert_equal("first", read(socket)["input"])
        write(
          socket,
          type: "error",
          status: 400,
          error: {type: "invalid_request_error", code: "bad_command", message: "Synthetic missing parent"}
        )
      else
        assert_equal("restored", command["input"])
        write(
          socket,
          type: "error",
          status: 400,
          error: {type: "invalid_request_error", code: "bad_input", message: "Synthetic rejected create"}
        )
        assert_equal("corrected", read(socket)["input"])
        terminal(socket, nil, id: "resp_corrected")
      end
    end

    with_server(handler) do |client|
      OpenAI::Responses::Session.open(client: client, limits: limits) do |session|
        lane = session.default
        lane.send_event(type: "response.steer", input: "Missing parent")
        lane.send_event(type: "response.create", input: "first")
        event = lane.receive
        assert_equal("error", event.type.to_s)
        error = assert_raises(OpenAI::Responses::RequestError) do
          lane.send_event(type: "response.create", input: "Must not overlap")
        end

        assert_same(event, error.event)
        session.reconnect(
          restore: -> (current) {
            current.default.send_event(type: "response.create", input: "restored")
          }
        )
        fresh = session.default
        error = assert_raises(OpenAI::Responses::RequestError) { fresh.get_final_response }
        assert_equal("bad_input", error.event.error.code)
        fresh.send_event(type: "response.create", input: "corrected")
        assert_equal("resp_corrected", fresh.get_final_response.id)
      end
    end
  end

  def test_queued_rejection_predates_later_raw_command
    handler = lambda do |socket, _request|
      assert_equal("response.create", read(socket)["type"])
      write(
        socket,
        type: "error",
        status: 400,
        error: {type: "invalid_request_error", code: "bad_input", message: "Synthetic rejected create"}
      )
      write(socket, type: "response.future", stream_id: "neighbor", marker: "rejection already queued")
      assert_equal("response.steer", read(socket)["type"])
      write(
        socket,
        type: "response.steer.failed",
        stream_id: "neighbor",
        sequence_number: 1,
        steer: {id: "steer_neighbor", previous_response_id: "resp_neighbor", input: "Synthetic steer"},
        error: {type: "invalid_request_error", code: "steering_not_supported", message: "Synthetic steer rejection"}
      )
      assert_equal("corrected", read(socket)["input"])
      terminal(socket, nil, id: "resp_corrected")
    end

    with_server(handler) do |client|
      OpenAI::Responses::Session.open(client: client, limits: limits) do |session|
        lane = session.default
        neighbor = session.lane("neighbor")
        lane.send_event(type: "response.create", input: "bad input")
        assert_equal("rejection already queued", neighbor.receive.to_h[:marker])
        neighbor.send_event(type: "response.steer", previous_response_id: "resp_neighbor", input: "Synthetic steer")
        assert_equal("response.steer.failed", neighbor.receive.type.to_s)
        assert_raises(OpenAI::Responses::RequestError) { lane.get_final_response }
        lane.send_event(type: "response.create", input: "corrected")
        assert_equal("resp_corrected", lane.get_final_response.id)
      end
    end
  end

  def test_raw_command_after_successor_queued_preserves_admission
    handler = lambda do |socket, _request|
      assert_equal("response.steer", read(socket)["type"])
      terminal(socket, nil, id: "resp_parent")
      write(socket, type: "response.created", response: {id: "resp_successor", status: "in_progress", output: []})
      write(socket, type: "response.future", stream_id: "neighbor", marker: "successor already queued")
      assert_equal("response.steer", read(socket)["type"])
      write(
        socket,
        type: "error",
        status: 400,
        error: {type: "invalid_request_error", code: "bad_command", message: "Synthetic malformed raw command"}
      )
    end

    with_server(handler) do |client|
      OpenAI::Responses::Session.open(client: client, limits: limits) do |session|
        lane = session.default
        neighbor = session.lane("neighbor")
        lane.send_event(type: "response.steer", previous_response_id: "resp_parent", input: "Make successor")
        assert_equal("successor already queued", neighbor.receive.to_h[:marker])
        assert_equal("resp_parent", lane.get_final_response.id)
        neighbor.send_event(type: "response.steer", input: "Missing parent")
        assert_equal("resp_successor", lane.receive.response.id)
        assert_equal("error", lane.receive.type.to_s)
        assert_raises(OpenAI::Responses::SessionError) do
          lane.send_event(type: "response.create", input: "Must not overlap successor")
        end
      end
    end
  end

  def test_sequenced_response_error_preserves_create_retry_after_raw_command
    handler = lambda do |socket, _request|
      read(socket)
      read(socket)
      write(
        socket,
        type: "error",
        sequence_number: 1,
        error: {type: "server_error", code: "response_failed", message: "Synthetic response failure"}
      )
      assert_equal("corrected", read(socket)["input"])
      terminal(socket, nil, id: "resp_corrected")
    end

    with_server(handler) do |client|
      OpenAI::Responses::Session.open(client: client, limits: limits) do |session|
        lane = session.default
        lane.send_event(type: "response.create")
        lane.send_event(type: "response.steer", input: "Missing parent")
        error = assert_raises(OpenAI::Responses::RequestError) { lane.get_final_response }
        assert_equal("response_failed", error.event.error.code)
        lane.send_event(type: "response.create", input: "corrected")
        assert_equal("resp_corrected", lane.get_final_response.id)
      end
    end
  end

  def test_receiving_successor_created_advances_final_response_collection
    release = Async::Queue.new
    handler = lambda do |socket, _request|
      read(socket)
      terminal(socket, "steering", id: "resp_parent")
      write(
        socket,
        type: "response.created",
        stream_id: "steering",
        response: {id: "resp_successor", status: "in_progress", output: []}
      )
      release.dequeue
      terminal(socket, "steering", id: "resp_successor")
    end

    with_server(handler) do |client|
      OpenAI::Responses::Session.open(client: client, limits: limits) do |session|
        lane = session.lane("steering")
        lane.send_event(type: "response.steer", previous_response_id: "resp_parent", input: "Change course")
        parent = lane.receive
        assert_equal("resp_parent", parent.response.id)
        assert_equal("resp_successor", lane.receive.response.id)
        waiter = Async::Task.current.async { lane.get_final_response }
        refute_predicate(waiter, :finished?)
        release.enqueue(true)
        assert_equal("resp_successor", waiter.wait.id)
        assert_equal("resp_parent", parent.response.id)
      end
    end
  end

  def test_all_queue_budgets_fail_explicitly
    %i[max_events max_events_per_lane max_bytes max_bytes_per_lane].each do |limit|
      sent = Async::Queue.new
      handler = lambda do |socket, _request|
        write(socket, type: "response.future", data: "x" * 100)
        write(socket, type: "response.future", data: "y" * 100)
        sent.enqueue(true)
      end

      with_server(handler) do |client|
        OpenAI::Responses::Session.open(client: client, limits: limits(**{limit => 1})) do |session|
          sent.dequeue
          Async::Task.current.sleep(0.01)
          assert_raises(OpenAI::Responses::BufferError) { loop { session.default.receive } }
        end
      end
    end
  end

  def test_closed_default_lane_discards_unclaimed_events_before_global_budgets
    [{max_events: 1}, {max_bytes: 128}].each do |budget|
      handler = lambda do |socket, _request|
        read(socket)
        write(socket, type: "response.future", stream_id: "kept", marker: "accepted")
        write(socket, type: "response.future", stream_id: "unclaimed", payload: "x" * 512)
      end

      with_server(handler, wait_for_close: false) do |client|
        OpenAI::Responses::Session.open(client: client, limits: limits(**budget)) do |session|
          session.default.close
          lane = session.lane("kept")
          lane.send_event(type: "response.create")
          # Wait for EOF so the accepted event still occupies the queue while
          # the reader handles the unclaimed event. No timing sleeps are needed.
          session.instance_variable_get(:@reader).wait
          assert_equal("accepted", lane.receive.to_h[:marker])
          error = assert_raises(OpenAI::Responses::SessionError) { lane.receive }
          refute_kind_of(OpenAI::Responses::BufferError, error)
        end
      end
    end
  end

  def test_response_budget_preserves_raw_events_and_other_lanes
    handler = lambda do |socket, _request|
      read(socket)
      terminal(socket, "large")
      read(socket)
      write(socket, type: "response.future", stream_id: "small", value: 9)
    end

    with_server(handler) do |client|
      OpenAI::Responses::Session.open(client: client, limits: limits(max_response_bytes: 1)) do |session|
        large = session.lane("large")
        small = session.lane("small")
        large.send_event(type: "response.create")
        assert_equal("response.completed", large.receive.type.to_s)
        assert_raises(OpenAI::Responses::BufferError) { large.get_final_response }
        large.close
        small.send_event(type: "response.create")
        assert_equal(9, small.receive.to_h[:value])
      end
    end
  end

  def test_finalized_multipart_and_tool_items_fill_omitted_output
    message = {
      id: "msg_1",
      type: "message",
      role: "assistant",
      status: "completed",
      content: [
        {type: "output_text", text: "one", annotations: [], logprobs: []},
        {type: "output_text", text: "two", annotations: [], logprobs: []}
      ]
    }
    tool = {id: "fc_1", type: "function_call", call_id: "call_1", name: "lookup", arguments: "{\"x\":1}"}
    unknown = {type: "future_tool", id: "future_1", metadata: {values: ["original"]}}
    handler = lambda do |socket, _request|
      read(socket)
      write(socket, type: "response.output_item.done", sequence_number: 1, output_index: 0, item: message)
      write(socket, type: "response.output_item.done", sequence_number: 2, output_index: 1, item: tool)
      write(socket, type: "response.output_item.done", sequence_number: 3, output_index: 2, item: unknown)
      write(socket, type: "response.completed", sequence_number: 4, response: {id: "resp_items", status: "completed"})
    end

    with_server(handler) do |client|
      OpenAI::Responses::Session.open(client: client, limits: limits) do |session|
        lane = session.default
        lane.send_event(type: "response.create")
        2.times { lane.receive }
        unknown_event = lane.receive
        unknown_event.item[:metadata][:values][0].replace("caller mutation")
        raw = lane.receive
        refute(raw.response.to_h.key?(:output))
        response = lane.get_final_response
        assert_equal(%w[one two], response.output[0].content.map(&:text))
        assert_equal("{\"x\":1}", response.output[1].arguments)
        assert_equal(unknown, response.output[2])
      end
    end
  end

  def test_received_output_item_mutation_does_not_change_final_response
    item = {
      id: "fc_1",
      type: "function_call",
      call_id: "call_1",
      name: "lookup",
      arguments: "{\"x\":1}",
      metadata: {values: ["original"]}
    }
    handler = lambda do |socket, _request|
      read(socket)
      write(socket, type: "response.output_item.done", sequence_number: 1, output_index: 0, item: item)
      write(socket, type: "response.completed", sequence_number: 2, response: {id: "resp_items", status: "completed"})
    end

    with_server(handler) do |client|
      OpenAI::Responses::Session.open(client: client, limits: limits(max_response_bytes: 1024)) do |session|
        lane = session.default
        lane.send_event(type: "response.create")
        raw = lane.receive
        raw.item.arguments.replace("x" * 2048)
        raw.item.to_h[:metadata][:values][0].replace("changed")
        raw.item.to_h[:metadata][:values] << "extra"
        response = lane.get_final_response
        assert_equal("{\"x\":1}", response.output[0].arguments)
        assert_equal(["original"], response.output[0].to_h[:metadata][:values])
        response.output[0].arguments.replace("final mutation")
        assert_equal("x" * 2048, raw.item.arguments)
      end
    end
  end

  def test_received_terminal_mutation_does_not_change_final_response
    %w[completed failed incomplete].each do |status|
      response = {
        id: "resp_terminal",
        status: status,
        output: [
          {
            id: "msg_1",
            type: "message",
            role: "assistant",
            status: "completed",
            content: [{type: "output_text", text: "original text", annotations: [], logprobs: []}]
          }
        ],
        future_details: {values: ["original"]}
      }
      handler = lambda do |socket, _request|
        read(socket)
        write(socket, type: "response.#{status}", sequence_number: 1, response: response)
      end

      with_server(handler) do |client|
        OpenAI::Responses::Session.open(client: client, limits: limits(max_response_bytes: 1024)) do |session|
          lane = session.default
          lane.send_event(type: "response.create")
          raw = lane.receive
          raw.response.id.replace("caller id")
          raw.response.output[0].content[0].text.replace("caller text")
          raw.response.to_h[:future_details][:values][0].replace("caller value")
          raw.response.to_h[:future_details][:values] << "extra"

          final = lane.get_final_response
          assert_equal(
            ["resp_terminal", status, "original text", {values: ["original"]}],
            [final.id, final.status.to_s, final.output[0].content[0].text, final.to_h[:future_details]]
          )
          final.id.replace("final id")
          final.output[0].content[0].text.replace("final text")
          final.to_h[:future_details][:values][0].replace("final value")
          assert_equal("caller id", raw.response.id)
          assert_equal("caller text", raw.response.output[0].content[0].text)
          assert_equal(["caller value", "extra"], raw.response.to_h[:future_details][:values])
        end
      end
    end
  end

  def test_large_payload_uses_caller_budget_without_changing_transport_defaults
    # Keep the existing >32 MiB compatibility probe; this is not an API maximum.
    size = (32 * 1024 * 1024) + 1
    handler = lambda do |socket, _request|
      read(socket)
      write(socket, type: "response.future", payload: "x" * size)
    end

    with_server(handler) do |client|
      OpenAI::Responses::Session
        .open(client: client, limits: limits(max_bytes: size * 2, max_bytes_per_lane: size * 2)) do |session|
          session.default.send_event(type: "response.create")
          assert_equal(size, session.default.receive.to_h[:payload].bytesize)
        end
    end

  ensure
    GC.start
  end

  def test_failed_restoration_closes_new_connection
    handler = -> (socket, _request) { assert_nil(socket.read) }
    with_server(handler) do |client|
      OpenAI::Responses::Session.open(client: client, limits: limits) do |session|
        assert_raises(ArgumentError) do
          session.reconnect(restore: -> (_current) { raise ArgumentError, "synthetic restore failure" })
        end

        assert_raises(OpenAI::Responses::SessionError) { session.lane("closed") }
      end
    end
  end

  def test_early_eof_is_not_a_final_response
    handler = -> (_socket, _request) { nil }
    with_server(handler, wait_for_close: false) do |client|
      OpenAI::Responses::Session.open(client: client, limits: limits) do |session|
        assert_raises(OpenAI::Responses::SessionError) { session.default.get_final_response }
      end
    end
  end

  def test_preview_keeps_partial_output_after_eof_but_never_reports_a_terminal
    handler = lambda do |socket, _request|
      assert_equal("response.create", read(socket)["type"])
      write(
        socket,
        type: "response.created",
        sequence_number: 0,
        response: {
          id: "resp_partial",
          output: [
            {type: "message", id: "msg", content: [{type: "output_text", text: "in", annotations: []}]}
          ]
        }
      )
      write(
        socket,
        type: "response.output_text.delta",
        sequence_number: 1,
        item_id: "msg",
        output_index: 0,
        content_index: 0,
        delta: "complete"
      )
    end

    with_server(handler, wait_for_close: false) do |client|
      OpenAI::Responses::Session.open(client: client, limits: limits) do |session|
        lane = session.default
        preview = OpenAI::Responses::IncrementalResponse.new
        lane.send_event(type: "response.create")
        preview.add(lane.receive)
        previous = preview.output
        preview.add(lane.receive)

        assert_raises(OpenAI::Responses::SessionError) { lane.receive }
        assert_equal(:provisional, preview.phase)
        assert_nil(preview.terminal_event)
        assert_equal("incomplete", preview.output.first.content.first.text)
        assert_equal("in", previous.first.content.first.text)
        assert_raises(OpenAI::Responses::SessionError) { lane.get_final_response }

        preview.reset
        assert_nil(preview.phase)
        assert_nil(preview.terminal_event)
        assert_nil(preview.output)
        assert_equal("in", previous.first.content.first.text)
      end
    end
  end

  def test_uncertain_write_fails_the_session_without_replay
    requests = []
    handler = lambda do |socket, _request|
      requests << read(socket)
    end

    with_server(handler) do |client|
      OpenAI::Responses::Session
        .open(client: client, limits: limits, transport: UncertainWriteTransport.new) do |session|
          assert_raises(OpenAI::Errors::ResponsesSendError) do
            session.default.send_event(type: "response.create", input: "accepted once")
          end

          assert_raises(OpenAI::Errors::ResponsesSendError) { session.default.receive }
        end
    end

    assert_equal(1, requests.length)
  end

  def test_known_unsent_validation_failure_allows_corrected_request
    handler = lambda do |socket, _request|
      assert_equal("corrected", read(socket)["input"])
      terminal(socket, nil)
    end

    with_server(handler) do |client|
      OpenAI::Responses::Session.open(client: client, limits: limits) do |session|
        cycle = []
        cycle << cycle
        assert_raises(OpenAI::Errors::ResponsesClientEventError) do
          session.default.send_event(type: "response.create", input: cycle)
        end

        assert_raises(OpenAI::Errors::ResponsesClientEventError) do
          session.default.send_event(type: "response.steer", previous_response_id: "resp_parent", input: cycle)
        end

        session.default.send_event(type: "response.create", input: "corrected")
        assert_equal("completed", session.default.get_final_response.status.to_s)
      end
    end
  end

  def test_invalid_raw_steering_does_not_block_fresh_lanes
    [{}, {previous_response_id: nil}].each do |fields|
      handler = lambda do |socket, _request|
        assert_equal("response.steer", read(socket)["type"])
        write(socket, type: "error", status: 400, error: {type: "invalid_request_error", message: "Missing parent"})
        assert_equal("response.create", read(socket)["type"])
        terminal(socket, "fresh")
      end

      with_server(handler) do |client|
        OpenAI::Responses::Session.open(client: client, limits: limits) do |session|
          session.default.send_event(type: "response.steer", input: "synthetic", **fields)
          assert_equal("error", session.default.receive.type.to_s)
          fresh = session.lane("fresh")
          fresh.send_event(type: "response.create")
          assert_equal("completed", fresh.get_final_response.status.to_s)
        end
      end
    end
  end

  def test_canceled_restoration_closes_the_replacement
    handler = -> (_socket, _request) { nil }
    with_server(handler) do |client|
      OpenAI::Responses::Session.open(client: client, limits: limits) do |session|
        restoring = Async::Queue.new
        blocker = Async::Queue.new
        task = Async::Task.current.async do
          session.reconnect(
            restore: -> (_current) {
              restoring.enqueue(true)
              blocker.dequeue
            }
          )
        end

        restoring.dequeue
        task.stop
        task.wait
        assert_raises(OpenAI::Responses::SessionError) { session.lane("closed") }
      end
    end
  end

  def test_lane_budget_counts_reserved_ids_until_reconnect
    with_server(-> (_socket, _request) { nil }) do |client|
      OpenAI::Responses::Session.open(client: client, limits: limits(max_lanes: 2)) do |session|
        lane = session.lane("one")
        assert_raises(OpenAI::Responses::BufferError) { session.lane("two") }
        assert_raises(ArgumentError) { session.lane("one") }
        lane.close
        assert_raises(OpenAI::Responses::BufferError) { session.lane("two") }
      end
    end
  end

  def test_invalid_lane_ids_do_not_consume_reserved_capacity
    with_server(-> (_socket, _request) { nil }) do |client|
      OpenAI::Responses::Session.open(client: client, limits: limits(max_lanes: 2)) do |session|
        [123, :named, "", "has space", "line\nbreak", "a" * 257].each do |stream_id|
          assert_raises(ArgumentError) { session.lane(stream_id) }
        end

        valid = ("a" * 253) + "_.-"
        assert_equal(valid, session.lane(valid).stream_id)
      end
    end
  end

  def test_lane_copies_mutable_caller_stream_id
    handler = lambda do |socket, _request|
      2.times do
        assert_equal("stable", read(socket)["stream_id"])
        terminal(socket, "stable")
      end
    end

    with_server(handler) do |client|
      OpenAI::Responses::Session.open(client: client, limits: limits(max_lanes: 2)) do |session|
        stream_id = +"stable"
        lane = session.lane(stream_id)
        stream_id.replace("changed by caller")
        assert_equal("stable", lane.stream_id)
        lane.send_event(type: "response.create")
        assert_equal("resp_stable", lane.get_final_response.id)
        lane.send_event(type: "response.create")
        assert_equal("resp_stable", lane.get_final_response.id)
        lane.close
        assert_raises(ArgumentError) { session.lane("stable") }
      end
    end
  end

  def test_lane_stream_id_cannot_be_mutated_through_accessor
    handler = lambda do |socket, _request|
      assert_equal("stable", read(socket)["stream_id"])
      terminal(socket, "stable")
    end

    with_server(handler) do |client|
      OpenAI::Responses::Session.open(client: client, limits: limits) do |session|
        lane = session.lane(+"stable")
        assert_raises(FrozenError) { lane.stream_id.replace("changed through accessor") }
        lane.send_event(type: "response.create")
        assert_equal("resp_stable", lane.get_final_response.id)
      end
    end
  end

  def test_http_only_transport_is_rejected_before_responses_credentials_or_upgrade
    arrivals = []
    with_server(-> (_socket, request) { arrivals << request.path }) do |client|
      native_http = OpenAI::NetHTTPClient.new { |_| flunk("HTTP transport policy must not be bypassed") }
      identity = OpenAI::Auth::WorkloadIdentity.new(
        identity_provider_id: "idp_synthetic",
        service_account_id: "sa_synthetic",
        provider: OpenAI::Auth::SubjectTokenProviders::K8sServiceAccountTokenProvider.new(
          token_path: "/synthetic-never-read"
        )
      )
      configured = client.with_options(api_key: nil, workload_identity: identity, http_client: native_http)
      inherited = configured.with_options(timeout: 2)
      inherited.workload_identity_auth.stub(:get_token, -> (**_options) { flunk("must reject before WIF read") }) do
        error = assert_raises(ArgumentError) { inherited.responses.connect { flunk("unexpected connection") } }
        assert_match(/HTTP.*transport.*WebSocket.*transport/i, error.message)
        invalid = assert_raises(ArgumentError) do
          inherited.responses.connect(transport: Object.new) { flunk("must not open a connection") }
        end

        assert_match(/transport must respond to open/, invalid.message)
      end

      assert_empty(arrivals)
    end
  end

  def test_explicit_responses_transport_can_be_used_with_separate_http_policy
    received = []
    handler = lambda do |socket, _request|
      received << read(socket)
      terminal(socket, nil, id: "resp_explicit")
    end

    with_server(handler) do |client|
      custom_http = OpenAI::NetHTTPClient.new { |_| flunk("WS must use the explicit WS transport") }
      configured = client.with_options(http_client: custom_http)
      transport = OpenAI::Responses::Transports::AsyncWebSocket.new
      OpenAI::Responses::Session.open(client: configured, limits: limits, transport: transport) do |session|
        session.default.send_event(type: "response.create", input: "explicit")
        assert_equal("resp_explicit", session.default.get_final_response.id)
      end
    end

    assert_equal(["explicit"], received.map { |request| request.fetch("input") })
  end

  def test_default_copies_and_explicit_http_reset_keep_the_default_responses_transport
    received = []
    handler = lambda do |socket, _request|
      received << read(socket)
      terminal(socket, nil)
    end

    with_server(handler) do |client|
      custom_http = OpenAI::NetHTTPClient.new { |_| flunk("reset client must no longer use this HTTP policy") }
      clients = [
        client.with_options(timeout: 2).with_options(default_headers: {"X-Test" => "copy"}),
        client.with_options(http_client: custom_http).with_options(http_client: nil)
      ]
      clients.each do |allowed|
        allowed.responses.connect do |connection|
          connection.response.create(input: "default")
          assert_equal("response.completed", connection.receive.type.to_s)
        end
      end
    end

    assert_equal(%w[default default], received.map { |request| request.fetch("input") })
  end

  private def limits(**overrides)
    OpenAI::Responses::SessionLimits.new(
      **{
        max_lanes: 8,
        max_events_per_lane: 32,
        max_events: 64,
        max_bytes_per_lane: 256_000,
        max_bytes: 512_000,
        max_response_bytes: 512_000
      }.merge(overrides)
    )
  end

  private def with_server(handler, headers: {}, wait_for_close: true, http_handler: nil)
    Sync do |task|
      task.with_timeout(15) do
        endpoint = Async::HTTP::Endpoint.parse("http://127.0.0.1:0")
        bound = endpoint.bound
        port = bound.sockets.first.local_address.ip_port
        failures = []
        app = lambda do |request|
          if http_handler && request.path == "/v1/responses/compact"
            http_handler.call(request)
          else
            Async::WebSocket::Adapters::HTTP.open(request) do |socket|
              handler.call(socket, request)
              if wait_for_close
                begin
                  assert_nil(socket.read)
                rescue IO::Stream::ConnectionResetError
                  # An intentional session abort can reset TCP with unread frames.
                  nil
                end
              end

            rescue EOFError, Protocol::WebSocket::ClosedError
              # The session aborts its owned reader when its block exits.
              nil
            rescue StandardError, Minitest::Assertion => error
              failures << error
            end
          end
        end

        server = Async::HTTP::Server.new(app, bound, protocol: endpoint.protocol, scheme: endpoint.scheme)
        server_task = server.run
        client = OpenAI::Client.new(
          api_key: "fake-key",
          base_url: "http://127.0.0.1:#{port}/v1",
          default_headers: headers
        )
        yield(client)
        task.yield
      ensure
        server_task&.stop
        bound&.close
        raise failures.first if failures && !failures.empty?
      end
    end
  end

  private def read(socket) = JSON.parse(socket.read.to_str)

  private def write(socket, **event)
    socket.write(Protocol::WebSocket::TextMessage.generate(event))
    socket.flush
  end

  private def terminal(socket, lane, status: "completed", id: "resp_#{lane || "default"}")
    event = {type: "response.#{status}", sequence_number: 1, response: {id: id, status: status, output: []}}
    event[:stream_id] = lane if lane
    write(socket, **event)
  end
end
