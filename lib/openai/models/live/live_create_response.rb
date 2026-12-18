# frozen_string_literal: true

module OpenAI
  module Models
    module Live
      # @see OpenAI::Resources::Live#create
      class LiveCreateResponse < OpenAI::Internal::Type::BaseModel
        # @!attribute session
        #   The newly created Live session. Use its ID for session controls and sideband
        #   connections.
        #
        #   @return [OpenAI::Models::Live::LiveCreateResponse::Session]
        required :session, -> { OpenAI::Models::Live::LiveCreateResponse::Session }

        # @!attribute transport
        #   WebRTC transport with the SDP answer.
        #
        #   @return [OpenAI::Models::Live::LiveCreateResponse::Transport]
        required :transport, -> { OpenAI::Models::Live::LiveCreateResponse::Transport }

        # @!method initialize(session:, transport:)
        #   The created Live session identifier and WebRTC answer. Apply transport.sdp as
        #   the peer's remote answer and wait for session.started on the data channel before
        #   sending commands.
        #
        #   @param session [OpenAI::Models::Live::LiveCreateResponse::Session]
        #     The newly created Live session. Use its ID for session controls and sideband
        #     connections.
        #
        #   @param transport [OpenAI::Models::Live::LiveCreateResponse::Transport]
        #     WebRTC transport with the SDP answer.

        # @see OpenAI::Models::Live::LiveCreateResponse#session
        class Session < OpenAI::Internal::Type::BaseModel
          # @!attribute id
          #   Opaque session identifier. Preserve the returned value unchanged, including its
          #   prefix.
          #
          #   @return [String]
          required :id, String

          # @!method initialize(id:)
          #   The newly created Live session. Use its ID for session controls and sideband
          #   connections.
          #
          #   @param id [String]
          #     Opaque session identifier. Preserve the returned value unchanged, including its
          #     prefix.
        end

        # @see OpenAI::Models::Live::LiveCreateResponse#transport
        class Transport < OpenAI::Internal::Type::BaseModel
          # @!attribute sdp
          #   SDP offer in the request or SDP answer in the response. The offer must include
          #   audio. For video input, include a video media section with H.264 enabled in the
          #   initial offer.
          #
          #   @return [String]
          required :sdp, String

          # @!attribute type
          #   The transport used for the Live session. Always `webrtc`.
          #
          #   @return [Symbol, :webrtc]
          required :type, const: :webrtc

          # @!method initialize(sdp:, type: :webrtc)
          #   WebRTC transport with the SDP answer.
          #
          #   @param sdp [String]
          #     SDP offer in the request or SDP answer in the response. The offer must include
          #     audio. For video input, include a video media section with H.264 enabled in the
          #     initial offer.
          #
          #   @param type [Symbol, :webrtc]
          #     The transport used for the Live session. Always `webrtc`.
        end
      end
    end
  end
end
