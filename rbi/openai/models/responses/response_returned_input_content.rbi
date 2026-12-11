# typed: strong

module OpenAI
  module Models

    module Responses

      # A text input to the model.
      module ResponseReturnedInputContent
        extend OpenAI::Internal::Type::Union

        Variants = T.type_alias do
          T.any(
            OpenAI::Responses::ResponseInputText,
            OpenAI::Responses::ResponseInputImage,
            OpenAI::Responses::ResponseInputFile,
            OpenAI::Responses::ResponseReturnedInputAudio,
            OpenAI::Responses::ResponseReturnedVideoReference
          )
        end

        sig { override.returns(T::Array[OpenAI::Responses::ResponseReturnedInputContent::Variants]) }
        def self.variants
        end

      end

    end

  end
end
