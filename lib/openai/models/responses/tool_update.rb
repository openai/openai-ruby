# frozen_string_literal: true

module OpenAI
  module Models
    module Responses
      module ToolUpdate
        extend OpenAI::Internal::Type::Union

        variant -> { OpenAI::Responses::ReplaceToolUpdate }

        variant -> { OpenAI::Responses::IncrementalToolUpdate }

        # @!method self.variants
        #   @return [Array(OpenAI::Models::Responses::ReplaceToolUpdate, OpenAI::Models::Responses::IncrementalToolUpdate)]
      end
    end
  end
end
