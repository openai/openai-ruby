# typed: strong

module OpenAI
  module Models

    module Responses

      class ResponseWebsocketUserMessage < OpenAI::Internal::Type::BaseModel

        OrHash = T.type_alias do
          T.any(
            OpenAI::Responses::ResponseWebsocketUserMessage,
            OpenAI::Internal::AnyHash
          )
        end

        sig { returns(OpenAI::Responses::ResponseWebsocketUserMessage::Content::Variants) }
        attr_accessor :content

        sig { returns(OpenAI::Responses::ResponseWebsocketUserMessage::Role::OrSymbol) }
        attr_accessor :role

        # The status of the item, populated when items are returned via API.
        sig { returns(T.nilable(OpenAI::Responses::ResponseWebsocketUserMessage::Status::OrSymbol)) }
        attr_reader :status

        sig { params(status: OpenAI::Responses::ResponseWebsocketUserMessage::Status::OrSymbol).void }
        attr_writer :status

        sig { returns(T.nilable(OpenAI::Responses::ResponseWebsocketUserMessage::Type::OrSymbol)) }
        attr_reader :type

        sig { params(type: OpenAI::Responses::ResponseWebsocketUserMessage::Type::OrSymbol).void }
        attr_writer :type

        # A user message with text, images, files, audio, video references, or temporary
        # content buffers. Buffer references are only accepted over WebSocket, in the
        # content of a user message.
        sig do
          params(

            content: OpenAI::Responses::ResponseWebsocketUserMessage::Content::Variants,

            role: OpenAI::Responses::ResponseWebsocketUserMessage::Role::OrSymbol,

            status: OpenAI::Responses::ResponseWebsocketUserMessage::Status::OrSymbol,

            type: OpenAI::Responses::ResponseWebsocketUserMessage::Type::OrSymbol
          )
            .returns(T.attached_class)
        end
        def self.new(

          content:,

          role:,

          # The status of the item, populated when items are returned via API.
          status: nil,

          type: nil
        )
        end

        sig do
          override.returns(
            {
              content: OpenAI::Responses::ResponseWebsocketUserMessage::Content::Variants,
              role: OpenAI::Responses::ResponseWebsocketUserMessage::Role::OrSymbol,
              status: OpenAI::Responses::ResponseWebsocketUserMessage::Status::OrSymbol,
              type: OpenAI::Responses::ResponseWebsocketUserMessage::Type::OrSymbol
            }
          )
        end
        def to_hash
        end

        module Content
          extend OpenAI::Internal::Type::Union

          Variants = T.type_alias {
            T.any(String, T::Array[OpenAI::Responses::ResponseWebsocketUserMessage::Content::ContentPart::Variants])
          }

          # A piece of user-message content, including audio and video references.
          module ContentPart
            extend OpenAI::Internal::Type::Union

            Variants = T.type_alias {
              T.any(
                OpenAI::Responses::ResponseInputTextContent,
                OpenAI::Responses::ResponseInputImageContent,
                OpenAI::Responses::ResponseInputFileContent,
                OpenAI::Responses::ResponseInputAudioURL,
                OpenAI::Responses::ResponseInputAudioFile,
                OpenAI::Responses::ResponseClientVideoReference,
                OpenAI::Responses::ResponseHostedVideoReference,
                OpenAI::Responses::ResponseContentPartBufferReference
              )
            }

            sig {
              override.returns(
                T::Array[OpenAI::Responses::ResponseWebsocketUserMessage::Content::ContentPart::Variants]
              )
            }
            def self.variants
            end

          end

          sig { override.returns(T::Array[OpenAI::Responses::ResponseWebsocketUserMessage::Content::Variants]) }
          def self.variants
          end

          ContentPartsArray = T.let(
            OpenAI::Internal::Type::ArrayOf[
              union: OpenAI::Responses::ResponseWebsocketUserMessage::Content::ContentPart
            ],
            OpenAI::Internal::Type::Converter
          )

        end

        module Role
          extend OpenAI::Internal::Type::Enum

          TaggedSymbol = T.type_alias { T.all(Symbol, OpenAI::Responses::ResponseWebsocketUserMessage::Role) }
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          USER = T.let(:user, OpenAI::Responses::ResponseWebsocketUserMessage::Role::TaggedSymbol)

          sig { override.returns(T::Array[OpenAI::Responses::ResponseWebsocketUserMessage::Role::TaggedSymbol]) }
          def self.values
          end
        end

        # The status of the item, populated when items are returned via API.
        module Status
          extend OpenAI::Internal::Type::Enum

          TaggedSymbol = T.type_alias { T.all(Symbol, OpenAI::Responses::ResponseWebsocketUserMessage::Status) }
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          IN_PROGRESS = T.let(:in_progress, OpenAI::Responses::ResponseWebsocketUserMessage::Status::TaggedSymbol)
          COMPLETED = T.let(:completed, OpenAI::Responses::ResponseWebsocketUserMessage::Status::TaggedSymbol)
          INCOMPLETE = T.let(:incomplete, OpenAI::Responses::ResponseWebsocketUserMessage::Status::TaggedSymbol)

          sig { override.returns(T::Array[OpenAI::Responses::ResponseWebsocketUserMessage::Status::TaggedSymbol]) }
          def self.values
          end
        end

        module Type
          extend OpenAI::Internal::Type::Enum

          TaggedSymbol = T.type_alias { T.all(Symbol, OpenAI::Responses::ResponseWebsocketUserMessage::Type) }
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          MESSAGE = T.let(:message, OpenAI::Responses::ResponseWebsocketUserMessage::Type::TaggedSymbol)

          sig { override.returns(T::Array[OpenAI::Responses::ResponseWebsocketUserMessage::Type::TaggedSymbol]) }
          def self.values
          end
        end

      end

    end

  end
end
