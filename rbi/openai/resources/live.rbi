# typed: strong

module OpenAI
  module Resources

    class Live

      include OpenAI::WebSocket::TypedResource

      extend T::Generic

      WebSocketClientEvent = type_member { {fixed: OpenAI::Live::ClientEvent::Variants} }
      WebSocketServerEvent = type_member {
        {fixed: T.any(OpenAI::Live::ServerEvent::Variants, T::Hash[Symbol, T.untyped])}
      }

      # @api private
      sig { params(query: T::Hash[T.untyped, T.untyped]).returns(T::Hash[Symbol, T.untyped]) }
      def __websocket_request(query: {})
      end

      # @api private
      sig { returns(T.untyped) }
      def __websocket_client_event
      end

      # @api private
      sig { returns(T.untyped) }
      def __websocket_server_event
      end

      sig { returns(OpenAI::Resources::Live::Sideband) }
      attr_reader :sideband

      sig { returns(OpenAI::Resources::Live::Forks) }
      attr_reader :forks

      sig { returns(OpenAI::Resources::Live::Sessions) }
      attr_reader :sessions

      # Create a Live WebRTC session. Start with the
      # [Live prompting guide](https://developers.openai.com/api/docs/guides/live-prompting).
      #
      # For video input on supported models, add a video track alongside audio on the
      # same WebRTC peer connection before calling `createOffer()`. Keep H.264 enabled
      # and pass the offer in `transport.sdp`. To start video later, negotiate a
      # `sendonly` video transceiver in the initial offer and attach the track with
      # `replaceTrack()`.
      sig {
        params(
          session: OpenAI::Live::MediaSessionConfig::OrHash,
          transport: OpenAI::Live::LiveCreateParams::Transport::OrHash,
          request_options: OpenAI::RequestOptions::OrHash
        )
          .returns(OpenAI::Models::Live::LiveCreateResponse)
      }
      def create(
        # Startup configuration for the Live session.
        session:,
        # WebRTC transport with the browser's SDP offer.
        transport:,
        request_options: {}
      )
      end

      # @api private
      sig { params(client: OpenAI::Client).returns(T.attached_class) }
      def self.new(client:)
      end
    end

  end
end
