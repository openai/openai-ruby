# typed: strong

module OpenAI
  module Models

    module Responses

      class ResponseMediaUserMessage < OpenAI::Internal::Type::BaseModel

        OrHash = T.type_alias do
          T.any(
            OpenAI::Responses::ResponseMediaUserMessage,
            OpenAI::Internal::AnyHash
          )
        end

        sig {
          returns(
            T::Array[
              T.any(
                OpenAI::Responses::ResponseInputTextContent,
                OpenAI::Responses::ResponseInputImageContent,
                OpenAI::Responses::ResponseInputFileContent,
                OpenAI::Responses::ResponseInputAudioURL,
                OpenAI::Responses::ResponseInputAudioFile,
                OpenAI::Responses::ResponseClientVideoReference,
                OpenAI::Responses::ResponseHostedVideoReference
              )
            ]
          )
        }
        attr_accessor :content

        sig { returns(OpenAI::Responses::ResponseMediaUserMessage::Role::OrSymbol) }
        attr_accessor :role

        sig { returns(T.nilable(OpenAI::Responses::ResponseMediaUserMessage::Type::OrSymbol)) }
        attr_reader :type

        sig { params(type: OpenAI::Responses::ResponseMediaUserMessage::Type::OrSymbol).void }
        attr_writer :type

        # A user message containing text, images, files, audio, or video references. Each
        # `input_audio` part requires exactly one source, either a base64 data URL in
        # `audio_url` or an uploaded file ID in `file_id`.
        sig do
          params(

            content: T::Array[
              T.any(
                OpenAI::Responses::ResponseInputTextContent::OrHash,
                OpenAI::Responses::ResponseInputImageContent::OrHash,
                OpenAI::Responses::ResponseInputFileContent::OrHash,
                OpenAI::Responses::ResponseInputAudioURL::OrHash,
                OpenAI::Responses::ResponseInputAudioFile::OrHash,
                OpenAI::Responses::ResponseClientVideoReference::OrHash,
                OpenAI::Responses::ResponseHostedVideoReference::OrHash
              )
            ],

            role: OpenAI::Responses::ResponseMediaUserMessage::Role::OrSymbol,

            type: OpenAI::Responses::ResponseMediaUserMessage::Type::OrSymbol
          )
            .returns(T.attached_class)
        end
        def self.new(

          content:,

          role:,

          type: nil
        )
        end

        sig do
          override.returns(
            {
              content: T::Array[
                T.any(
                  OpenAI::Responses::ResponseInputTextContent,
                  OpenAI::Responses::ResponseInputImageContent,
                  OpenAI::Responses::ResponseInputFileContent,
                  OpenAI::Responses::ResponseInputAudioURL,
                  OpenAI::Responses::ResponseInputAudioFile,
                  OpenAI::Responses::ResponseClientVideoReference,
                  OpenAI::Responses::ResponseHostedVideoReference
                )
              ],
              role: OpenAI::Responses::ResponseMediaUserMessage::Role::OrSymbol,
              type: OpenAI::Responses::ResponseMediaUserMessage::Type::OrSymbol
            }
          )
        end
        def to_hash
        end

        module Role
          extend OpenAI::Internal::Type::Enum

          TaggedSymbol = T.type_alias { T.all(Symbol, OpenAI::Responses::ResponseMediaUserMessage::Role) }
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          USER = T.let(:user, OpenAI::Responses::ResponseMediaUserMessage::Role::TaggedSymbol)

          sig { override.returns(T::Array[OpenAI::Responses::ResponseMediaUserMessage::Role::TaggedSymbol]) }
          def self.values
          end
        end

        module Type
          extend OpenAI::Internal::Type::Enum

          TaggedSymbol = T.type_alias { T.all(Symbol, OpenAI::Responses::ResponseMediaUserMessage::Type) }
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          MESSAGE = T.let(:message, OpenAI::Responses::ResponseMediaUserMessage::Type::TaggedSymbol)

          sig { override.returns(T::Array[OpenAI::Responses::ResponseMediaUserMessage::Type::TaggedSymbol]) }
          def self.values
          end
        end

      end

    end

  end
end
