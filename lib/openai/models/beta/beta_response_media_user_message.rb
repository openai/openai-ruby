# frozen_string_literal: true

module OpenAI
  module Models
    module Beta
      class BetaResponseMediaUserMessage < OpenAI::Internal::Type::BaseModel
        # @!attribute content
        #
        #   @return [Array<OpenAI::Models::Beta::BetaResponseInputTextContent, OpenAI::Models::Beta::BetaResponseInputImageContent, OpenAI::Models::Beta::BetaResponseInputFileContent, OpenAI::Models::Beta::BetaResponseInputAudioURL, OpenAI::Models::Beta::BetaResponseInputAudioFile, OpenAI::Models::Beta::BetaResponseClientVideoReference, OpenAI::Models::Beta::BetaResponseHostedVideoReference>]
        required(
          :content,
          -> { OpenAI::Internal::Type::ArrayOf[union: OpenAI::Beta::BetaResponseUserInputContent] }
        )

        # @!attribute role
        #
        #   @return [Symbol, OpenAI::Models::Beta::BetaResponseMediaUserMessage::Role]
        required :role, enum: -> { OpenAI::Beta::BetaResponseMediaUserMessage::Role }

        # @!attribute type
        #
        #   @return [Symbol, OpenAI::Models::Beta::BetaResponseMediaUserMessage::Type, nil]
        optional :type, enum: -> { OpenAI::Beta::BetaResponseMediaUserMessage::Type }

        # @!method initialize(content:, role:, type: nil)
        #   A user message containing text, images, files, audio, or video references. Each
        #   `input_audio` part requires exactly one source, either a base64 data URL in
        #   `audio_url` or an uploaded file ID in `file_id`.
        #
        #   @param content [Array<OpenAI::Models::Beta::BetaResponseInputTextContent, OpenAI::Models::Beta::BetaResponseInputImageContent, OpenAI::Models::Beta::BetaResponseInputFileContent, OpenAI::Models::Beta::BetaResponseInputAudioURL, OpenAI::Models::Beta::BetaResponseInputAudioFile, OpenAI::Models::Beta::BetaResponseClientVideoReference, OpenAI::Models::Beta::BetaResponseHostedVideoReference>]
        #   @param role [Symbol, OpenAI::Models::Beta::BetaResponseMediaUserMessage::Role]
        #   @param type [Symbol, OpenAI::Models::Beta::BetaResponseMediaUserMessage::Type]

        # @see OpenAI::Models::Beta::BetaResponseMediaUserMessage#role
        module Role
          extend OpenAI::Internal::Type::Enum

          USER = :user

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # @see OpenAI::Models::Beta::BetaResponseMediaUserMessage#type
        module Type
          extend OpenAI::Internal::Type::Enum

          MESSAGE = :message

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end
    end

    BetaResponseMediaUserMessage = Beta::BetaResponseMediaUserMessage
  end
end
