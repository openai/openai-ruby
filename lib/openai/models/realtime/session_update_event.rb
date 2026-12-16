# frozen_string_literal: true

module OpenAI
  module Models
    module Realtime
      class SessionUpdateEvent < OpenAI::Internal::Type::BaseModel
        # @!attribute session
        #   Update the Realtime session. Choose either a realtime session or a transcription
        #   session.
        #
        #   @return [OpenAI::Models::Realtime::RealtimeSessionCreateRequest, OpenAI::Models::Realtime::RealtimeTranscriptionSessionCreateRequest]
        required :session, union: -> { OpenAI::Realtime::SessionUpdateEvent::Session }

        # @!attribute type
        #   The event type, must be `session.update`.
        #
        #   @return [Symbol, :"session.update"]
        required :type, const: :"session.update"

        # @!attribute event_id
        #   Optional client-generated ID used to identify this event. This is an arbitrary
        #   string that a client may assign. It will be passed back if there is an error
        #   with the event, but the corresponding `session.updated` event will not include
        #   it.
        #
        #   @return [String, nil]
        optional :event_id, String

        # @!method initialize(session:, event_id: nil, type: :"session.update")
        #   Send this event to update the session’s configuration. The client may send this
        #   event at any time to update any field except for `voice` and `model`. `voice`
        #   can be updated only if there have been no other audio outputs yet.
        #
        #   When the server receives a `session.update`, it will respond with a
        #   `session.updated` event showing the full, effective configuration. Omitted
        #   fields generally keep their current values. Switching a transcription session to
        #   `gpt-live-transcribe` disables voice activity detection even if you omit
        #   `audio.input.turn_detection`. To clear a field like `instructions`, pass an
        #   empty string. To clear a field like `tools`, pass an empty array. To clear a
        #   field like `turn_detection`, pass `null`.
        #
        #   To turn off input audio noise reduction, send this Realtime event:
        #
        #   ```json
        #   {
        #     "type": "session.update",
        #     "session": {
        #       "type": "realtime",
        #       "audio": { "input": { "noise_reduction": null } }
        #     }
        #   }
        #   ```
        #
        #   For a transcription session, use `"type":"transcription"` inside `session`.
        #   Omitting `audio.input.noise_reduction` from an update leaves its current setting
        #   unchanged.
        #
        #   This event sets an English language hint for live transcription and disables
        #   voice activity detection.
        #
        #   ```json
        #   {
        #     "type": "session.update",
        #     "session": {
        #       "type": "transcription",
        #       "audio": {
        #         "input": {
        #           "transcription": { "model": "gpt-live-transcribe", "languages": ["en"] },
        #           "turn_detection": null
        #         }
        #       }
        #     }
        #   }
        #   ```
        #
        #   @param session [OpenAI::Models::Realtime::RealtimeSessionCreateRequest, OpenAI::Models::Realtime::RealtimeTranscriptionSessionCreateRequest]
        #     Update the Realtime session. Choose either a realtime session or a transcription
        #     session.
        #
        #   @param event_id [String]
        #     Optional client-generated ID used to identify this event. This is an arbitrary
        #     string that a client may assign. It will be passed back if there is an error
        #     with the event, but the corresponding `session.updated` event will not include
        #     it.
        #
        #   @param type [Symbol, :"session.update"]
        #     The event type, must be `session.update`.

        # Update the Realtime session. Choose either a realtime session or a transcription
        # session.
        #
        # @see OpenAI::Models::Realtime::SessionUpdateEvent#session
        module Session
          extend OpenAI::Internal::Type::Union

          # Realtime session object configuration.
          variant -> { OpenAI::Realtime::RealtimeSessionCreateRequest }

          # Realtime transcription session object configuration.
          variant -> { OpenAI::Realtime::RealtimeTranscriptionSessionCreateRequest }

          # @!method self.variants
          #   @return [Array(OpenAI::Models::Realtime::RealtimeSessionCreateRequest, OpenAI::Models::Realtime::RealtimeTranscriptionSessionCreateRequest)]
        end
      end
    end
  end
end
