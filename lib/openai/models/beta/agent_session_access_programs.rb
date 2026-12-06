# frozen_string_literal: true

module OpenAI
  module Models
    module Beta
      class AgentSessionAccessPrograms < OpenAI::Internal::Type::BaseModel
        # @!attribute cyber
        #   The cyber access program explicitly selected for this session.
        #
        #   @return [Symbol, OpenAI::Models::Beta::AgentSessionAccessPrograms::Cyber]
        required :cyber, enum: -> { OpenAI::Beta::AgentSessionAccessPrograms::Cyber }

        # @!method initialize(cyber:)
        #   @param cyber [Symbol, OpenAI::Models::Beta::AgentSessionAccessPrograms::Cyber]
        #     The cyber access program explicitly selected for this session.

        # The cyber access program explicitly selected for this session.
        #
        # @see OpenAI::Models::Beta::AgentSessionAccessPrograms#cyber
        module Cyber
          extend OpenAI::Internal::Type::Enum

          STANDARD = :standard
          DAYBREAK_BLUE = :daybreak_blue
          DAYBREAK_RED = :daybreak_red

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end
    end
  end
end
