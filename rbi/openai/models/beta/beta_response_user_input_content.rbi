# typed: strong

module OpenAI
  module Models

    BetaResponseUserInputContent = Beta::BetaResponseUserInputContent

    module Beta

      # A piece of user-message content, including audio and video references.
      module BetaResponseUserInputContent
        extend OpenAI::Internal::Type::Union

        Variants = T.type_alias do
          T.any(
            OpenAI::Beta::BetaResponseInputTextContent,
            OpenAI::Beta::BetaResponseInputImageContent,
            OpenAI::Beta::BetaResponseInputFileContent,
            OpenAI::Beta::BetaResponseInputAudioURL,
            OpenAI::Beta::BetaResponseInputAudioFile,
            OpenAI::Beta::BetaResponseClientVideoReference,
            OpenAI::Beta::BetaResponseHostedVideoReference
          )
        end

        sig { override.returns(T::Array[OpenAI::Beta::BetaResponseUserInputContent::Variants]) }
        def self.variants
        end

      end

    end

  end
end
