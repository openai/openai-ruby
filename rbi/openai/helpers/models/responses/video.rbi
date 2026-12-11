# typed: true
# frozen_string_literal: true

module OpenAI
  module Models
    module Responses
      class ResponseVideoMetadataCall < OpenAI::Internal::Type::BaseModel
        sig { returns(OpenAI::Models::Responses::ResponseVideoMetadataCallInput) }
        def to_input_item
        end
      end

      class ResponseVideoReadCall < OpenAI::Internal::Type::BaseModel
        sig { returns(OpenAI::Models::Responses::ResponseVideoReadCallInput) }
        def to_input_item
        end
      end

      class ResponseVideoMetadataCallOutput < OpenAI::Internal::Type::BaseModel
        sig { returns(OpenAI::Models::Responses::ResponseVideoMetadataCallOutputInput) }
        def to_input_item
        end
      end

      class ResponseVideoReadCallOutput < OpenAI::Internal::Type::BaseModel
        sig { returns(OpenAI::Models::Responses::ResponseVideoReadCallOutputInput) }
        def to_input_item
        end
      end
    end

    module Beta
      class BetaResponseVideoMetadataCall < OpenAI::Internal::Type::BaseModel
        sig { returns(OpenAI::Models::Beta::BetaResponseVideoMetadataCallInput) }
        def to_input_item
        end
      end

      class BetaResponseVideoReadCall < OpenAI::Internal::Type::BaseModel
        sig { returns(OpenAI::Models::Beta::BetaResponseVideoReadCallInput) }
        def to_input_item
        end
      end

      class BetaResponseVideoMetadataCallOutput < OpenAI::Internal::Type::BaseModel
        sig { returns(OpenAI::Models::Beta::BetaResponseVideoMetadataCallOutputInput) }
        def to_input_item
        end
      end

      class BetaResponseVideoReadCallOutput < OpenAI::Internal::Type::BaseModel
        sig { returns(OpenAI::Models::Beta::BetaResponseVideoReadCallOutputInput) }
        def to_input_item
        end
      end
    end
  end
end
