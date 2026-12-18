# frozen_string_literal: true

module OpenAI
  module Models
    module Live
      module SpeechEagerness
        extend OpenAI::Internal::Type::Enum

        LOW = :low
        MEDIUM = :medium
        HIGH = :high

        # @!method self.values
        #   @return [Array<Symbol>]
      end
    end
  end
end
