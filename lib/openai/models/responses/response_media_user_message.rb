# frozen_string_literal: true

module OpenAI
  module Models
    module Responses
      class ResponseMediaUserMessage < OpenAI::Internal::Type::BaseModel
        # @!attribute content
        #
        #   @return [Array<OpenAI::Models::Responses::ResponseInputTextContent, OpenAI::Models::Responses::ResponseInputImageContent, OpenAI::Models::Responses::ResponseInputFileContent, OpenAI::Models::Responses::ResponseInputAudioURL, OpenAI::Models::Responses::ResponseInputAudioFile, OpenAI::Models::Responses::ResponseClientVideoReference, OpenAI::Models::Responses::ResponseHostedVideoReference>]
        required(
          :content,
          -> { OpenAI::Internal::Type::ArrayOf[union: OpenAI::Responses::ResponseUserInputContent] }
        )

        # @!attribute role
        #
        #   @return [Symbol, OpenAI::Models::Responses::ResponseMediaUserMessage::Role]
        required :role, enum: -> { OpenAI::Responses::ResponseMediaUserMessage::Role }

        # @!attribute type
        #
        #   @return [Symbol, OpenAI::Models::Responses::ResponseMediaUserMessage::Type, nil]
        optional :type, enum: -> { OpenAI::Responses::ResponseMediaUserMessage::Type }

        # @!method initialize(content:, role:, type: nil)
        #   A user message containing text, images, files, audio, or video references. Each
        #   `input_audio` part requires exactly one source, either a base64 data URL in
        #   `audio_url` or an uploaded file ID in `file_id`.
        #
        #   @param content [Array<OpenAI::Models::Responses::ResponseInputTextContent, OpenAI::Models::Responses::ResponseInputImageContent, OpenAI::Models::Responses::ResponseInputFileContent, OpenAI::Models::Responses::ResponseInputAudioURL, OpenAI::Models::Responses::ResponseInputAudioFile, OpenAI::Models::Responses::ResponseClientVideoReference, OpenAI::Models::Responses::ResponseHostedVideoReference>]
        #   @param role [Symbol, OpenAI::Models::Responses::ResponseMediaUserMessage::Role]
        #   @param type [Symbol, OpenAI::Models::Responses::ResponseMediaUserMessage::Type]

        # @see OpenAI::Models::Responses::ResponseMediaUserMessage#role
        module Role
          extend OpenAI::Internal::Type::Enum

          USER = :user

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # @see OpenAI::Models::Responses::ResponseMediaUserMessage#type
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
