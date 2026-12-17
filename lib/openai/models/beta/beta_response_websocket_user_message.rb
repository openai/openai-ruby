# frozen_string_literal: true

module OpenAI
  module Models
    module Beta
      class BetaResponseWebsocketUserMessage < OpenAI::Internal::Type::BaseModel
        # @!attribute content
        #
        #   @return [String, Array<OpenAI::Models::Beta::BetaResponseInputTextContent, OpenAI::Models::Beta::BetaResponseInputImageContent, OpenAI::Models::Beta::BetaResponseInputFileContent, OpenAI::Models::Beta::BetaResponseInputAudioURL, OpenAI::Models::Beta::BetaResponseInputAudioFile, OpenAI::Models::Beta::BetaResponseClientVideoReference, OpenAI::Models::Beta::BetaResponseHostedVideoReference, OpenAI::Models::Beta::BetaResponseContentPartBufferReference>]
        required :content, union: -> { OpenAI::Beta::BetaResponseWebsocketUserMessage::Content }

        # @!attribute role
        #
        #   @return [Symbol, OpenAI::Models::Beta::BetaResponseWebsocketUserMessage::Role]
        required :role, enum: -> { OpenAI::Beta::BetaResponseWebsocketUserMessage::Role }

        # @!attribute agent
        #   The agent that produced this item.
        #
        #   @return [OpenAI::Models::Beta::BetaResponseWebsocketUserMessage::Agent, nil]
        optional :agent, -> { OpenAI::Beta::BetaResponseWebsocketUserMessage::Agent }, nil?: true

        # @!attribute status
        #   The status of the item, populated when items are returned via API.
        #
        #   @return [Symbol, OpenAI::Models::Beta::BetaResponseWebsocketUserMessage::Status, nil]
        optional :status, enum: -> { OpenAI::Beta::BetaResponseWebsocketUserMessage::Status }

        # @!attribute type
        #
        #   @return [Symbol, OpenAI::Models::Beta::BetaResponseWebsocketUserMessage::Type, nil]
        optional :type, enum: -> { OpenAI::Beta::BetaResponseWebsocketUserMessage::Type }

        # @!method initialize(content:, role:, agent: nil, status: nil, type: nil)
        #   A user message with text, images, files, audio, video references, or temporary
        #   content buffers. Buffer references are only accepted over WebSocket, in the
        #   content of a user message.
        #
        #   @param content [String, Array<OpenAI::Models::Beta::BetaResponseInputTextContent, OpenAI::Models::Beta::BetaResponseInputImageContent, OpenAI::Models::Beta::BetaResponseInputFileContent, OpenAI::Models::Beta::BetaResponseInputAudioURL, OpenAI::Models::Beta::BetaResponseInputAudioFile, OpenAI::Models::Beta::BetaResponseClientVideoReference, OpenAI::Models::Beta::BetaResponseHostedVideoReference, OpenAI::Models::Beta::BetaResponseContentPartBufferReference>]
        #
        #   @param role [Symbol, OpenAI::Models::Beta::BetaResponseWebsocketUserMessage::Role]
        #
        #   @param agent [OpenAI::Models::Beta::BetaResponseWebsocketUserMessage::Agent, nil]
        #     The agent that produced this item.
        #
        #   @param status [Symbol, OpenAI::Models::Beta::BetaResponseWebsocketUserMessage::Status]
        #     The status of the item, populated when items are returned via API.
        #
        #   @param type [Symbol, OpenAI::Models::Beta::BetaResponseWebsocketUserMessage::Type]

        # @see OpenAI::Models::Beta::BetaResponseWebsocketUserMessage#content
        module Content
          extend OpenAI::Internal::Type::Union

          variant String

          variant -> { OpenAI::Models::Beta::BetaResponseWebsocketUserMessage::Content::ContentPartsArray }

          # A piece of user-message content, including audio and video references.
          module ContentPart
            extend OpenAI::Internal::Type::Union

            # A text input to the model.
            variant -> { OpenAI::Beta::BetaResponseInputTextContent }

            # An image input to the model. Learn about [image inputs](https://developers.openai.com/api/docs/guides/images-vision)
            variant -> { OpenAI::Beta::BetaResponseInputImageContent }

            # A file input to the model.
            variant -> { OpenAI::Beta::BetaResponseInputFileContent }

            # Audio in a user message or tool result, supplied as a base64 data URL. The complete clip must be at most 20 minutes and its data URL at most 50 MiB, including the prefix and base64 payload. Remote URLs are not supported. Container formats may omit `format`; raw PCM requires it.
            variant -> { OpenAI::Beta::BetaResponseInputAudioURL }

            # Audio in a user message or tool result, supplied through the Files API. The uploaded file must be at most 100 MiB and the complete clip at most 20 minutes. Use a .wav, .mp3, .m4a, .webm, .ogg, or .pcm filename extension. Container formats may omit `format`; raw PCM requires it.
            variant -> { OpenAI::Beta::BetaResponseInputAudioFile }

            # A video the client reads locally.
            variant -> { OpenAI::Beta::BetaResponseClientVideoReference }

            # An uploaded video the server reads through the Files API.
            variant -> { OpenAI::Beta::BetaResponseHostedVideoReference }

            # A reference to one temporary content buffer on this WebSocket connection and
            # lane. Only valid inside user-message content in `response.create`. Acceptance
            # consumes the buffer once. A connection accepts at most 16 in-flight buffered
            # responses. The reference contains exactly `type` and `buffer_id`; it is not a
            # stored item or output content.
            variant -> { OpenAI::Beta::BetaResponseContentPartBufferReference }

            # @!method self.variants
            #   @return [Array(OpenAI::Models::Beta::BetaResponseInputTextContent, OpenAI::Models::Beta::BetaResponseInputImageContent, OpenAI::Models::Beta::BetaResponseInputFileContent, OpenAI::Models::Beta::BetaResponseInputAudioURL, OpenAI::Models::Beta::BetaResponseInputAudioFile, OpenAI::Models::Beta::BetaResponseClientVideoReference, OpenAI::Models::Beta::BetaResponseHostedVideoReference, OpenAI::Models::Beta::BetaResponseContentPartBufferReference)]
          end

          # @!method self.variants
          #   @return [Array(String, Array<OpenAI::Models::Beta::BetaResponseInputTextContent, OpenAI::Models::Beta::BetaResponseInputImageContent, OpenAI::Models::Beta::BetaResponseInputFileContent, OpenAI::Models::Beta::BetaResponseInputAudioURL, OpenAI::Models::Beta::BetaResponseInputAudioFile, OpenAI::Models::Beta::BetaResponseClientVideoReference, OpenAI::Models::Beta::BetaResponseHostedVideoReference, OpenAI::Models::Beta::BetaResponseContentPartBufferReference>)]

          # @type [OpenAI::Internal::Type::Converter]
          ContentPartsArray = OpenAI::Internal::Type::ArrayOf[
            union: -> {
              OpenAI::Beta::BetaResponseWebsocketUserMessage::Content::ContentPart
            }
          ]
        end

        # @see OpenAI::Models::Beta::BetaResponseWebsocketUserMessage#role
        module Role
          extend OpenAI::Internal::Type::Enum

          USER = :user

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # @see OpenAI::Models::Beta::BetaResponseWebsocketUserMessage#agent
        class Agent < OpenAI::Internal::Type::BaseModel
          # @!attribute agent_name
          #   The canonical name of the agent that produced this item.
          #
          #   @return [String]
          required :agent_name, String

          # @!method initialize(agent_name:)
          #   The agent that produced this item.
          #
          #   @param agent_name [String]
          #     The canonical name of the agent that produced this item.
        end

        # The status of the item, populated when items are returned via API.
        #
        # @see OpenAI::Models::Beta::BetaResponseWebsocketUserMessage#status
        module Status
          extend OpenAI::Internal::Type::Enum

          IN_PROGRESS = :in_progress
          COMPLETED = :completed
          INCOMPLETE = :incomplete

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # @see OpenAI::Models::Beta::BetaResponseWebsocketUserMessage#type
        module Type
          extend OpenAI::Internal::Type::Enum

          MESSAGE = :message

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end
    end

    BetaResponseWebsocketUserMessage = Beta::BetaResponseWebsocketUserMessage
  end
end
