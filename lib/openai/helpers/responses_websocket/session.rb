# frozen_string_literal: true

module OpenAI
  module Responses
    BUFFER_COMMANDS = %w[content_part_buffer.create content_part_buffer.append content_part_buffer.delete].freeze
    private_constant :BUFFER_COMMANDS

    class SessionError < OpenAI::Errors::Error
      def cause = nil
    end

    class BufferError < SessionError
    end

    class StateLostError < SessionError
    end

    class RequestError < SessionError
      attr_reader :event

      # @api private
      def initialize(event)
        @event = event
        super("The Responses WebSocket request returned an error event.")
      end
    end

    # Explicit application budgets for an opt-in session, not service limits.
    # Bytes count serialized event data, not Ruby object or transport overhead.
    # max_lanes counts all registered IDs, including detached IDs, until reconnect.
    class SessionLimits
      attr_reader(
        :max_lanes,
        :max_events_per_lane,
        :max_events,
        :max_bytes_per_lane,
        :max_bytes,
        :max_response_bytes
      )

      def initialize(
        max_lanes:,
        max_events_per_lane:,
        max_events:,
        max_bytes_per_lane:,
        max_bytes:,
        max_response_bytes:
      )
        values = [max_lanes, max_events_per_lane, max_events, max_bytes_per_lane, max_bytes, max_response_bytes]
        unless values.all? { |value| value.is_a?(Integer) && value.positive? }
          raise ArgumentError, "Responses session limits must be positive integers."
        end

        @max_lanes, @max_events_per_lane, @max_events, @max_bytes_per_lane, @max_bytes, @max_response_bytes = values
        freeze
      end
    end

    # @api private
    class SessionAccumulator
      include OpenAI::WebSocket::Protocol

      attr_reader :final_response, :error

      def initialize(limit)
        @limit = limit
        @bytes = 0
        @items = {}
        @state = OpenAI::Helpers::Streaming::ResponseStreamState.new(text_format: nil, starting_after: 0)
        @decoder = OpenAI::Helpers::Streaming::ResponseEventDecoder.new(model: OpenAI::Responses::ResponseStreamEvent)
      end

      def add(event, bytes)
        type = event.type.to_s
        if type == "response.created"
          @bytes = 0
          @items.clear
          @final_response = nil
          @error = nil
          @state = OpenAI::Helpers::Streaming::ResponseStreamState.new(text_format: nil, starting_after: 0)
        end

        if type == "error"
          @error = RequestError.new(event)
          clear
          return
        end

        return if @error
        unless %w[response.created response.output_item.done response.completed response.failed response.incomplete]
            .include?(type)
          return
        end

        @bytes += bytes
        raise BufferError, "Response collection exceeded max_response_bytes." if @bytes > @limit

        if type == "response.output_item.done"
          # Retain wire data independently of the mutable event returned by receive.
          completed_item = OpenAI::Internal::Type::BaseModel.recursively_to_h(event.item, convert: false)
          @items[event.output_index] = parse_json(generate_json(completed_item))
        elsif %w[response.completed response.failed response.incomplete].include?(type)
          data = OpenAI::Internal::Type::BaseModel.recursively_to_h(event, convert: false)
          data = parse_json(generate_json(data))
          response = data.fetch(:response)
          if response[:output].nil?
            response = response.merge(output: @items.sort.map { |_index, item| item.to_h })
            data = data.merge(response: response)
          end

          decoded = @decoder.decode(data)
          if type == "response.completed"
            @state.handle_event(decoded)
            @final_response = @state.completed_response
          else
            @final_response = decoded.response
          end

          clear
        else
          data = OpenAI::Internal::Type::BaseModel.recursively_to_h(event, convert: false)
          @state.handle_event(@decoder.decode(data))
        end

      rescue StandardError, SystemStackError => error
        @error = error.is_a?(SessionError) ? error : SessionError.new("Could not collect the Responses final response.")
        clear
      end

      private def clear
        @state = nil
        @items.clear
        @bytes = 0
      end
    end

    # One routed consumer. Canceling its wait never cancels the socket reader.
    class SessionLane
      attr_reader :stream_id

      # @api private
      def initialize(session, stream_id, pending_steers)
        @session = session
        @stream_id = stream_id
        @queue = []
        @bytes = 0
        @closed = false
        @receiving = false
        @in_flight = false
        # Admission waits for consumption. Error attribution follows the wire,
        # even if the consumer has not drained an earlier terminal event.
        @awaiting_terminal = false
        @pending_buffer_ids = nil
        @pending_buffer_commands = 0
        @buffer_commands_before_create = 0
        @pending_steers = pending_steers
        @response_id = nil
        @required_input = {}
        @changed = Async::Condition.new
        @accumulator = SessionAccumulator.new(session.limits.max_response_bytes)
      end

      def send_event(event)
        @session.assert_owner!
        raise @detached_error if @detached_error
        raise SessionError, "The Responses lane is detached." if @closed

        data = @session.encode_client_event(event)
        type = data[:type]
        buffer_command = BUFFER_COMMANDS.include?(type.to_s)
        if type.to_s == "response.create" || buffer_command
          key = data.key?("stream_id") ? "stream_id" : :stream_id
          if data.key?(key) && data[key] != @stream_id
            raise ArgumentError, "The command stream_id does not match its lane."
          end

          data[key] = @stream_id unless @stream_id.nil?
        end

        if type.to_s == "response.create"
          queued_response = @queue.any? do |queued_event, _bytes, _raw, buffer_error|
            buffer_error == :ambiguous ||
              (queued_event.type.to_s == "response.created" && queued_event.to_h[:stream_id] == @stream_id)
          end

          pending = @pending_steers[@response_id]
          if @in_flight ||
              queued_response ||
              (pending && pending[:count].positive? && !required_input_continuation?(data))
            raise SessionError, "Consume the current response before sending another create on this lane."
          end

          @pending_buffer_ids = referenced_buffers(data[:input])
          @accumulator = SessionAccumulator.new(@session.limits.max_response_bytes)
          @buffer_commands_before_create = @pending_buffer_commands
          @in_flight = true
          @awaiting_terminal = true
        elsif buffer_command
          @pending_buffer_commands += 1
        elsif type.to_s == "response.steer" &&
            (steer_parent = data[:previous_response_id]).is_a?(String) &&
            !steer_parent.empty?
          @pending_steers[steer_parent] ||= {count: 0, outcomes: {}, unanswered: 0, acknowledged: {}, token: Object.new}
          pending = @pending_steers[steer_parent]
          pending[:count] += 1
          pending[:unanswered] += 1
        end

        @session.send_event(data)
      rescue OpenAI::Errors::ResponsesClientEventError
        @pending_buffer_commands -= 1 if buffer_command
        if type.to_s == "response.create"
          @pending_buffer_ids = nil
          @in_flight = false
          @awaiting_terminal = false
        end

        if type.to_s == "response.steer" && pending
          pending[:count] -= 1
          pending[:unanswered] -= 1
          @pending_steers.delete(steer_parent) if pending[:count].zero? && pending[:outcomes].empty?
        end

        raise
      end

      def receive
        @session.assert_owner!
        raise SessionError, "This Responses lane already has a consumer." if @receiving

        @receiving = true
        begin
          loop do
            raise @detached_error if @detached_error
            raise SessionError, "The Responses lane is detached." if @closed

            unless @queue.empty?
              event, bytes, raw_command_sent, buffer_error, reservation = @queue.shift
              @bytes -= bytes
              @session.consumed(bytes)
              consume_steer(event, reservation) if reservation
              # Unregistered named streams remain available for raw inspection,
              # without changing the default lane's response state.
              if event.to_h[:stream_id] == @stream_id
                return event if buffer_error == :command && (@in_flight || @response_id || @accumulator.error)

                # Prior raw commands leave generic errors uncorrelated. Use the
                # receipt-time snapshot, so later commands cannot change attribution.
                if buffer_error == :ambiguous ||
                    (event.type.to_s == "error" &&
                      buffer_error.nil? &&
                      @stream_id.nil? &&
                      @in_flight &&
                      event.to_h[:sequence_number].nil? &&
                      raw_command_sent)
                  discard(RequestError.new(event))
                  @session.detach(self)
                  return event
                end

                @accumulator.add(event, bytes)
                if event.type.to_s == "response.created"
                  @in_flight = true
                  @pending_steers.delete(@response_id) if @response_id != event.response.id
                  @response_id = event.response.id.dup.freeze
                  @required_input.clear
                elsif %w[response.completed response.failed response.incomplete error].include?(event.type.to_s)
                  @in_flight = false
                  if event.type.to_s == "error"
                    @required_input.clear
                  else
                    @required_input = required_input_keys(@accumulator.final_response)
                    @response_id = event.response.id.dup.freeze
                  end
                end
              end

              return event
            end

            @session.check_reader!
            @changed.wait
          end

        ensure
          @receiving = false
        end
      end

      # Keep only the IDs from the encoded create until response.created or rejection.
      private def referenced_buffers(input)
        ids = {}
        return ids unless input.is_a?(Array)

        input.each do |item|
          next unless item.is_a?(Hash) && item[:content].is_a?(Array)

          item[:content].each do |part|
            next unless part.is_a?(Hash) && part[:type].to_s == "content_part_buffer_reference"

            id = part[:buffer_id]
            # An ID-less reference cannot be matched to a create rejection.
            unless (id.is_a?(String) || id.is_a?(Symbol)) && !id.to_s.empty?
              raise OpenAI::Errors::ResponsesClientEventError.new
            end

            ids[id.to_s] = true
          end
        end

        ids
      end

      # Attribute IDs on arrival, including across lanes. A queued event must
      # never spend a future submission or a replacement parent's reservation.
      private def reserve_steer(event)
        type = event.type.to_s
        return unless %w[response.steer.accepted response.steer.pending response.steer.failed].include?(type)

        steer = event.to_h[:steer]
        return unless steer.is_a?(Hash) || steer.is_a?(OpenAI::Internal::Type::BaseModel)
        submission = steer.to_h
        pending = @pending_steers[submission[:previous_response_id]]
        return unless pending

        id = submission[:id]
        failed = type == "response.steer.failed"
        return unless id.is_a?(String) || (failed && id.nil?)

        previous = pending[:acknowledged][id]
        unless previous
          return unless pending[:unanswered].positive?
          pending[:unanswered] -= 1
        end

        return if previous == :failed || (previous == :pending && !failed)
        if type == "response.steer.accepted"
          pending[:acknowledged][id] = :accepted
          return
        end

        pending[:acknowledged][id] = failed ? :failed : :pending if id
        [pending[:token], previous != :pending]
      end

      private def consume_steer(event, reservation)
        token, release = reservation
        parent = event.steer.previous_response_id
        pending = @pending_steers[parent]
        return unless pending && pending[:token].equal?(token)

        id = event.steer.id
        if event.type.to_s == "response.steer.failed"
          pending[:outcomes].delete(id)
        elsif pending[:acknowledged][id] == :pending
          pending[:outcomes][id] = true
        end

        pending[:count] -= 1 if release
        @pending_steers.delete(parent) if pending[:count].zero? && pending[:outcomes].empty?
      end

      # Attribute replies on receipt, before a later send can change their meaning.
      # A steer may fail validation before it receives an ID. Only release
      # a reservation when the error can belong to a single parent.
      private def classify_steer_error(event)
        unanswered = @pending_steers.select { |_parent, pending| pending[:unanswered].positive? }
        return if unanswered.empty?
        return :competing if @awaiting_terminal || !unanswered.one? || event.to_h[:sequence_number]

        error = error_fields(event.to_h[:error]) || {}
        if error[:misalignment] || error[:code] == "buffer_not_found" || error_fields(error[:details])
          return :competing
        end

        unless error[:param] == "previous_response_id" || (error[:param].nil? && @pending_buffer_commands.zero?)
          return :competing
        end

        parent, pending = unanswered.first
        pending[:unanswered] -= 1
        pending[:count] -= 1
        @pending_steers.delete(parent) if pending[:count].zero? && pending[:outcomes].empty?
        :command
      end

      private def consume_buffer_reply(event, raw_command_sent)
        kind = event.type.to_s
        if kind == "error"
          data = event.to_h
          return unless data[:sequence_number].nil?

          # A control can fail validation without any buffer metadata. Only
          # controls sent before a pending create take priority over its rejection.
          earlier = @pending_buffer_ids ? @buffer_commands_before_create : @pending_buffer_commands
          error = error_fields(data[:error]) || {}
          details = error_fields(error[:details])
          param = error[:param]
          buffer_context = details || param == "buffer_id" || error[:code] == "buffer_not_found"
          if !buffer_context
            return if earlier.zero? || error[:misalignment]

            # A steer sent from any lane can fail on the default lane. Do not
            # consume a buffer reply for an unrelated or ambiguous error.
            buffer_field = param == "data" ||
              param == "content" ||
              (param.is_a?(String) && param.start_with?("content."))
            unless buffer_field
              return unless [nil, "type", "stream_id"].include?(param)
              # Even an idle lane cannot safely carry an uncertain reservation
              # into a new create. The next rejection might be swallowed.
              return :ambiguous if @stream_id.nil? && raw_command_sent
            end
          elsif earlier.zero? && @pending_buffer_ids && !@pending_buffer_ids.empty?
            id = details&.fetch(:buffer_id, nil)
            return :create if !id.is_a?(String) || @pending_buffer_ids.key?(id)
          end
        elsif !%w[content_part_buffer.created content_part_buffer.appended content_part_buffer.deleted].include?(kind)
          return
        end

        @pending_buffer_commands -= 1 if @pending_buffer_commands.positive?
        @buffer_commands_before_create -= 1 if @buffer_commands_before_create.positive?
        :command if kind == "error"
      end

      # Even an empty details object identifies a buffer error. Best-effort parsing
      # can leave malformed metadata untouched, so keep it distinct from {}.
      private def error_fields(value)
        value.to_h if value.is_a?(Hash) || value.is_a?(OpenAI::Internal::Type::BaseModel)
      end

      private def required_input_continuation?(data)
        return false unless data[:previous_response_id] == @response_id

        input = data[:input]
        return false unless input.is_a?(Array) && !input.empty?

        keys = input.map do |item|
          return false unless item.is_a?(Hash)

          case item[:type].to_s
          when "video_metadata_call_output"
            # Only hosted metadata can use a diagnostic or omit the frame rate.
            output = item[:output]
            return false unless output.is_a?(Hash)

            fps = output[:source_fps]
            return false unless (fps.is_a?(Integer) || fps.is_a?(Float)) && fps.finite? && fps.positive?
          when "video_read_call_output"
            return false unless item[:status].to_s == "completed"
            return false unless item[:output].is_a?(String) || item[:output].is_a?(Hash)
          end

          required_input_key(item)
        end

        keys.uniq.length == keys.length && keys.all? { |key| @required_input.key?(key) }
      end

      private def required_input_key(data)
        type = data[:type].to_s
        id = case type
        when
            "function_call_output",
            "custom_tool_call_output",
            "computer_call_output",
            "shell_call_output",
            "apply_patch_call_output"
          data[:call_id]
        when "tool_search_output", "video_read_call_output"
          data[:call_id] if data[:execution].to_s == "client"
        when "video_metadata_call_output"
          data[:call_id] if data.fetch(:execution, "client").to_s == "client"
        when "mcp_approval_response"
          data[:approval_request_id]
        end

        [type, id] if id.is_a?(String) && !id.empty?
      end

      private def client_video_read?(call, tools)
        return false unless call[:status].to_s == "completed"
        return call[:execution].to_s == "client" if call.key?(:execution)

        # Without execution, require both a local ID and an unambiguous client tool.
        id = call[:video_id]
        return false unless id.is_a?(String) && !id.empty? && call[:file_id].nil?

        reads = tools.select { |tool| tool.to_h[:type].to_s == "video_read" }
        reads.one? && reads.first.to_h[:execution].to_s == "client"
      end

      private def required_input_keys(response)
        items = response&.output || []
        required = {}
        items.each do |item|
          data = item.to_h
          type = data[:type].to_s
          next if type != "mcp_approval_request" && data[:status] && data[:status].to_s != "completed"

          result_type = case type
          when "function_call", "custom_tool_call", "computer_call", "apply_patch_call"
            "#{type}_output"
          when "shell_call"
            "shell_call_output" if data[:environment].to_h[:type].to_s == "local"
          when "tool_search_call"
            "tool_search_output" if data[:execution].to_s == "client"
          when "video_metadata_call"
            "video_metadata_call_output" if data[:execution].to_s == "client"
          when "video_read_call"
            "video_read_call_output" if client_video_read?(data, response.tools || [])
          when "mcp_approval_request"
            "mcp_approval_response"
          end

          next unless result_type

          id = data[type == "mcp_approval_request" ? :id : :call_id]
          # Retain only detached IDs when get_final_response releases its collector.
          required[[result_type, id.dup.freeze]] = true if id.is_a?(String) && !id.empty?
        end

        items.each { |item| required.delete(required_input_key(item.to_h)) }
        required
      end

      def get_final_response
        @session.assert_owner!
        loop do
          raise @accumulator.error if @accumulator.error
          if (response = @accumulator.final_response)
            @accumulator = SessionAccumulator.new(@session.limits.max_response_bytes)
            return response
          end

          receive
        end
      end

      def close
        @session.assert_owner!
        @session.detach(self)
        nil
      end

      # @api private
      def enqueue(event, bytes, raw_command_sent = false)
        return if @closed

        limits = @session.limits
        if @queue.length >= limits.max_events_per_lane || @bytes + bytes > limits.max_bytes_per_lane
          raise BufferError, "The Responses lane exceeded its buffered event budget."
        end

        buffer_error = nil
        if event.to_h[:stream_id] == @stream_id
          if !raw_command_sent && @stream_id.nil? && event.type.to_s == "error"
            # Preserve attribution while queued. A later create must not
            # consume this rejection as its own terminal error.
            steer_error = classify_steer_error(event)
            raw_command_sent = steer_error == :competing
            buffer_error = :command if steer_error == :command
          end

          buffer_error ||= consume_buffer_reply(event, raw_command_sent)
          if buffer_error != :command &&
              %w[response.created response.completed response.failed response.incomplete error].include?(
                event.type.to_s
              )
            @pending_buffer_ids = nil
            @awaiting_terminal = event.type.to_s == "response.created"
          end
        end

        @queue << [event, bytes, raw_command_sent, buffer_error, reserve_steer(event)]
        @bytes += bytes
        @changed.signal
        true
      end

      # @api private
      def discard(error = nil)
        return if @closed

        @closed = true
        @detached_error = error
        @pending_buffer_ids = nil
        @queue.each { |_event, bytes| @session.consumed(bytes) }
        @queue.clear
        @bytes = 0
        @accumulator = SessionAccumulator.new(@session.limits.max_response_bytes)
        @required_input.clear
        @changed.signal
      end

      # @api private
      def wake = @changed.signal
    end

    # Owns one connection and one Async reader. Use only its lanes to receive.
    class Session
      include OpenAI::WebSocket::Protocol

      attr_reader :limits, :default

      def self.open(
        client:,
        limits:,
        request_options: nil,
        websocket_base_url: nil,
        transport: nil,
        transport_options: {}
      )
        raise ArgumentError, "A block is required to open a Responses session." unless block_given?

        begin
          require "async"
          require "async/queue"
          require "async/condition"

        rescue LoadError
          raise OpenAI::Errors::Error, "Responses sessions require the async gem.", cause: nil
        end

        Sync do |task|
          session = new(
            task: task,
            client: client,
            limits: limits,
            request_options: request_options,
            websocket_base_url: websocket_base_url,
            transport: transport,
            transport_options: transport_options
          )
          begin
            session.start
            yield(session)
          ensure
            pending_error = $ERROR_INFO
            begin
              session.close
            rescue StandardError
              raise if pending_error.nil?
            end
          end
        end
      end

      # @api private
      def initialize(task:, client:, limits:, request_options:, websocket_base_url:, transport:, transport_options:)
        @task = task
        @client = client
        @limits = limits
        @request_options = request_options
        @websocket_base_url = websocket_base_url
        @transport = transport
        @transport_options = transport_options
        @owner = Thread.current
        @lanes = {}
        @lane_ids = {}
        # Steering targets a response ID, independently of the lane sending the command.
        @pending_steers = {}
        @events = 0
        @bytes = 0
        @closed = false
        @default = lane(nil)
      end

      def lane(stream_id)
        assert_owner!
        raise SessionError, "The Responses session is closed." if @closed

        unless stream_id.nil? || (stream_id.is_a?(String) && /\A[A-Za-z0-9_.-]{1,256}\z/.match?(stream_id))
          raise ArgumentError, "Invalid Responses WebSocket stream ID."
        end

        stream_id = stream_id&.dup&.freeze
        raise ArgumentError, "The Responses lane is already registered." if @lane_ids.key?(stream_id)
        raise BufferError, "The Responses session exceeded max_lanes." if @lane_ids.length >= @limits.max_lanes

        value = SessionLane.new(self, stream_id, @pending_steers)
        @lane_ids[stream_id] = true
        @lanes[stream_id] = value
      end

      # Replace the transport explicitly; old lane state is lost, never replayed.
      # The restore callback registers new lanes and supplies application state.
      def reconnect(restore:, client: @client, request_options: @request_options)
        assert_owner!
        raise SessionError, "The Responses session is closed." if @closed
        raise SessionError, "The Responses session is already reconnecting." if @reconnecting

        @reconnecting = true
        restored = false
        begin
          @lanes.each_value { |value|
            value.discard(
              StateLostError.new("The Responses connection was replaced; restore application state explicitly.")
            )
          }
          stop_reader
          @lanes.clear
          @lane_ids.clear
          @pending_steers.clear
          @default = lane(nil)
          @client = client
          @request_options = request_options
          start
          restore.call(self)
          restored = true
          self
        ensure
          close unless restored
          @reconnecting = false
        end
      end

      def close
        assert_owner!
        return if @closed

        @closed = true
        stop_reader
        @lanes.each_value(&:discard)
        @lanes.clear
        @lane_ids.clear
        @pending_steers.clear
        nil
      end

      # @api private
      def start
        @ended = false
        @error = nil
        @raw_command_sent = false
        generation = @generation = Object.new
        ready = Async::Queue.new
        opened = false
        @reader = @task.async do
          begin
            @client
              .responses
              .connect(
                request_options: @request_options,
                websocket_base_url: @websocket_base_url,
                transport: @transport,
                transport_options: @transport_options
              ) do |connection|
                @connection = connection
                opened = true
                ready.enqueue(true)
                connection.each { |event| dispatch(event) }
              end

          rescue StandardError => error
            @error = error if @generation.equal?(generation)
          ensure
            @ended = true if @generation.equal?(generation)
            ready.enqueue(false) unless opened
            @lanes.each_value(&:wake)
          end
        end

        raise @error || SessionError.new("The Responses connection did not open.") unless ready.dequeue
        nil
      end

      # @api private
      def encode_client_event(event)
        assert_owner!
        @connection.encode_client_event(event)
      end

      # @api private
      def send_event(event)
        assert_owner!
        check_reader!
        prior_raw_command_sent = @raw_command_sent
        type = event[:type].to_s
        tracked = type == "response.steer" && @pending_steers.key?(event[:previous_response_id])
        @raw_command_sent = true unless tracked || type == "response.create" || BUFFER_COMMANDS.include?(type)
        @connection.send_event(event)
      rescue OpenAI::Errors::ResponsesClientEventError
        @raw_command_sent = prior_raw_command_sent
        raise
      rescue OpenAI::Errors::ResponsesSendError => error
        @error = error
        raise
      ensure
        if @connection.poisoned?
          @error ||= OpenAI::Errors::ResponsesSendError.new(url: @connection.url)
          stop_reader
        end
      end

      # @api private
      def check_reader!
        raise @error if @error
        raise SessionError, "The Responses connection closed before another event arrived." if @closed || @ended
      end

      # @api private
      def assert_owner!
        raise SessionError, "Responses sessions are single-thread owned." unless Thread.current.equal?(@owner)
      end

      # @api private
      def consumed(bytes)
        @events -= 1
        @bytes -= bytes
      end

      # @api private
      def detach(value)
        @lanes.delete(value.stream_id) if @lanes[value.stream_id].equal?(value)
        value.discard
      end

      private def dispatch(event)
        data = event.to_h
        value = @lanes.fetch(data[:stream_id], @lanes[nil])
        return unless value

        bytes = generate_json(data).bytesize
        if @events >= @limits.max_events || @bytes + bytes > @limits.max_bytes
          raise BufferError, "The Responses session exceeded its buffered event budget."
        end

        @events += 1
        @bytes += bytes
        begin
          consumed(bytes) unless value.enqueue(event, bytes, @raw_command_sent)
        rescue StandardError
          consumed(bytes)
          raise
        end

      rescue SystemStackError
        raise SessionError, "Could not buffer the Responses WebSocket event.", cause: nil
      end

      private def stop_reader
        @reader&.stop
        @reader&.wait
      end
    end
  end
end
