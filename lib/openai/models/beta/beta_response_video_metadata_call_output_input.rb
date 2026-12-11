# frozen_string_literal: true

module OpenAI
  module Models
    module Beta
      class BetaResponseVideoMetadataCallOutputInput < OpenAI::Internal::Type::BaseModel
        # @!attribute call_id
        #
        #   @return [String]
        required :call_id, String

        # @!attribute output
        #   Properties of the source video.
        #
        #   @return [OpenAI::Models::Beta::BetaResponseVideoMetadataInput, String]
        required :output, union: -> { OpenAI::Beta::BetaResponseVideoMetadataCallOutputInput::Output }

        # @!attribute type
        #
        #   @return [Symbol, :video_metadata_call_output]
        required :type, const: :video_metadata_call_output

        # @!attribute id
        #
        #   @return [String, nil]
        optional :id, String, nil?: true

        # @!attribute agent
        #   The agent that produced this item.
        #
        #   @return [OpenAI::Models::Beta::BetaResponseVideoMetadataCallOutputInput::Agent, nil]
        optional :agent, -> { OpenAI::Beta::BetaResponseVideoMetadataCallOutputInput::Agent }, nil?: true

        # @!attribute execution
        #
        #   @return [Symbol, OpenAI::Models::Beta::BetaResponseVideoMetadataCallOutputInput::Execution, nil]
        optional :execution, enum: -> { OpenAI::Beta::BetaResponseVideoMetadataCallOutputInput::Execution }

        # @!method initialize(call_id:, output:, id: nil, agent: nil, execution: nil, type: :video_metadata_call_output)
        #   Source video metadata or a diagnostic from a server metadata call.
        #
        #   @param call_id [String]
        #
        #   @param output [OpenAI::Models::Beta::BetaResponseVideoMetadataInput, String]
        #     Properties of the source video.
        #
        #   @param id [String, nil]
        #
        #   @param agent [OpenAI::Models::Beta::BetaResponseVideoMetadataCallOutputInput::Agent, nil]
        #     The agent that produced this item.
        #
        #   @param execution [Symbol, OpenAI::Models::Beta::BetaResponseVideoMetadataCallOutputInput::Execution]
        #
        #   @param type [Symbol, :video_metadata_call_output]

        # Properties of the source video.
        #
        # @see OpenAI::Models::Beta::BetaResponseVideoMetadataCallOutputInput#output
        module Output
          extend OpenAI::Internal::Type::Union

          # Properties of the source video.
          variant -> { OpenAI::Beta::BetaResponseVideoMetadataInput }

          variant String

          # @!method self.variants
          #   @return [Array(OpenAI::Models::Beta::BetaResponseVideoMetadataInput, String)]
        end

        # @see OpenAI::Models::Beta::BetaResponseVideoMetadataCallOutputInput#agent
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

        # @see OpenAI::Models::Beta::BetaResponseVideoMetadataCallOutputInput#execution
        module Execution
          extend OpenAI::Internal::Type::Enum

          CLIENT = :client
          SERVER = :server

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end
    end

    BetaResponseVideoMetadataCallOutputInput = Beta::BetaResponseVideoMetadataCallOutputInput
  end
end
