# frozen_string_literal: true

module OpenAI
  module Models
    module Live
      class MediaSessionConfig < OpenAI::Internal::Type::BaseModel
        # @!attribute model
        #   The Live model. Required in the session configuration for every transport; do
        #   not pass it as a URL query parameter.
        #
        #   @return [String, Symbol, OpenAI::Models::Live::MediaSessionConfig::Model]
        required :model, union: -> { OpenAI::Live::MediaSessionConfig::Model }

        # @!attribute audio
        #   Startup audio configuration. WebRTC and SIP negotiate their audio format on the
        #   media transport.
        #
        #   @return [OpenAI::Models::Live::MediaSessionConfig::Audio, nil]
        optional :audio, -> { OpenAI::Live::MediaSessionConfig::Audio }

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
        #   @return [OpenAI::Models::Live::ClientDelegation, OpenAI::Models::Live::MediaSessionConfig::Delegation::Responses, OpenAI::Models::Live::MediaSessionConfig::Delegation::Decisions, nil]
        optional :delegation, union: -> { OpenAI::Live::MediaSessionConfig::Delegation }, nil?: true

        # @!attribute idle_timeout_s
        #   Whole seconds of inactivity after which a Live WebRTC or SIP session with a
        #   speech wake policy pauses inference. The connection and conversation history are
        #   retained. Omit to keep inference active after the first wake until the session
        #   ends.
        #
        #   @return [Integer, nil]
        optional :idle_timeout_s, Integer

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
        #   How readily the model starts speaking during a pause. Defaults to `medium`. With
        #   `low`, the model gives the caller more time to continue speaking. With `high`,
        #   the model may reply sooner or interrupt a caller who pauses to think. Immutable
        #   after startup.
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

        # @!attribute wake_policy
        #   Starts inference when microphone speech is detected.
        #
        #   @return [OpenAI::Models::Live::MediaSessionConfig::WakePolicy, nil]
        optional :wake_policy, -> { OpenAI::Live::MediaSessionConfig::WakePolicy }

        # @!method initialize(model:, audio: nil, client: nil, delegation: nil, idle_timeout_s: nil, input: nil, instructions: nil, safety_identifier: nil, speech_eagerness: nil, store: nil, triggers: nil, wake_policy: nil)
        #   Startup configuration for a Live media session. Follow the
        #   [Live prompting guide](https://developers.openai.com/api/docs/guides/live-prompting)
        #   when writing frontend instructions and the backend prompt under
        #   delegation.responses.instructions.
        #
        #   @param model [String, Symbol, OpenAI::Models::Live::MediaSessionConfig::Model]
        #     The Live model. Required in the session configuration for every transport; do
        #     not pass it as a URL query parameter.
        #
        #   @param audio [OpenAI::Models::Live::MediaSessionConfig::Audio]
        #     Startup audio configuration. WebRTC and SIP negotiate their audio format on the
        #     media transport.
        #
        #   @param client [OpenAI::Models::Live::ClientConfig]
        #     Startup-only capabilities for an untrusted frontend attached to a unified WebRTC
        #     session. Trusted sideband connections are unaffected.
        #
        #   @param delegation [OpenAI::Models::Live::ClientDelegation, OpenAI::Models::Live::MediaSessionConfig::Delegation::Responses, OpenAI::Models::Live::MediaSessionConfig::Delegation::Decisions, nil]
        #     Who handles tasks delegated by the Live model. Omitted or null selects your
        #     application; use `responses` or `decisions` to delegate to the corresponding
        #     API.
        #
        #   @param idle_timeout_s [Integer]
        #     Whole seconds of inactivity after which a Live WebRTC or SIP session with a
        #     speech wake policy pauses inference. The connection and conversation history are
        #     retained. Omit to keep inference active after the first wake until the session
        #     ends.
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
        #     How readily the model starts speaking during a pause. Defaults to `medium`. With
        #     `low`, the model gives the caller more time to continue speaking. With `high`,
        #     the model may reply sooner or interrupt a caller who pauses to think. Immutable
        #     after startup.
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
        #   @param wake_policy [OpenAI::Models::Live::MediaSessionConfig::WakePolicy]
        #     Starts inference when microphone speech is detected.

        # The Live model. Required in the session configuration for every transport; do
        # not pass it as a URL query parameter.
        #
        # @see OpenAI::Models::Live::MediaSessionConfig#model
        module Model
          extend OpenAI::Internal::Type::Union

          variant String

          variant const: -> { OpenAI::Models::Live::MediaSessionConfig::Model::GPT_LIVE_1 }

          variant const: -> { OpenAI::Models::Live::MediaSessionConfig::Model::GPT_LIVE_1_1 }

          variant const: -> { OpenAI::Models::Live::MediaSessionConfig::Model::GPT_LIVE_1_2 }

          # @!method self.variants
          #   @return [Array(String, Symbol)]

          define_sorbet_constant!(:Variants) do
            T.type_alias { T.any(String, OpenAI::Live::MediaSessionConfig::Model::TaggedSymbol) }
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

        # @see OpenAI::Models::Live::MediaSessionConfig#audio
        class Audio < OpenAI::Internal::Type::BaseModel
          # @!attribute output
          #   Choose the voice and output gain before starting the Live session.
          #
          #   @return [OpenAI::Models::Live::MediaSessionConfig::Audio::Output, nil]
          optional :output, -> { OpenAI::Live::MediaSessionConfig::Audio::Output }

          # @!method initialize(output: nil)
          #   Startup audio configuration. WebRTC and SIP negotiate their audio format on the
          #   media transport.
          #
          #   @param output [OpenAI::Models::Live::MediaSessionConfig::Audio::Output]
          #     Choose the voice and output gain before starting the Live session.

          # @see OpenAI::Models::Live::MediaSessionConfig::Audio#output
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
            optional :voice, union: -> { OpenAI::Live::MediaSessionConfig::Audio::Output::Voice }

            # @!method initialize(gain_db: nil, voice: nil)
            #   Choose the voice and output gain before starting the Live session.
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
            # @see OpenAI::Models::Live::MediaSessionConfig::Audio::Output#voice
            module Voice
              extend OpenAI::Internal::Type::Union

              variant String

              # A built-in voice available for Live speech.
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
        # @see OpenAI::Models::Live::MediaSessionConfig#delegation
        module Delegation
          extend OpenAI::Internal::Type::Union

          discriminator :type

          # Delegate tasks to your application. The Live session emits delegation events that your backend handles.
          variant :client, -> { OpenAI::Live::ClientDelegation }

          # Delegate tasks to a Responses model managed by the Live session.
          variant :responses, -> { OpenAI::Live::MediaSessionConfig::Delegation::Responses }

          variant :decisions, -> { OpenAI::Live::MediaSessionConfig::Delegation::Decisions }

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
          #   @return [Array(OpenAI::Models::Live::ClientDelegation, OpenAI::Models::Live::MediaSessionConfig::Delegation::Responses, OpenAI::Models::Live::MediaSessionConfig::Delegation::Decisions)]
        end

        # @see OpenAI::Models::Live::MediaSessionConfig#wake_policy
        class WakePolicy < OpenAI::Internal::Type::BaseModel
          # @!attribute type
          #   The wake policy type, always `speech`.
          #
          #   @return [Symbol, :speech]
          required :type, const: :speech

          # @!attribute vad_threshold
          #   The speech detection threshold for the first wake and each later wake, from 0 to
          #   1 inclusive. Defaults to 0.5. Higher values require stronger evidence of speech.
          #   This setting is independent of active turn detection.
          #
          #   @return [Float, nil]
          optional :vad_threshold, Float

          # @!method initialize(vad_threshold: nil, type: :speech)
          #   Starts inference when microphone speech is detected.
          #
          #   @param vad_threshold [Float]
          #     The speech detection threshold for the first wake and each later wake, from 0 to
          #     1 inclusive. Defaults to 0.5. Higher values require stronger evidence of speech.
          #     This setting is independent of active turn detection.
          #
          #   @param type [Symbol, :speech]
          #     The wake policy type, always `speech`.
        end
      end
    end
  end
end
