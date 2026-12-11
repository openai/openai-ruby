# typed: strong

module OpenAI
  module Models

    BetaResponseWebsocketUserMessage = Beta::BetaResponseWebsocketUserMessage

    module Beta

      class BetaResponseWebsocketUserMessage < OpenAI::Internal::Type::BaseModel

        OrHash = T.type_alias do
          T.any(
            OpenAI::Beta::BetaResponseWebsocketUserMessage,
            OpenAI::Internal::AnyHash
          )
        end

        sig { returns(OpenAI::Beta::BetaResponseWebsocketUserMessage::Content::Variants) }
        attr_accessor :content

        sig { returns(OpenAI::Beta::BetaResponseWebsocketUserMessage::Role::OrSymbol) }
        attr_accessor :role

        # The agent that produced this item.
        sig { returns(T.nilable(OpenAI::Beta::BetaResponseWebsocketUserMessage::Agent)) }
        attr_reader :agent

        sig { params(agent: T.nilable(OpenAI::Beta::BetaResponseWebsocketUserMessage::Agent::OrHash)).void }
        attr_writer :agent

        # The status of the item, populated when items are returned via API.
        sig { returns(T.nilable(OpenAI::Beta::BetaResponseWebsocketUserMessage::Status::OrSymbol)) }
        attr_reader :status

        sig { params(status: OpenAI::Beta::BetaResponseWebsocketUserMessage::Status::OrSymbol).void }
        attr_writer :status

        sig { returns(T.nilable(OpenAI::Beta::BetaResponseWebsocketUserMessage::Type::OrSymbol)) }
        attr_reader :type

        sig { params(type: OpenAI::Beta::BetaResponseWebsocketUserMessage::Type::OrSymbol).void }
        attr_writer :type

        # A user message with text, images, files, audio, video references, or temporary
        # content buffers. Buffer references are only accepted over WebSocket, in the
        # content of a user message.
        sig do
          params(

            content: OpenAI::Beta::BetaResponseWebsocketUserMessage::Content::Variants,

            role: OpenAI::Beta::BetaResponseWebsocketUserMessage::Role::OrSymbol,

            agent: T.nilable(OpenAI::Beta::BetaResponseWebsocketUserMessage::Agent::OrHash),

            status: OpenAI::Beta::BetaResponseWebsocketUserMessage::Status::OrSymbol,

            type: OpenAI::Beta::BetaResponseWebsocketUserMessage::Type::OrSymbol
          )
            .returns(T.attached_class)
        end
        def self.new(

          content:,

          role:,

          # The agent that produced this item.
          agent: nil,

          # The status of the item, populated when items are returned via API.
          status: nil,

          type: nil
        )
        end

        sig do
          override.returns(
            {
              content: OpenAI::Beta::BetaResponseWebsocketUserMessage::Content::Variants,
              role: OpenAI::Beta::BetaResponseWebsocketUserMessage::Role::OrSymbol,
              agent: T.nilable(OpenAI::Beta::BetaResponseWebsocketUserMessage::Agent),
              status: OpenAI::Beta::BetaResponseWebsocketUserMessage::Status::OrSymbol,
              type: OpenAI::Beta::BetaResponseWebsocketUserMessage::Type::OrSymbol
            }
          )
        end
        def to_hash
        end

        module Content
          extend OpenAI::Internal::Type::Union

          Variants = T.type_alias {
            T.any(String, T::Array[OpenAI::Beta::BetaResponseWebsocketUserMessage::Content::ContentPart::Variants])
          }

          # A piece of user-message content, including audio and video references.
          module ContentPart
            extend OpenAI::Internal::Type::Union

            Variants = T.type_alias {
              T.any(
                OpenAI::Beta::BetaResponseInputTextContent,
                OpenAI::Beta::BetaResponseInputImageContent,
                OpenAI::Beta::BetaResponseInputFileContent,
                OpenAI::Beta::BetaResponseInputAudioURL,
                OpenAI::Beta::BetaResponseInputAudioFile,
                OpenAI::Beta::BetaResponseClientVideoReference,
                OpenAI::Beta::BetaResponseHostedVideoReference,
                OpenAI::Beta::BetaResponseContentPartBufferReference
              )
            }

            sig {
              override.returns(T::Array[OpenAI::Beta::BetaResponseWebsocketUserMessage::Content::ContentPart::Variants])
            }
            def self.variants
            end

          end

          sig { override.returns(T::Array[OpenAI::Beta::BetaResponseWebsocketUserMessage::Content::Variants]) }
          def self.variants
          end

          ContentPartsArray = T.let(
            OpenAI::Internal::Type::ArrayOf[union: OpenAI::Beta::BetaResponseWebsocketUserMessage::Content::ContentPart],
            OpenAI::Internal::Type::Converter
          )

        end

        module Role
          extend OpenAI::Internal::Type::Enum

          TaggedSymbol = T.type_alias { T.all(Symbol, OpenAI::Beta::BetaResponseWebsocketUserMessage::Role) }
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          USER = T.let(:user, OpenAI::Beta::BetaResponseWebsocketUserMessage::Role::TaggedSymbol)

          sig { override.returns(T::Array[OpenAI::Beta::BetaResponseWebsocketUserMessage::Role::TaggedSymbol]) }
          def self.values
          end
        end

        class Agent < OpenAI::Internal::Type::BaseModel
          OrHash = T.type_alias do
            T.any(
              OpenAI::Beta::BetaResponseWebsocketUserMessage::Agent,
              OpenAI::Internal::AnyHash
            )
          end

          # The canonical name of the agent that produced this item.
          sig { returns(String) }
          attr_accessor :agent_name

          # The agent that produced this item.
          sig do
            params(

              agent_name: String
            )
              .returns(T.attached_class)
          end
          def self.new(

            # The canonical name of the agent that produced this item.

            agent_name:
          )
          end

          sig do
            override.returns(
              {agent_name: String}
            )
          end
          def to_hash
          end

        end

        # The status of the item, populated when items are returned via API.
        module Status
          extend OpenAI::Internal::Type::Enum

          TaggedSymbol = T.type_alias { T.all(Symbol, OpenAI::Beta::BetaResponseWebsocketUserMessage::Status) }
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          IN_PROGRESS = T.let(:in_progress, OpenAI::Beta::BetaResponseWebsocketUserMessage::Status::TaggedSymbol)
          COMPLETED = T.let(:completed, OpenAI::Beta::BetaResponseWebsocketUserMessage::Status::TaggedSymbol)
          INCOMPLETE = T.let(:incomplete, OpenAI::Beta::BetaResponseWebsocketUserMessage::Status::TaggedSymbol)

          sig { override.returns(T::Array[OpenAI::Beta::BetaResponseWebsocketUserMessage::Status::TaggedSymbol]) }
          def self.values
          end
        end

        module Type
          extend OpenAI::Internal::Type::Enum

          TaggedSymbol = T.type_alias { T.all(Symbol, OpenAI::Beta::BetaResponseWebsocketUserMessage::Type) }
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          MESSAGE = T.let(:message, OpenAI::Beta::BetaResponseWebsocketUserMessage::Type::TaggedSymbol)

          sig { override.returns(T::Array[OpenAI::Beta::BetaResponseWebsocketUserMessage::Type::TaggedSymbol]) }
          def self.values
          end
        end

      end

    end

  end
end
