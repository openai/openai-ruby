# frozen_string_literal: true

module OpenAI
  module Models
    module Beta
      class BetaResponseVideoMetadataCallOutput < OpenAI::Internal::Type::BaseModel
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
        #   @return [Symbol, OpenAI::Models::Beta::BetaResponseVideoMetadataCallOutput::Execution]
        required :execution, enum: -> { OpenAI::Beta::BetaResponseVideoMetadataCallOutput::Execution }

        # @!attribute output
        #   Properties of the source video.
        #
        #   @return [OpenAI::Models::Beta::BetaResponseVideoMetadata, String]
        required :output, union: -> { OpenAI::Beta::BetaResponseVideoMetadataCallOutput::Output }

        # @!attribute type
        #
        #   @return [Symbol, :video_metadata_call_output]
        required :type, const: :video_metadata_call_output

        # @!attribute agent
        #   The agent that produced this item.
        #
        #   @return [OpenAI::Models::Beta::BetaResponseVideoMetadataCallOutput::Agent, nil]
        optional :agent, -> { OpenAI::Beta::BetaResponseVideoMetadataCallOutput::Agent }

        # @!method initialize(id:, call_id:, execution:, output:, agent: nil, type: :video_metadata_call_output)
        #   Metadata returned in response to a video call.
        #
        #   @param id [String]
        #
        #   @param call_id [String]
        #
        #   @param execution [Symbol, OpenAI::Models::Beta::BetaResponseVideoMetadataCallOutput::Execution]
        #
        #   @param output [OpenAI::Models::Beta::BetaResponseVideoMetadata, String]
        #     Properties of the source video.
        #
        #   @param agent [OpenAI::Models::Beta::BetaResponseVideoMetadataCallOutput::Agent]
        #     The agent that produced this item.
        #
        #   @param type [Symbol, :video_metadata_call_output]

        # @see OpenAI::Models::Beta::BetaResponseVideoMetadataCallOutput#execution
        module Execution
          extend OpenAI::Internal::Type::Enum

          CLIENT = :client
          SERVER = :server

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # Properties of the source video.
        #
        # @see OpenAI::Models::Beta::BetaResponseVideoMetadataCallOutput#output
        module Output
          extend OpenAI::Internal::Type::Union

          # Properties of the source video.
          variant -> { OpenAI::Beta::BetaResponseVideoMetadata }

          variant String

          # @!method self.variants
          #   @return [Array(OpenAI::Models::Beta::BetaResponseVideoMetadata, String)]
        end

        # @see OpenAI::Models::Beta::BetaResponseVideoMetadataCallOutput#agent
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

    BetaResponseVideoMetadataCallOutput = Beta::BetaResponseVideoMetadataCallOutput
  end
end
