# frozen_string_literal: true

module OpenAI
  module Models
    module Beta
      class BetaResponseClockCall < OpenAI::Internal::Type::BaseModel
        # @!attribute id
        #
        #   @return [String]
        required :id, String

        # @!attribute call_id
        #
        #   @return [String]
        required :call_id, String

        # @!attribute type
        #
        #   @return [Symbol, :clock_call]
        required :type, const: :clock_call

        # @!attribute agent
        #   The agent that produced this item.
        #
        #   @return [OpenAI::Models::Beta::BetaResponseClockCall::Agent, nil]
        optional :agent, -> { OpenAI::Beta::BetaResponseClockCall::Agent }

        # @!method initialize(id:, call_id:, agent: nil, type: :clock_call)
        #   A call to the hosted clock. The server provides the result automatically.
        #
        #   @param id [String]
        #
        #   @param call_id [String]
        #
        #   @param agent [OpenAI::Models::Beta::BetaResponseClockCall::Agent]
        #     The agent that produced this item.
        #
        #   @param type [Symbol, :clock_call]

        # @see OpenAI::Models::Beta::BetaResponseClockCall#agent
        class Agent < OpenAI::Internal::Type::BaseModel
          # @!attribute agent_name
          #   The canonical name of the agent that produced this item.
          #
          #   @return [String]
          required :agent_name, String

          # @!method initialize(agent_name:)
          #   The agent that produced this item.
          #
          #   @param agent_name [String]
          #     The canonical name of the agent that produced this item.
        end
      end
    end

    BetaResponseClockCall = Beta::BetaResponseClockCall
  end
end
