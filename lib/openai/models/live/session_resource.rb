# frozen_string_literal: true

module OpenAI
  module Models
    module Live
      class SessionResource < OpenAI::Internal::Type::BaseModel
        # @!attribute id
        #   The unique ID of the Live session. Use this ID for sideband connections,
        #   forking, and recording download.
        #
        #   @return [String]
        required :id, String

        # @!attribute expires_at
        #   The Unix timestamp, in seconds, at which the Live session expires.
        #
        #   @return [Integer]
        required :expires_at, Integer

        # @!attribute model
        #   The Live model. Required in the session configuration for every transport; do
        #   not pass it as a URL query parameter.
        #
        #   @return [String, Symbol, OpenAI::Models::Live::SessionResource::Model]
        required :model, union: -> { OpenAI::Live::SessionResource::Model }

        # @!attribute status
        #   The status of the session snapshot. Always `active`, including the final
        #   snapshot in session.closed; use the event type to determine that the session has
        #   closed.
        #
        #   @return [Symbol, :active]
        required :status, const: :active

        # @!attribute audio
        #   Startup audio configuration. Only primary WebSockets accept audio.format; WebRTC
        #   and SIP negotiate their media format. Voice and format are immutable after
        #   startup.
        #
        #   @return [OpenAI::Models::Live::SessionResource::Audio, nil]
        optional :audio, -> { OpenAI::Live::SessionResource::Audio }

        # @!attribute client
        #   Startup-only capabilities for an untrusted frontend attached to a unified WebRTC
        #   session. Trusted sideband connections are unaffected.
        #
        #   @return [OpenAI::Models::Live::ClientConfig, nil]
        optional :client, -> { OpenAI::Live::ClientConfig }

        # @!attribute delegation
        #   Who handles tasks delegated by the Live model. Omitted or null selects your
        #   application; use `responses` or `decisions` to delegate to the corresponding
        #   API.
        #
        #   @return [OpenAI::Models::Live::ClientDelegation, OpenAI::Models::Live::SessionResource::Delegation::Responses, OpenAI::Models::Live::SessionResource::Delegation::Decisions, nil]
        optional :delegation, union: -> { OpenAI::Live::SessionResource::Delegation }, nil?: true

        # @!attribute input
        #   Ordered text-only history supplied before startup. Supports developer, user, and
        #   assistant messages with one text part each; at most 128 messages and a
        #   configured rendered-token limit (8,192 by default).
        #
        #   @return [Array<OpenAI::Models::Live::InitialItem::Developer, OpenAI::Models::Live::InitialItem::User, OpenAI::Models::Live::InitialItem::Assistant>, nil]
        optional :input, -> { OpenAI::Internal::Type::ArrayOf[union: OpenAI::Live::InitialItem] }

        # @!attribute instructions
        #   Frontend instructions for voice, conversation, interruptions, and when to
        #   delegate. Start with the
        #   [Live prompting guide](https://developers.openai.com/api/docs/guides/live-prompting);
        #   put business rules and tool workflows in a separate
        #   [backend prompt](https://developers.openai.com/api/docs/guides/live-delegation#start-with-your-existing-backend-prompt).
        #   Limited to 16,384 client-supplied tokens. Omitted or blank instructions use
        #   server defaults. Immutable after startup.
        #
        #   @return [String, nil]
        optional :instructions, String, nil?: true

        # @!attribute safety_identifier
        #   A stable identifier for your end user, used for safety monitoring and abuse
        #   detection.
        #
        #   @return [String, nil]
        optional :safety_identifier, String, nil?: true

        # @!attribute speech_eagerness
        #   The speech eagerness resolved at session startup. Older snapshots may omit this
        #   field.
        #
        #   @return [Symbol, OpenAI::Models::Live::SpeechEagerness, nil]
        optional :speech_eagerness, enum: -> { OpenAI::Live::SpeechEagerness }

        # @!attribute store
        #   Whether to store the session for later forking and recording download. Defaults
        #   to false for new sessions.
        #
        #   @return [Boolean, nil]
        optional :store, OpenAI::Internal::Type::Boolean

        # @!attribute triggers
        #   At most one Decisions trigger per transcript event type. Triggers run
        #   independently of delegation. On update, omit triggers to keep the current
        #   configuration, send a list to replace it, or send an empty list to disable
        #   triggers.
        #
        #   @return [Array<OpenAI::Models::Live::DecisionTrigger>, nil]
        optional :triggers, -> { OpenAI::Internal::Type::ArrayOf[OpenAI::Live::DecisionTrigger] }

        # @!method initialize(id:, expires_at:, model:, audio: nil, client: nil, delegation: nil, input: nil, instructions: nil, safety_identifier: nil, speech_eagerness: nil, store: nil, triggers: nil, status: :active)
        #   The resolved Live session configuration and server-assigned session metadata.
        #
        #   @param id [String]
        #     The unique ID of the Live session. Use this ID for sideband connections,
        #     forking, and recording download.
        #
        #   @param expires_at [Integer]
        #     The Unix timestamp, in seconds, at which the Live session expires.
        #
        #   @param model [String, Symbol, OpenAI::Models::Live::SessionResource::Model]
        #     The Live model. Required in the session configuration for every transport; do
        #     not pass it as a URL query parameter.
        #
        #   @param audio [OpenAI::Models::Live::SessionResource::Audio]
        #     Startup audio configuration. Only primary WebSockets accept audio.format; WebRTC
        #     and SIP negotiate their media format. Voice and format are immutable after
        #     startup.
        #
        #   @param client [OpenAI::Models::Live::ClientConfig]
        #     Startup-only capabilities for an untrusted frontend attached to a unified WebRTC
        #     session. Trusted sideband connections are unaffected.
        #
        #   @param delegation [OpenAI::Models::Live::ClientDelegation, OpenAI::Models::Live::SessionResource::Delegation::Responses, OpenAI::Models::Live::SessionResource::Delegation::Decisions, nil]
        #     Who handles tasks delegated by the Live model. Omitted or null selects your
        #     application; use `responses` or `decisions` to delegate to the corresponding
        #     API.
        #
        #   @param input [Array<OpenAI::Models::Live::InitialItem::Developer, OpenAI::Models::Live::InitialItem::User, OpenAI::Models::Live::InitialItem::Assistant>]
        #     Ordered text-only history supplied before startup. Supports developer, user, and
        #     assistant messages with one text part each; at most 128 messages and a
        #     configured rendered-token limit (8,192 by default).
        #
        #   @param instructions [String, nil]
        #     Frontend instructions for voice, conversation, interruptions, and when to
        #     delegate. Start with the
        #     [Live prompting guide](https://developers.openai.com/api/docs/guides/live-prompting);
        #     put business rules and tool workflows in a separate
        #     [backend prompt](https://developers.openai.com/api/docs/guides/live-delegation#start-with-your-existing-backend-prompt).
        #     Limited to 16,384 client-supplied tokens. Omitted or blank instructions use
        #     server defaults. Immutable after startup.
        #
        #   @param safety_identifier [String, nil]
        #     A stable identifier for your end user, used for safety monitoring and abuse
        #     detection.
        #
        #   @param speech_eagerness [Symbol, OpenAI::Models::Live::SpeechEagerness]
        #     The speech eagerness resolved at session startup. Older snapshots may omit this
        #     field.
        #
        #   @param store [Boolean]
        #     Whether to store the session for later forking and recording download. Defaults
        #     to false for new sessions.
        #
        #   @param triggers [Array<OpenAI::Models::Live::DecisionTrigger>]
        #     At most one Decisions trigger per transcript event type. Triggers run
        #     independently of delegation. On update, omit triggers to keep the current
        #     configuration, send a list to replace it, or send an empty list to disable
        #     triggers.
        #
        #   @param status [Symbol, :active]
        #     The status of the session snapshot. Always `active`, including the final
        #     snapshot in session.closed; use the event type to determine that the session has
        #     closed.

        # The Live model. Required in the session configuration for every transport; do
        # not pass it as a URL query parameter.
        #
        # @see OpenAI::Models::Live::SessionResource#model
        module Model
          extend OpenAI::Internal::Type::Union

          variant String

          variant const: -> { OpenAI::Models::Live::SessionResource::Model::GPT_LIVE_1 }

          variant const: -> { OpenAI::Models::Live::SessionResource::Model::GPT_LIVE_1_1 }

          variant const: -> { OpenAI::Models::Live::SessionResource::Model::GPT_LIVE_1_2 }

          # @!method self.variants
          #   @return [Array(String, Symbol)]

          define_sorbet_constant!(:Variants) do
            T.type_alias { T.any(String, OpenAI::Live::SessionResource::Model::TaggedSymbol) }
          end

          # @!group

          # @deprecated Announced shutdown date: 2027-06-01. See
          # https://developers.openai.com/api/docs/deprecations for details and recommended
          # replacements.
          GPT_LIVE_1 = :"gpt-live-1"
          GPT_LIVE_1_1 = :"gpt-live-1.1"
          GPT_LIVE_1_2 = :"gpt-live-1.2"

          # @!endgroup
        end

        # @see OpenAI::Models::Live::SessionResource#audio
        class Audio < OpenAI::Internal::Type::BaseModel
          # @!attribute format_
          #   Audio encoding and sample rate for audio sent and received over a Live WebSocket
          #   connection. WebRTC and SIP negotiate their media format separately.
          #
          #   @return [OpenAI::Models::Live::AudioFormat::AudioPCM, OpenAI::Models::Live::AudioFormat::AudioPCMU, OpenAI::Models::Live::AudioFormat::AudioPCMA, nil]
          optional :format_, union: -> { OpenAI::Live::AudioFormat }, api_name: :format

          # @!attribute output
          #   Voice and gain settings for Live audio output.
          #
          #   @return [OpenAI::Models::Live::SessionResource::Audio::Output, nil]
          optional :output, -> { OpenAI::Live::SessionResource::Audio::Output }

          # @!method initialize(format_: nil, output: nil)
          #   Startup audio configuration. Only primary WebSockets accept audio.format; WebRTC
          #   and SIP negotiate their media format. Voice and format are immutable after
          #   startup.
          #
          #   @param format_ [OpenAI::Models::Live::AudioFormat::AudioPCM, OpenAI::Models::Live::AudioFormat::AudioPCMU, OpenAI::Models::Live::AudioFormat::AudioPCMA]
          #     Audio encoding and sample rate for audio sent and received over a Live WebSocket
          #     connection. WebRTC and SIP negotiate their media format separately.
          #
          #   @param output [OpenAI::Models::Live::SessionResource::Audio::Output]
          #     Voice and gain settings for Live audio output.

          # @see OpenAI::Models::Live::SessionResource::Audio#output
          class Output < OpenAI::Internal::Type::BaseModel
            # @!attribute gain_db
            #   Gain applied to the mixed output before recording and encoding, from -12 to +12
            #   dB. Defaults to 0 dB (unchanged). Negative values lower the volume. Positive
            #   values raise it, subject to peak limiting. Cannot change after startup.
            #
            #   @return [Float, nil]
            optional :gain_db, Float

            # @!attribute voice
            #   The voice used for Live speech, as a built-in voice name or a custom voice
            #   object containing its ID. Defaults to `marin` and cannot change after startup.
            #
            #   @return [String, Symbol, OpenAI::Models::Live::BuiltInVoice, OpenAI::Models::Live::CustomVoice, nil]
            optional :voice, union: -> { OpenAI::Live::SessionResource::Audio::Output::Voice }

            # @!method initialize(gain_db: nil, voice: nil)
            #   Voice and gain settings for Live audio output.
            #
            #   @param gain_db [Float]
            #     Gain applied to the mixed output before recording and encoding, from -12 to +12
            #     dB. Defaults to 0 dB (unchanged). Negative values lower the volume. Positive
            #     values raise it, subject to peak limiting. Cannot change after startup.
            #
            #   @param voice [String, Symbol, OpenAI::Models::Live::BuiltInVoice, OpenAI::Models::Live::CustomVoice]
            #     The voice used for Live speech, as a built-in voice name or a custom voice
            #     object containing its ID. Defaults to `marin` and cannot change after startup.

            # The voice used for Live speech, as a built-in voice name or a custom voice
            # object containing its ID. Defaults to `marin` and cannot change after startup.
            #
            # @see OpenAI::Models::Live::SessionResource::Audio::Output#voice
            module Voice
              extend OpenAI::Internal::Type::Union

              variant String

              # The voice used for Live speech, as a built-in voice name or a custom voice object containing its ID. Defaults to `marin` and cannot change after startup.
              variant enum: -> { OpenAI::Live::BuiltInVoice }

              variant -> { OpenAI::Live::CustomVoice }

              # @!method self.variants
              #   @return [Array(String, Symbol, OpenAI::Models::Live::BuiltInVoice, OpenAI::Models::Live::CustomVoice)]
            end
          end
        end

        # Who handles tasks delegated by the Live model. Omitted or null selects your
        # application; use `responses` or `decisions` to delegate to the corresponding
        # API.
        #
        # @see OpenAI::Models::Live::SessionResource#delegation
        module Delegation
          extend OpenAI::Internal::Type::Union

          discriminator :type

          # Delegate tasks to your application. The Live session emits delegation events that your backend handles.
          variant :client, -> { OpenAI::Live::ClientDelegation }

          # Delegate tasks to a Responses model managed by the Live session.
          variant :responses, -> { OpenAI::Live::SessionResource::Delegation::Responses }

          variant :decisions, -> { OpenAI::Live::SessionResource::Delegation::Decisions }

          class Responses < OpenAI::Internal::Type::BaseModel
            # @!attribute responses
            #   Backend model, prompt, and tools used when the Live session delegates a task to
            #   Responses.
            #
            #   @return [OpenAI::Models::Live::ResponsesDelegationConfig]
            required :responses, -> { OpenAI::Live::ResponsesDelegationConfig }

            # @!attribute type
            #   The delegation owner. Always `responses` for tasks handled by the Responses API.
            #
            #   @return [Symbol, :responses]
            required :type, const: :responses

            # @!attribute acknowledgement_delay_ms
            #   Milliseconds to wait before requesting an automatic spoken acknowledgement for a
            #   delegation. The model may still speak before this delay. Any commentary or
            #   thinking appended to the session cancels all pending acknowledgements, including
            #   those for other delegations. Defaults to 400 for Decisions sessions and 0
            #   (request immediately) for other sessions. Omission in a session update preserves
            #   the current value. Updates apply to subsequent delegations.
            #
            #   @return [Integer, nil]
            optional :acknowledgement_delay_ms, Integer

            # @!method initialize(responses:, acknowledgement_delay_ms: nil, type: :responses)
            #   Delegate tasks to a Responses model managed by the Live session.
            #
            #   @param responses [OpenAI::Models::Live::ResponsesDelegationConfig]
            #     Backend model, prompt, and tools used when the Live session delegates a task to
            #     Responses.
            #
            #   @param acknowledgement_delay_ms [Integer]
            #     Milliseconds to wait before requesting an automatic spoken acknowledgement for a
            #     delegation. The model may still speak before this delay. Any commentary or
            #     thinking appended to the session cancels all pending acknowledgements, including
            #     those for other delegations. Defaults to 400 for Decisions sessions and 0
            #     (request immediately) for other sessions. Omission in a session update preserves
            #     the current value. Updates apply to subsequent delegations.
            #
            #   @param type [Symbol, :responses]
            #     The delegation owner. Always `responses` for tasks handled by the Responses API.
          end

          class Decisions < OpenAI::Internal::Type::BaseModel
            # @!attribute decisions
            #
            #   @return [OpenAI::Models::Live::DecisionsDelegationConfig]
            required :decisions, -> { OpenAI::Live::DecisionsDelegationConfig }

            # @!attribute type
            #
            #   @return [Symbol, :decisions]
            required :type, const: :decisions

            # @!attribute acknowledgement_delay_ms
            #   Milliseconds to wait before requesting an automatic spoken acknowledgement for a
            #   delegation. The model may still speak before this delay. Any commentary or
            #   thinking appended to the session cancels all pending acknowledgements, including
            #   those for other delegations. Defaults to 400. Updates apply to subsequent
            #   delegations.
            #
            #   @return [Integer, nil]
            optional :acknowledgement_delay_ms, Integer

            # @!method initialize(decisions:, acknowledgement_delay_ms: nil, type: :decisions)
            #   @param decisions [OpenAI::Models::Live::DecisionsDelegationConfig]
            #
            #   @param acknowledgement_delay_ms [Integer]
            #     Milliseconds to wait before requesting an automatic spoken acknowledgement for a
            #     delegation. The model may still speak before this delay. Any commentary or
            #     thinking appended to the session cancels all pending acknowledgements, including
            #     those for other delegations. Defaults to 400. Updates apply to subsequent
            #     delegations.
            #
            #   @param type [Symbol, :decisions]
          end

          # @!method self.variants
          #   @return [Array(OpenAI::Models::Live::ClientDelegation, OpenAI::Models::Live::SessionResource::Delegation::Responses, OpenAI::Models::Live::SessionResource::Delegation::Decisions)]
        end
      end
    end
  end
end
