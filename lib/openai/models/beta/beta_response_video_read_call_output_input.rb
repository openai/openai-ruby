# frozen_string_literal: true

module OpenAI
  module Models
    module Beta
      class BetaResponseVideoReadCallOutputInput < OpenAI::Internal::Type::BaseModel
        # @!attribute call_id
        #
        #   @return [String]
        required :call_id, String

        # @!attribute execution
        #
        #   @return [Symbol, OpenAI::Models::Beta::BetaResponseVideoReadCallOutputInput::Execution]
        required :execution, enum: -> { OpenAI::Beta::BetaResponseVideoReadCallOutputInput::Execution }

        # @!attribute output
        #   Return a diagnostic string if the requested media could not be read.
        #
        #   @return [OpenAI::Models::Beta::BetaResponseVideoMediaInput, String]
        required :output, union: -> { OpenAI::Beta::BetaResponseVideoReadCallOutputInput::Output }

        # @!attribute status
        #   The tool finished processing the call and returned media or a diagnostic.
        #
        #   @return [Symbol, :completed]
        required :status, const: :completed

        # @!attribute type
        #
        #   @return [Symbol, :video_read_call_output]
        required :type, const: :video_read_call_output

        # @!attribute id
        #
        #   @return [String, nil]
        optional :id, String, nil?: true

        # @!attribute agent
        #   The agent that produced this item.
        #
        #   @return [OpenAI::Models::Beta::BetaResponseVideoReadCallOutputInput::Agent, nil]
        optional :agent, -> { OpenAI::Beta::BetaResponseVideoReadCallOutputInput::Agent }, nil?: true

        # @!method initialize(call_id:, execution:, output:, id: nil, agent: nil, status: :completed, type: :video_read_call_output)
        #   Media or a diagnostic supplied in response to a video read call.
        #
        #   @param call_id [String]
        #
        #   @param execution [Symbol, OpenAI::Models::Beta::BetaResponseVideoReadCallOutputInput::Execution]
        #
        #   @param output [OpenAI::Models::Beta::BetaResponseVideoMediaInput, String]
        #     Return a diagnostic string if the requested media could not be read.
        #
        #   @param id [String, nil]
        #
        #   @param agent [OpenAI::Models::Beta::BetaResponseVideoReadCallOutputInput::Agent, nil]
        #     The agent that produced this item.
        #
        #   @param status [Symbol, :completed]
        #     The tool finished processing the call and returned media or a diagnostic.
        #
        #   @param type [Symbol, :video_read_call_output]

        # @see OpenAI::Models::Beta::BetaResponseVideoReadCallOutputInput#execution
        module Execution
          extend OpenAI::Internal::Type::Enum

          CLIENT = :client
          SERVER = :server

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # Return a diagnostic string if the requested media could not be read.
        #
        # @see OpenAI::Models::Beta::BetaResponseVideoReadCallOutputInput#output
        module Output
          extend OpenAI::Internal::Type::Union

          # Timestamped frames and audio for a requested video interval.
          variant -> { OpenAI::Beta::BetaResponseVideoMediaInput }

          variant String

          # @!method self.variants
          #   @return [Array(OpenAI::Models::Beta::BetaResponseVideoMediaInput, String)]
        end

        # @see OpenAI::Models::Beta::BetaResponseVideoReadCallOutputInput#agent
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

    BetaResponseVideoReadCallOutputInput = Beta::BetaResponseVideoReadCallOutputInput
  end
end
