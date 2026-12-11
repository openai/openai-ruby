# frozen_string_literal: true

module OpenAI
  module Models
    module Beta
      class BetaResponseVideoReadCall < OpenAI::Internal::Type::BaseModel
        # @!attribute id
        #
        #   @return [String]
        required :id, String

        # @!attribute call_id
        #
        #   @return [String]
        required :call_id, String

        # @!attribute status
        #
        #   @return [Symbol, OpenAI::Models::Beta::BetaResponseVideoReadCall::Status]
        required :status, enum: -> { OpenAI::Beta::BetaResponseVideoReadCall::Status }

        # @!attribute type
        #
        #   @return [Symbol, :video_read_call]
        required :type, const: :video_read_call

        # @!attribute agent
        #   The agent that produced this item.
        #
        #   @return [OpenAI::Models::Beta::BetaResponseVideoReadCall::Agent, nil]
        optional :agent, -> { OpenAI::Beta::BetaResponseVideoReadCall::Agent }

        # @!attribute compression
        #
        #   @return [Float, nil]
        optional :compression, Float

        # @!attribute end_seconds
        #
        #   @return [Float, nil]
        optional :end_seconds, Float

        # @!attribute execution
        #
        #   @return [Symbol, OpenAI::Models::Beta::BetaResponseVideoReadCall::Execution, nil]
        optional :execution, enum: -> { OpenAI::Beta::BetaResponseVideoReadCall::Execution }

        # @!attribute file_id
        #   The uploaded video file ID for a server read.
        #
        #   @return [String, nil]
        optional :file_id, String

        # @!attribute frames
        #   Frame sampling, resizing, and crop options for a video read.
        #
        #   @return [OpenAI::Models::Beta::BetaResponseVideoFrameOptions, nil]
        optional :frames, -> { OpenAI::Beta::BetaResponseVideoFrameOptions }

        # @!attribute modalities
        #
        #   @return [Array<Symbol, OpenAI::Models::Beta::BetaResponseVideoReadCall::Modality>, nil]
        optional(
          :modalities,
          -> { OpenAI::Internal::Type::ArrayOf[enum: OpenAI::Beta::BetaResponseVideoReadCall::Modality] }
        )

        # @!attribute start_seconds
        #
        #   @return [Float, nil]
        optional :start_seconds, Float

        # @!attribute video_id
        #
        #   @return [String, nil]
        optional :video_id, String

        # @!method initialize(id:, call_id:, status:, agent: nil, compression: nil, end_seconds: nil, execution: nil, file_id: nil, frames: nil, modalities: nil, start_seconds: nil, video_id: nil, type: :video_read_call)
        #   A request to read an interval of video.
        #
        #   @param id [String]
        #
        #   @param call_id [String]
        #
        #   @param status [Symbol, OpenAI::Models::Beta::BetaResponseVideoReadCall::Status]
        #
        #   @param agent [OpenAI::Models::Beta::BetaResponseVideoReadCall::Agent]
        #     The agent that produced this item.
        #
        #   @param compression [Float]
        #
        #   @param end_seconds [Float]
        #
        #   @param execution [Symbol, OpenAI::Models::Beta::BetaResponseVideoReadCall::Execution]
        #
        #   @param file_id [String]
        #     The uploaded video file ID for a server read.
        #
        #   @param frames [OpenAI::Models::Beta::BetaResponseVideoFrameOptions]
        #     Frame sampling, resizing, and crop options for a video read.
        #
        #   @param modalities [Array<Symbol, OpenAI::Models::Beta::BetaResponseVideoReadCall::Modality>]
        #
        #   @param start_seconds [Float]
        #
        #   @param video_id [String]
        #
        #   @param type [Symbol, :video_read_call]

        # @see OpenAI::Models::Beta::BetaResponseVideoReadCall#status
        module Status
          extend OpenAI::Internal::Type::Enum

          IN_PROGRESS = :in_progress
          COMPLETED = :completed
          INCOMPLETE = :incomplete

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # @see OpenAI::Models::Beta::BetaResponseVideoReadCall#agent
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

        # @see OpenAI::Models::Beta::BetaResponseVideoReadCall#execution
        module Execution
          extend OpenAI::Internal::Type::Enum

          CLIENT = :client
          SERVER = :server

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        module Modality
          extend OpenAI::Internal::Type::Enum

          FRAMES = :frames
          AUDIO = :audio

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end
    end

    BetaResponseVideoReadCall = Beta::BetaResponseVideoReadCall
  end
end
