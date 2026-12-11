# typed: strong

module OpenAI
  module Models

    BetaResponseMediaUserMessage = Beta::BetaResponseMediaUserMessage

    module Beta

      class BetaResponseMediaUserMessage < OpenAI::Internal::Type::BaseModel

        OrHash = T.type_alias do
          T.any(
            OpenAI::Beta::BetaResponseMediaUserMessage,
            OpenAI::Internal::AnyHash
          )
        end

        sig {
          returns(
            T::Array[
              T.any(
                OpenAI::Beta::BetaResponseInputTextContent,
                OpenAI::Beta::BetaResponseInputImageContent,
                OpenAI::Beta::BetaResponseInputFileContent,
                OpenAI::Beta::BetaResponseInputAudioURL,
                OpenAI::Beta::BetaResponseInputAudioFile,
                OpenAI::Beta::BetaResponseClientVideoReference,
                OpenAI::Beta::BetaResponseHostedVideoReference
              )
            ]
          )
        }
        attr_accessor :content

        sig { returns(OpenAI::Beta::BetaResponseMediaUserMessage::Role::OrSymbol) }
        attr_accessor :role

        sig { returns(T.nilable(OpenAI::Beta::BetaResponseMediaUserMessage::Type::OrSymbol)) }
        attr_reader :type

        sig { params(type: OpenAI::Beta::BetaResponseMediaUserMessage::Type::OrSymbol).void }
        attr_writer :type

        # A user message containing text, images, files, audio, or video references. Each
        # `input_audio` part requires exactly one source, either a base64 data URL in
        # `audio_url` or an uploaded file ID in `file_id`.
        sig do
          params(

            content: T::Array[
              T.any(
                OpenAI::Beta::BetaResponseInputTextContent::OrHash,
                OpenAI::Beta::BetaResponseInputImageContent::OrHash,
                OpenAI::Beta::BetaResponseInputFileContent::OrHash,
                OpenAI::Beta::BetaResponseInputAudioURL::OrHash,
                OpenAI::Beta::BetaResponseInputAudioFile::OrHash,
                OpenAI::Beta::BetaResponseClientVideoReference::OrHash,
                OpenAI::Beta::BetaResponseHostedVideoReference::OrHash
              )
            ],

            role: OpenAI::Beta::BetaResponseMediaUserMessage::Role::OrSymbol,

            type: OpenAI::Beta::BetaResponseMediaUserMessage::Type::OrSymbol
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
                  OpenAI::Beta::BetaResponseInputTextContent,
                  OpenAI::Beta::BetaResponseInputImageContent,
                  OpenAI::Beta::BetaResponseInputFileContent,
                  OpenAI::Beta::BetaResponseInputAudioURL,
                  OpenAI::Beta::BetaResponseInputAudioFile,
                  OpenAI::Beta::BetaResponseClientVideoReference,
                  OpenAI::Beta::BetaResponseHostedVideoReference
                )
              ],
              role: OpenAI::Beta::BetaResponseMediaUserMessage::Role::OrSymbol,
              type: OpenAI::Beta::BetaResponseMediaUserMessage::Type::OrSymbol
            }
          )
        end
        def to_hash
        end

        module Role
          extend OpenAI::Internal::Type::Enum

          TaggedSymbol = T.type_alias { T.all(Symbol, OpenAI::Beta::BetaResponseMediaUserMessage::Role) }
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          USER = T.let(:user, OpenAI::Beta::BetaResponseMediaUserMessage::Role::TaggedSymbol)

          sig { override.returns(T::Array[OpenAI::Beta::BetaResponseMediaUserMessage::Role::TaggedSymbol]) }
          def self.values
          end
        end

        module Type
          extend OpenAI::Internal::Type::Enum

          TaggedSymbol = T.type_alias { T.all(Symbol, OpenAI::Beta::BetaResponseMediaUserMessage::Type) }
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          MESSAGE = T.let(:message, OpenAI::Beta::BetaResponseMediaUserMessage::Type::TaggedSymbol)

          sig { override.returns(T::Array[OpenAI::Beta::BetaResponseMediaUserMessage::Type::TaggedSymbol]) }
          def self.values
          end
        end

      end

    end

  end
end
