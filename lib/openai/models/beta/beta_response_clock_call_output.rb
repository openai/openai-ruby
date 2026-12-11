# frozen_string_literal: true

module OpenAI
  module Models
    module Beta
      class BetaResponseClockCallOutput < OpenAI::Internal::Type::BaseModel
        # @!attribute id
        #
        #   @return [String]
        required :id, String

        # @!attribute call_id
        #
        #   @return [String]
        required :call_id, String

        # @!attribute output
        #   RFC 3339 timestamp in UTC.
        #
        #   @return [String]
        required :output, String

        # @!attribute type
        #
        #   @return [Symbol, :clock_call_output]
        required :type, const: :clock_call_output

        # @!attribute agent
        #   The agent that produced this item.
        #
        #   @return [OpenAI::Models::Beta::BetaResponseClockCallOutput::Agent, nil]
        optional :agent, -> { OpenAI::Beta::BetaResponseClockCallOutput::Agent }

        # @!method initialize(id:, call_id:, output:, agent: nil, type: :clock_call_output)
        #   The UTC time returned by the hosted clock for the matching `call_id`.
        #
        #   @param id [String]
        #
        #   @param call_id [String]
        #
        #   @param output [String]
        #     RFC 3339 timestamp in UTC.
        #
        #   @param agent [OpenAI::Models::Beta::BetaResponseClockCallOutput::Agent]
        #     The agent that produced this item.
        #
        #   @param type [Symbol, :clock_call_output]

        # @see OpenAI::Models::Beta::BetaResponseClockCallOutput#agent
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

    BetaResponseClockCallOutput = Beta::BetaResponseClockCallOutput
  end
end
