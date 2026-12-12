# frozen_string_literal: true

module OpenAI
  module Models
    module Beta
      class AgentSessionExpiredEvent < OpenAI::Internal::Type::BaseModel
        # @!attribute event_id
        #   The unique ID of the event.
        #
        #   @return [String]
        required :event_id, String

        # @!attribute session
        #   The final session snapshot.
        #
        #   @return [OpenAI::Models::Beta::AgentSession]
        required :session, -> { OpenAI::Beta::AgentSession }

        # @!attribute type
        #   The type of the object. Always `agent.session.expired`.
        #
        #   @return [Symbol, :"agent.session.expired"]
        required :type, const: :"agent.session.expired"

        # @!attribute obfuscation
        #   Random alphanumeric padding. Present when stream obfuscation is enabled.
        #
        #   @return [String, nil]
        optional :obfuscation, String

        # @!method initialize(event_id:, session:, obfuscation: nil, type: :"agent.session.expired")
        #   Emitted before the stream closes when the session expires.
        #
        #   @param event_id [String]
        #     The unique ID of the event.
        #
        #   @param session [OpenAI::Models::Beta::AgentSession]
        #     The final session snapshot.
        #
        #   @param obfuscation [String]
        #     Random alphanumeric padding. Present when stream obfuscation is enabled.
        #
        #   @param type [Symbol, :"agent.session.expired"]
        #     The type of the object. Always `agent.session.expired`.
      end
    end
  end
end
