# frozen_string_literal: true

module OpenAI
  module Models
    module Beta
      class BetaResponseVideoReadCallOutput < OpenAI::Internal::Type::BaseModel
        # @!attribute id
        #
        #   @return [String]
        required :id, String

        # @!attribute call_id
        #
        #   @return [String]
        required :call_id, String

        # @!attribute execution
        #
        #   @return [Symbol, OpenAI::Models::Beta::BetaResponseVideoReadCallOutput::Execution]
        required :execution, enum: -> { OpenAI::Beta::BetaResponseVideoReadCallOutput::Execution }

        # @!attribute status
        #
        #   @return [Symbol, OpenAI::Models::Beta::BetaResponseVideoReadCallOutput::Status]
        required :status, enum: -> { OpenAI::Beta::BetaResponseVideoReadCallOutput::Status }

        # @!attribute type
        #
        #   @return [Symbol, :video_read_call_output]
        required :type, const: :video_read_call_output

        # @!attribute agent
        #   The agent that produced this item.
        #
        #   @return [OpenAI::Models::Beta::BetaResponseVideoReadCallOutput::Agent, nil]
        optional :agent, -> { OpenAI::Beta::BetaResponseVideoReadCallOutput::Agent }

        # @!attribute output
        #   Timestamped frames and audio for a requested video interval.
        #
        #   @return [OpenAI::Models::Beta::BetaResponseVideoMedia, String, nil]
        optional :output, union: -> { OpenAI::Beta::BetaResponseVideoReadCallOutput::Output }

        # @!method initialize(id:, call_id:, execution:, status:, agent: nil, output: nil, type: :video_read_call_output)
        #   Frames, audio, or a diagnostic returned in response to a video read call.
        #
        #   @param id [String]
        #
        #   @param call_id [String]
        #
        #   @param execution [Symbol, OpenAI::Models::Beta::BetaResponseVideoReadCallOutput::Execution]
        #
        #   @param status [Symbol, OpenAI::Models::Beta::BetaResponseVideoReadCallOutput::Status]
        #
        #   @param agent [OpenAI::Models::Beta::BetaResponseVideoReadCallOutput::Agent]
        #     The agent that produced this item.
        #
        #   @param output [OpenAI::Models::Beta::BetaResponseVideoMedia, String]
        #     Timestamped frames and audio for a requested video interval.
        #
        #   @param type [Symbol, :video_read_call_output]

        # @see OpenAI::Models::Beta::BetaResponseVideoReadCallOutput#execution
        module Execution
          extend OpenAI::Internal::Type::Enum

          CLIENT = :client
          SERVER = :server

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # @see OpenAI::Models::Beta::BetaResponseVideoReadCallOutput#status
        module Status
          extend OpenAI::Internal::Type::Enum

          IN_PROGRESS = :in_progress
          COMPLETED = :completed
          INCOMPLETE = :incomplete

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # @see OpenAI::Models::Beta::BetaResponseVideoReadCallOutput#agent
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

        # Timestamped frames and audio for a requested video interval.
        #
        # @see OpenAI::Models::Beta::BetaResponseVideoReadCallOutput#output
        module Output
          extend OpenAI::Internal::Type::Union

          # Timestamped frames and audio for a requested video interval.
          variant -> { OpenAI::Beta::BetaResponseVideoMedia }

          variant String

          # @!method self.variants
          #   @return [Array(OpenAI::Models::Beta::BetaResponseVideoMedia, String)]
        end
      end
    end

    BetaResponseVideoReadCallOutput = Beta::BetaResponseVideoReadCallOutput
  end
end
