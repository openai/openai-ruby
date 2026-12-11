# typed: strong

module OpenAI
  module Models

    module Responses

      # A piece of user-message content, including audio and video references.
      module ResponseUserInputContent
        extend OpenAI::Internal::Type::Union

        Variants = T.type_alias do
          T.any(
            OpenAI::Responses::ResponseInputTextContent,
            OpenAI::Responses::ResponseInputImageContent,
            OpenAI::Responses::ResponseInputFileContent,
            OpenAI::Responses::ResponseInputAudioURL,
            OpenAI::Responses::ResponseInputAudioFile,
            OpenAI::Responses::ResponseClientVideoReference,
            OpenAI::Responses::ResponseHostedVideoReference
          )
        end

        sig { override.returns(T::Array[OpenAI::Responses::ResponseUserInputContent::Variants]) }
        def self.variants
        end

      end

    end

  end
end
