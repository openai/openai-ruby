# frozen_string_literal: true

module OpenAI
  module Errors
    # A disconnected send could not be retained within the caller's byte budget.
    class RealtimeQueueFullError < OpenAI::Errors::Error
      def initialize = super("Realtime send queue is full; event was not accepted.")
    end

    # Terminal recovery failure. Payloads are available only through explicit
    # accessors, never included in the message or default exception rendering.
    class RealtimeReconnectError < OpenAI::Errors::Error
      include OpenAI::Errors::DiagnosticSerialization

      attr_reader :unsent_messages, :uncertain_message

      # @api private
      def initialize(message:, unsent_messages: [], uncertain_message: nil)
        @unsent_messages = unsent_messages.dup.freeze
        @uncertain_message = uncertain_message
        super(message)
      end
    end

    # Raised when a Realtime WebSocket cannot be opened or used.
    class RealtimeConnectionError < OpenAI::Errors::WebSocketConnectionError
      include OpenAI::Errors::DiagnosticSerialization

      private def default_message = "Realtime WebSocket connection error."

      private def sanitized_error_url(url)
        safe = OpenAI::Internal::Logging.sanitized_uri(url, realtime: true)
        safe.to_s == url.to_s ? url : safe
      rescue ArgumentError, URI::Error
        URI("wss://redacted.invalid")
      end
    end

    # Raised when a Realtime WebSocket message cannot be parsed as a typed event.
    class RealtimeProtocolError < OpenAI::Errors::WebSocketProtocolError
      include OpenAI::Errors::DiagnosticSerialization

      # @return [String]
      attr_reader :data

      # @return [StandardError, nil]
      def cause = @cause.nil? ? super : @cause

      # @api private
      #
      # @param data [String]
      # @param cause [StandardError, nil]
      def initialize(data:, cause: nil)
        @data = data
        @cause = cause
        super("Invalid Realtime WebSocket event.")
      end
    end
  end
end
