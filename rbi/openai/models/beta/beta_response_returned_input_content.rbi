# typed: strong

module OpenAI
  module Models

    BetaResponseReturnedInputContent = Beta::BetaResponseReturnedInputContent

    module Beta

      # A text input to the model.
      module BetaResponseReturnedInputContent
        extend OpenAI::Internal::Type::Union

        Variants = T.type_alias do
          T.any(
            OpenAI::Beta::BetaResponseInputText,
            OpenAI::Beta::BetaResponseInputImage,
            OpenAI::Beta::BetaResponseInputFile,
            OpenAI::Beta::BetaResponseReturnedInputAudio,
            OpenAI::Beta::BetaResponseReturnedVideoReference
          )
        end

        sig { override.returns(T::Array[OpenAI::Beta::BetaResponseReturnedInputContent::Variants]) }
        def self.variants
        end

      end

    end

  end
end
