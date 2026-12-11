# typed: strong

module OpenAI
  module Models

    module Responses

      # A video source. Match its execution to the video_read tool when introducing it.
      module ResponseInputVideoReference
        extend OpenAI::Internal::Type::Union

        Variants = T.type_alias do
          T.any(
            OpenAI::Responses::ResponseClientVideoReference,
            OpenAI::Responses::ResponseHostedVideoReference
          )
        end

        sig { override.returns(T::Array[OpenAI::Responses::ResponseInputVideoReference::Variants]) }
        def self.variants
        end

      end

    end

  end
end
