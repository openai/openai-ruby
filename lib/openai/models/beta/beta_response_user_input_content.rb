# frozen_string_literal: true

module OpenAI
  module Models
    module Beta
      # A piece of user-message content, including audio and video references.
      module BetaResponseUserInputContent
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

        # @!method self.variants
        #   @return [Array(OpenAI::Models::Beta::BetaResponseInputTextContent, OpenAI::Models::Beta::BetaResponseInputImageContent, OpenAI::Models::Beta::BetaResponseInputFileContent, OpenAI::Models::Beta::BetaResponseInputAudioURL, OpenAI::Models::Beta::BetaResponseInputAudioFile, OpenAI::Models::Beta::BetaResponseClientVideoReference, OpenAI::Models::Beta::BetaResponseHostedVideoReference)]
      end
    end

    BetaResponseUserInputContent = Beta::BetaResponseUserInputContent
  end
end
