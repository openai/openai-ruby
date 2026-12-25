# typed: strong

module OpenAI
  module Models

    module Live

      class SessionAcceptParams < OpenAI::Internal::Type::BaseModel

        extend OpenAI::Internal::Type::RequestParameters::Converter
        include OpenAI::Internal::Type::RequestParameters

        OrHash = T.type_alias do
          T.any(
            OpenAI::Live::SessionAcceptParams,
            OpenAI::Internal::AnyHash
          )
        end

        sig { returns(String) }
        attr_accessor :session_id

        # Model and startup configuration for the Live session that answers the incoming
        # SIP call.
        sig { returns(OpenAI::Live::SessionAcceptParams::Session) }
        attr_reader :session

        sig { params(session: OpenAI::Live::SessionAcceptParams::Session::OrHash).void }
        attr_writer :session

        sig do
          params(

            session_id: String,

            session: OpenAI::Live::SessionAcceptParams::Session::OrHash,

            request_options: OpenAI::RequestOptions::OrHash
          )
            .returns(T.attached_class)
        end
        def self.new(

          session_id:,

          # Model and startup configuration for the Live session that answers the incoming
          # SIP call.
          session:,

          request_options: {}
        )
        end

        sig do
          override.returns(
            {
              session_id: String,
              session: OpenAI::Live::SessionAcceptParams::Session,
              request_options: OpenAI::RequestOptions
            }
          )
        end
        def to_hash
        end

        class Session < OpenAI::Internal::Type::BaseModel
          OrHash = T.type_alias do
            T.any(
              OpenAI::Live::SessionAcceptParams::Session,
              OpenAI::Internal::AnyHash
            )
          end

          # The Live model to use for the accepted call.
          sig { returns(T.any(String, OpenAI::Live::SessionAcceptParams::Session::Model::OrSymbol)) }
          attr_accessor :model

          # The session type. Always `live`.
          sig { returns(Symbol) }
          attr_accessor :type

          # Startup audio output configuration. SIP negotiates the media format;
          # audio.format is only accepted for primary WebSockets. Voice cannot change after
          # startup.
          sig { returns(T.nilable(OpenAI::Live::SessionAcceptParams::Session::Audio)) }
          attr_reader :audio

          sig { params(audio: OpenAI::Live::SessionAcceptParams::Session::Audio::OrHash).void }
          attr_writer :audio

          # Who handles tasks delegated by the Live model. Omitted or null selects your
          # application; use `responses` or `decisions` to delegate to the corresponding
          # API.
          sig {
            returns(
              T.nilable(
                T.any(
                  OpenAI::Live::ClientDelegation,
                  OpenAI::Live::SessionAcceptParams::Session::Delegation::Responses,
                  OpenAI::Live::SessionAcceptParams::Session::Delegation::Decisions
                )
              )
            )
          }
          attr_accessor :delegation

          # Ordered text-only history supplied before startup. Supports developer, user, and
          # assistant messages with one text part each; at most 128 messages and a
          # configured rendered-token limit (8,192 by default).
          sig {
            returns(
              T.nilable(
                T::Array[
                  T.any(
                    OpenAI::Live::InitialItem::Developer,
                    OpenAI::Live::InitialItem::User,
                    OpenAI::Live::InitialItem::Assistant
                  )
                ]
              )
            )
          }
          attr_reader :input

          sig {
            params(
              input: T::Array[
                T.any(
                  OpenAI::Live::InitialItem::Developer::OrHash,
                  OpenAI::Live::InitialItem::User::OrHash,
                  OpenAI::Live::InitialItem::Assistant::OrHash
                )
              ]
            )
              .void
          }
          attr_writer :input

          # Frontend instructions for voice, conversation, interruptions, and when to
          # delegate. Start with the
          # [Live prompting guide](https://developers.openai.com/api/docs/guides/live-prompting);
          # put business rules and tool workflows in a separate
          # [backend prompt](https://developers.openai.com/api/docs/guides/live-delegation#start-with-your-existing-backend-prompt).
          # Limited to 16,384 client-supplied tokens. Omitted or blank instructions use
          # server defaults. Immutable after startup.
          sig { returns(T.nilable(String)) }
          attr_accessor :instructions

          # A stable identifier for your end user, used for safety monitoring and abuse
          # detection.
          sig { returns(T.nilable(String)) }
          attr_accessor :safety_identifier

          # How readily the model starts speaking during a pause. Defaults to `medium`. With
          # `low`, the model gives the caller more time to continue speaking. With `high`,
          # the model may reply sooner or interrupt a caller who pauses to think. Immutable
          # after startup.
          sig { returns(T.nilable(OpenAI::Live::SpeechEagerness::OrSymbol)) }
          attr_reader :speech_eagerness

          sig { params(speech_eagerness: OpenAI::Live::SpeechEagerness::OrSymbol).void }
          attr_writer :speech_eagerness

          # Whether to store the session for later forking and recording download. Defaults
          # to false for new sessions.
          sig { returns(T.nilable(T::Boolean)) }
          attr_reader :store

          sig { params(store: T::Boolean).void }
          attr_writer :store

          # At most one Decisions trigger per transcript event type. Triggers run
          # independently of delegation. On update, omit triggers to keep the current
          # configuration, send a list to replace it, or send an empty list to disable
          # triggers.
          sig { returns(T.nilable(T::Array[OpenAI::Live::DecisionTrigger])) }
          attr_reader :triggers

          sig { params(triggers: T::Array[OpenAI::Live::DecisionTrigger::OrHash]).void }
          attr_writer :triggers

          # Model and startup configuration for the Live session that answers the incoming
          # SIP call.
          sig do
            params(

              model: T.any(String, OpenAI::Live::SessionAcceptParams::Session::Model::OrSymbol),

              audio: OpenAI::Live::SessionAcceptParams::Session::Audio::OrHash,

              delegation: T.nilable(
                T.any(
                  OpenAI::Live::ClientDelegation::OrHash,
                  OpenAI::Live::SessionAcceptParams::Session::Delegation::Responses::OrHash,
                  OpenAI::Live::SessionAcceptParams::Session::Delegation::Decisions::OrHash
                )
              ),

              input: T::Array[
                T.any(
                  OpenAI::Live::InitialItem::Developer::OrHash,
                  OpenAI::Live::InitialItem::User::OrHash,
                  OpenAI::Live::InitialItem::Assistant::OrHash
                )
              ],

              instructions: T.nilable(String),

              safety_identifier: T.nilable(String),

              speech_eagerness: OpenAI::Live::SpeechEagerness::OrSymbol,

              store: T::Boolean,

              triggers: T::Array[OpenAI::Live::DecisionTrigger::OrHash],

              type: Symbol
            )
              .returns(T.attached_class)
          end
          def self.new(

            # The Live model to use for the accepted call.
            model:,

            # Startup audio output configuration. SIP negotiates the media format;
            # audio.format is only accepted for primary WebSockets. Voice cannot change after
            # startup.
            audio: nil,

            # Who handles tasks delegated by the Live model. Omitted or null selects your
            # application; use `responses` or `decisions` to delegate to the corresponding
            # API.
            delegation: nil,

            # Ordered text-only history supplied before startup. Supports developer, user, and
            # assistant messages with one text part each; at most 128 messages and a
            # configured rendered-token limit (8,192 by default).
            input: nil,

            # Frontend instructions for voice, conversation, interruptions, and when to
            # delegate. Start with the
            # [Live prompting guide](https://developers.openai.com/api/docs/guides/live-prompting);
            # put business rules and tool workflows in a separate
            # [backend prompt](https://developers.openai.com/api/docs/guides/live-delegation#start-with-your-existing-backend-prompt).
            # Limited to 16,384 client-supplied tokens. Omitted or blank instructions use
            # server defaults. Immutable after startup.
            instructions: nil,

            # A stable identifier for your end user, used for safety monitoring and abuse
            # detection.
            safety_identifier: nil,

            # How readily the model starts speaking during a pause. Defaults to `medium`. With
            # `low`, the model gives the caller more time to continue speaking. With `high`,
            # the model may reply sooner or interrupt a caller who pauses to think. Immutable
            # after startup.
            speech_eagerness: nil,

            # Whether to store the session for later forking and recording download. Defaults
            # to false for new sessions.
            store: nil,

            # At most one Decisions trigger per transcript event type. Triggers run
            # independently of delegation. On update, omit triggers to keep the current
            # configuration, send a list to replace it, or send an empty list to disable
            # triggers.
            triggers: nil,

            # The session type. Always `live`.

            type: :live
          )
          end

          sig do
            override.returns(
              {
                model: T.any(String, OpenAI::Live::SessionAcceptParams::Session::Model::OrSymbol),
                type: Symbol,
                audio: OpenAI::Live::SessionAcceptParams::Session::Audio,
                delegation: T.nilable(
                  T.any(
                    OpenAI::Live::ClientDelegation,
                    OpenAI::Live::SessionAcceptParams::Session::Delegation::Responses,
                    OpenAI::Live::SessionAcceptParams::Session::Delegation::Decisions
                  )
                ),
                input: T::Array[
                  T.any(
                    OpenAI::Live::InitialItem::Developer,
                    OpenAI::Live::InitialItem::User,
                    OpenAI::Live::InitialItem::Assistant
                  )
                ],
                instructions: T.nilable(String),
                safety_identifier: T.nilable(String),
                speech_eagerness: OpenAI::Live::SpeechEagerness::OrSymbol,
                store: T::Boolean,
                triggers: T::Array[OpenAI::Live::DecisionTrigger]
              }
            )
          end
          def to_hash
          end

          # The Live model to use for the accepted call.
          module Model
            extend OpenAI::Internal::Type::Union

            Variants = T.type_alias { T.any(String, OpenAI::Live::SessionAcceptParams::Session::Model::TaggedSymbol) }

            sig { override.returns(T::Array[OpenAI::Live::SessionAcceptParams::Session::Model::Variants]) }
            def self.variants
            end

            TaggedSymbol = T.type_alias do
              T.all(Symbol, OpenAI::Live::SessionAcceptParams::Session::Model)
            end

            OrSymbol = T.type_alias { T.any(Symbol, String) }

            GPT_LIVE_1 = T.let(:"gpt-live-1", OpenAI::Live::SessionAcceptParams::Session::Model::TaggedSymbol)
            GPT_LIVE_1_1 = T.let(:"gpt-live-1.1", OpenAI::Live::SessionAcceptParams::Session::Model::TaggedSymbol)
            GPT_LIVE_1_2 = T.let(:"gpt-live-1.2", OpenAI::Live::SessionAcceptParams::Session::Model::TaggedSymbol)

          end

          class Audio < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Live::SessionAcceptParams::Session::Audio,
                OpenAI::Internal::AnyHash
              )
            end

            # Choose the voice and output gain before starting the Live session.
            sig { returns(T.nilable(OpenAI::Live::SessionAcceptParams::Session::Audio::Output)) }
            attr_reader :output

            sig { params(output: OpenAI::Live::SessionAcceptParams::Session::Audio::Output::OrHash).void }
            attr_writer :output

            # Startup audio output configuration. SIP negotiates the media format;
            # audio.format is only accepted for primary WebSockets. Voice cannot change after
            # startup.
            sig do
              params(

                output: OpenAI::Live::SessionAcceptParams::Session::Audio::Output::OrHash
              )
                .returns(T.attached_class)
            end
            def self.new(

              # Choose the voice and output gain before starting the Live session.

              output: nil
            )
            end

            sig do
              override.returns(
                {output: OpenAI::Live::SessionAcceptParams::Session::Audio::Output}
              )
            end
            def to_hash
            end

            class Output < OpenAI::Internal::Type::BaseModel
              OrHash = T.type_alias do
                T.any(
                  OpenAI::Live::SessionAcceptParams::Session::Audio::Output,
                  OpenAI::Internal::AnyHash
                )
              end

              # Gain applied to the mixed output before recording and encoding, from -12 to +12
              # dB. Defaults to 0 dB (unchanged). Negative values lower the volume. Positive
              # values raise it, subject to peak limiting. Cannot change after startup.
              sig { returns(T.nilable(Float)) }
              attr_reader :gain_db

              sig { params(gain_db: Float).void }
              attr_writer :gain_db

              # The voice used for Live speech, as a built-in voice name or a custom voice
              # object containing its ID. Defaults to `marin` and cannot change after startup.
              sig {
                returns(T.nilable(T.any(String, OpenAI::Live::BuiltInVoice::OrSymbol, OpenAI::Live::CustomVoice)))
              }
              attr_reader :voice

              sig {
                params(voice: T.any(String, OpenAI::Live::BuiltInVoice::OrSymbol, OpenAI::Live::CustomVoice::OrHash))
                  .void
              }
              attr_writer :voice

              # Choose the voice and output gain before starting the Live session.
              sig do
                params(

                  gain_db: Float,

                  voice: T.any(String, OpenAI::Live::BuiltInVoice::OrSymbol, OpenAI::Live::CustomVoice::OrHash)
                )
                  .returns(T.attached_class)
              end
              def self.new(

                # Gain applied to the mixed output before recording and encoding, from -12 to +12
                # dB. Defaults to 0 dB (unchanged). Negative values lower the volume. Positive
                # values raise it, subject to peak limiting. Cannot change after startup.
                gain_db: nil,

                # The voice used for Live speech, as a built-in voice name or a custom voice
                # object containing its ID. Defaults to `marin` and cannot change after startup.

                voice: nil
              )
              end

              sig do
                override.returns(
                  {
                    gain_db: Float,
                    voice: T.any(String, OpenAI::Live::BuiltInVoice::OrSymbol, OpenAI::Live::CustomVoice)
                  }
                )
              end
              def to_hash
              end

              # The voice used for Live speech, as a built-in voice name or a custom voice
              # object containing its ID. Defaults to `marin` and cannot change after startup.
              module Voice
                extend OpenAI::Internal::Type::Union

                Variants = T.type_alias {
                  T.any(String, OpenAI::Live::BuiltInVoice::TaggedSymbol, OpenAI::Live::CustomVoice)
                }

                sig {
                  override.returns(T::Array[OpenAI::Live::SessionAcceptParams::Session::Audio::Output::Voice::Variants])
                }
                def self.variants
                end

              end
            end
          end

          # Who handles tasks delegated by the Live model. Omitted or null selects your
          # application; use `responses` or `decisions` to delegate to the corresponding
          # API.
          module Delegation
            extend OpenAI::Internal::Type::Union

            Variants = T.type_alias {
              T.any(
                OpenAI::Live::ClientDelegation,
                OpenAI::Live::SessionAcceptParams::Session::Delegation::Responses,
                OpenAI::Live::SessionAcceptParams::Session::Delegation::Decisions
              )
            }

            class Responses < OpenAI::Internal::Type::BaseModel
              OrHash = T.type_alias do
                T.any(
                  OpenAI::Live::SessionAcceptParams::Session::Delegation::Responses,
                  OpenAI::Internal::AnyHash
                )
              end

              # Backend model, prompt, and tools used when the Live session delegates a task to
              # Responses.
              sig { returns(OpenAI::Live::ResponsesDelegationConfig) }
              attr_reader :responses

              sig { params(responses: OpenAI::Live::ResponsesDelegationConfig::OrHash).void }
              attr_writer :responses

              # The delegation owner. Always `responses` for tasks handled by the Responses API.
              sig { returns(Symbol) }
              attr_accessor :type

              # Milliseconds to wait before requesting an automatic spoken acknowledgement for a
              # delegation. The model may still speak before this delay. Any commentary or
              # thinking appended to the session cancels all pending acknowledgements, including
              # those for other delegations. Defaults to 400 for Decisions sessions and 0
              # (request immediately) for other sessions. Omission in a session update preserves
              # the current value. Updates apply to subsequent delegations.
              sig { returns(T.nilable(Integer)) }
              attr_reader :acknowledgement_delay_ms

              sig { params(acknowledgement_delay_ms: Integer).void }
              attr_writer :acknowledgement_delay_ms

              # Delegate tasks to a Responses model managed by the Live session.
              sig do
                params(

                  responses: OpenAI::Live::ResponsesDelegationConfig::OrHash,

                  acknowledgement_delay_ms: Integer,

                  type: Symbol
                )
                  .returns(T.attached_class)
              end
              def self.new(

                # Backend model, prompt, and tools used when the Live session delegates a task to
                # Responses.
                responses:,

                # Milliseconds to wait before requesting an automatic spoken acknowledgement for a
                # delegation. The model may still speak before this delay. Any commentary or
                # thinking appended to the session cancels all pending acknowledgements, including
                # those for other delegations. Defaults to 400 for Decisions sessions and 0
                # (request immediately) for other sessions. Omission in a session update preserves
                # the current value. Updates apply to subsequent delegations.
                acknowledgement_delay_ms: nil,

                # The delegation owner. Always `responses` for tasks handled by the Responses API.

                type: :responses
              )
              end

              sig do
                override.returns(
                  {responses: OpenAI::Live::ResponsesDelegationConfig, type: Symbol, acknowledgement_delay_ms: Integer}
                )
              end
              def to_hash
              end

            end

            class Decisions < OpenAI::Internal::Type::BaseModel
              OrHash = T.type_alias do
                T.any(
                  OpenAI::Live::SessionAcceptParams::Session::Delegation::Decisions,
                  OpenAI::Internal::AnyHash
                )
              end

              sig { returns(OpenAI::Live::DecisionsDelegationConfig) }
              attr_reader :decisions

              sig { params(decisions: OpenAI::Live::DecisionsDelegationConfig::OrHash).void }
              attr_writer :decisions

              sig { returns(Symbol) }
              attr_accessor :type

              # Milliseconds to wait before requesting an automatic spoken acknowledgement for a
              # delegation. The model may still speak before this delay. Any commentary or
              # thinking appended to the session cancels all pending acknowledgements, including
              # those for other delegations. Defaults to 400. Updates apply to subsequent
              # delegations.
              sig { returns(T.nilable(Integer)) }
              attr_reader :acknowledgement_delay_ms

              sig { params(acknowledgement_delay_ms: Integer).void }
              attr_writer :acknowledgement_delay_ms

              sig do
                params(

                  decisions: OpenAI::Live::DecisionsDelegationConfig::OrHash,

                  acknowledgement_delay_ms: Integer,

                  type: Symbol
                )
                  .returns(T.attached_class)
              end
              def self.new(

                decisions:,

                # Milliseconds to wait before requesting an automatic spoken acknowledgement for a
                # delegation. The model may still speak before this delay. Any commentary or
                # thinking appended to the session cancels all pending acknowledgements, including
                # those for other delegations. Defaults to 400. Updates apply to subsequent
                # delegations.
                acknowledgement_delay_ms: nil,

                type: :decisions
              )
              end

              sig do
                override.returns(
                  {decisions: OpenAI::Live::DecisionsDelegationConfig, type: Symbol, acknowledgement_delay_ms: Integer}
                )
              end
              def to_hash
              end

            end

            sig { override.returns(T::Array[OpenAI::Live::SessionAcceptParams::Session::Delegation::Variants]) }
            def self.variants
            end

          end
        end

      end

    end

  end
end
