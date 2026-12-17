# frozen_string_literal: true

module OpenAI
  module Models
    module Responses
      class ResponseWebsocketUserMessage < OpenAI::Internal::Type::BaseModel
        # @!attribute content
        #
        #   @return [String, Array<OpenAI::Models::Responses::ResponseInputTextContent, OpenAI::Models::Responses::ResponseInputImageContent, OpenAI::Models::Responses::ResponseInputFileContent, OpenAI::Models::Responses::ResponseInputAudioURL, OpenAI::Models::Responses::ResponseInputAudioFile, OpenAI::Models::Responses::ResponseClientVideoReference, OpenAI::Models::Responses::ResponseHostedVideoReference, OpenAI::Models::Responses::ResponseContentPartBufferReference>]
        required :content, union: -> { OpenAI::Responses::ResponseWebsocketUserMessage::Content }

        # @!attribute role
        #
        #   @return [Symbol, OpenAI::Models::Responses::ResponseWebsocketUserMessage::Role]
        required :role, enum: -> { OpenAI::Responses::ResponseWebsocketUserMessage::Role }

        # @!attribute status
        #   The status of the item, populated when items are returned via API.
        #
        #   @return [Symbol, OpenAI::Models::Responses::ResponseWebsocketUserMessage::Status, nil]
        optional :status, enum: -> { OpenAI::Responses::ResponseWebsocketUserMessage::Status }

        # @!attribute type
        #
        #   @return [Symbol, OpenAI::Models::Responses::ResponseWebsocketUserMessage::Type, nil]
        optional :type, enum: -> { OpenAI::Responses::ResponseWebsocketUserMessage::Type }

        # @!method initialize(content:, role:, status: nil, type: nil)
        #   A user message with text, images, files, audio, video references, or temporary
        #   content buffers. Buffer references are only accepted over WebSocket, in the
        #   content of a user message.
        #
        #   @param content [String, Array<OpenAI::Models::Responses::ResponseInputTextContent, OpenAI::Models::Responses::ResponseInputImageContent, OpenAI::Models::Responses::ResponseInputFileContent, OpenAI::Models::Responses::ResponseInputAudioURL, OpenAI::Models::Responses::ResponseInputAudioFile, OpenAI::Models::Responses::ResponseClientVideoReference, OpenAI::Models::Responses::ResponseHostedVideoReference, OpenAI::Models::Responses::ResponseContentPartBufferReference>]
        #
        #   @param role [Symbol, OpenAI::Models::Responses::ResponseWebsocketUserMessage::Role]
        #
        #   @param status [Symbol, OpenAI::Models::Responses::ResponseWebsocketUserMessage::Status]
        #     The status of the item, populated when items are returned via API.
        #
        #   @param type [Symbol, OpenAI::Models::Responses::ResponseWebsocketUserMessage::Type]

        # @see OpenAI::Models::Responses::ResponseWebsocketUserMessage#content
        module Content
          extend OpenAI::Internal::Type::Union

          variant String

          variant -> { OpenAI::Models::Responses::ResponseWebsocketUserMessage::Content::ContentPartsArray }

          # A piece of user-message content, including audio and video references.
          module ContentPart
            extend OpenAI::Internal::Type::Union

            # A text input to the model.
            variant -> { OpenAI::Responses::ResponseInputTextContent }

            # An image input to the model. Learn about [image inputs](https://developers.openai.com/api/docs/guides/images-vision)
            variant -> { OpenAI::Responses::ResponseInputImageContent }

            # A file input to the model.
            variant -> { OpenAI::Responses::ResponseInputFileContent }

            # Audio in a user message or tool result, supplied as a base64 data URL. The complete clip must be at most 20 minutes and its data URL at most 50 MiB, including the prefix and base64 payload. Remote URLs are not supported. Container formats may omit `format`; raw PCM requires it.
            variant -> { OpenAI::Responses::ResponseInputAudioURL }

            # Audio in a user message or tool result, supplied through the Files API. The uploaded file must be at most 100 MiB and the complete clip at most 20 minutes. Use a .wav, .mp3, .m4a, .webm, .ogg, or .pcm filename extension. Container formats may omit `format`; raw PCM requires it.
            variant -> { OpenAI::Responses::ResponseInputAudioFile }

            # A video the client reads locally.
            variant -> { OpenAI::Responses::ResponseClientVideoReference }

            # An uploaded video the server reads through the Files API.
            variant -> { OpenAI::Responses::ResponseHostedVideoReference }

            # A reference to one temporary content buffer on this WebSocket connection and
            # lane. Only valid inside user-message content in `response.create`. Acceptance
            # consumes the buffer once. A connection accepts at most 16 in-flight buffered
            # responses. The reference contains exactly `type` and `buffer_id`; it is not a
            # stored item or output content.
            variant -> { OpenAI::Responses::ResponseContentPartBufferReference }

            # @!method self.variants
            #   @return [Array(OpenAI::Models::Responses::ResponseInputTextContent, OpenAI::Models::Responses::ResponseInputImageContent, OpenAI::Models::Responses::ResponseInputFileContent, OpenAI::Models::Responses::ResponseInputAudioURL, OpenAI::Models::Responses::ResponseInputAudioFile, OpenAI::Models::Responses::ResponseClientVideoReference, OpenAI::Models::Responses::ResponseHostedVideoReference, OpenAI::Models::Responses::ResponseContentPartBufferReference)]
          end

          # @!method self.variants
          #   @return [Array(String, Array<OpenAI::Models::Responses::ResponseInputTextContent, OpenAI::Models::Responses::ResponseInputImageContent, OpenAI::Models::Responses::ResponseInputFileContent, OpenAI::Models::Responses::ResponseInputAudioURL, OpenAI::Models::Responses::ResponseInputAudioFile, OpenAI::Models::Responses::ResponseClientVideoReference, OpenAI::Models::Responses::ResponseHostedVideoReference, OpenAI::Models::Responses::ResponseContentPartBufferReference>)]

          # @type [OpenAI::Internal::Type::Converter]
          ContentPartsArray = OpenAI::Internal::Type::ArrayOf[
            union: -> {
              OpenAI::Responses::ResponseWebsocketUserMessage::Content::ContentPart
            }
          ]
        end

        # @see OpenAI::Models::Responses::ResponseWebsocketUserMessage#role
        module Role
          extend OpenAI::Internal::Type::Enum

          USER = :user

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # The status of the item, populated when items are returned via API.
        #
        # @see OpenAI::Models::Responses::ResponseWebsocketUserMessage#status
        module Status
          extend OpenAI::Internal::Type::Enum

          IN_PROGRESS = :in_progress
          COMPLETED = :completed
          INCOMPLETE = :incomplete

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # @see OpenAI::Models::Responses::ResponseWebsocketUserMessage#type
        module Type
          extend OpenAI::Internal::Type::Enum

          MESSAGE = :message

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end
    end
  end
end
