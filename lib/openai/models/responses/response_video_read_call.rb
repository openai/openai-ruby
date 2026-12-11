# frozen_string_literal: true

module OpenAI
  module Models
    module Responses
      class ResponseVideoReadCall < OpenAI::Internal::Type::BaseModel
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
        #   @return [Symbol, OpenAI::Models::Responses::ResponseVideoReadCall::Status]
        required :status, enum: -> { OpenAI::Responses::ResponseVideoReadCall::Status }

        # @!attribute type
        #
        #   @return [Symbol, :video_read_call]
        required :type, const: :video_read_call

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
        #   @return [Symbol, OpenAI::Models::Responses::ResponseVideoReadCall::Execution, nil]
        optional :execution, enum: -> { OpenAI::Responses::ResponseVideoReadCall::Execution }

        # @!attribute file_id
        #   The uploaded video file ID for a server read.
        #
        #   @return [String, nil]
        optional :file_id, String

        # @!attribute frames
        #   Frame sampling, resizing, and crop options for a video read.
        #
        #   @return [OpenAI::Models::Responses::ResponseVideoFrameOptions, nil]
        optional :frames, -> { OpenAI::Responses::ResponseVideoFrameOptions }

        # @!attribute modalities
        #
        #   @return [Array<Symbol, OpenAI::Models::Responses::ResponseVideoReadCall::Modality>, nil]
        optional(
          :modalities,
          -> { OpenAI::Internal::Type::ArrayOf[enum: OpenAI::Responses::ResponseVideoReadCall::Modality] }
        )

        # @!attribute start_seconds
        #
        #   @return [Float, nil]
        optional :start_seconds, Float

        # @!attribute video_id
        #
        #   @return [String, nil]
        optional :video_id, String

        # @!method initialize(id:, call_id:, status:, compression: nil, end_seconds: nil, execution: nil, file_id: nil, frames: nil, modalities: nil, start_seconds: nil, video_id: nil, type: :video_read_call)
        #   A request to read an interval of video.
        #
        #   @param id [String]
        #
        #   @param call_id [String]
        #
        #   @param status [Symbol, OpenAI::Models::Responses::ResponseVideoReadCall::Status]
        #
        #   @param compression [Float]
        #
        #   @param end_seconds [Float]
        #
        #   @param execution [Symbol, OpenAI::Models::Responses::ResponseVideoReadCall::Execution]
        #
        #   @param file_id [String]
        #     The uploaded video file ID for a server read.
        #
        #   @param frames [OpenAI::Models::Responses::ResponseVideoFrameOptions]
        #     Frame sampling, resizing, and crop options for a video read.
        #
        #   @param modalities [Array<Symbol, OpenAI::Models::Responses::ResponseVideoReadCall::Modality>]
        #
        #   @param start_seconds [Float]
        #
        #   @param video_id [String]
        #
        #   @param type [Symbol, :video_read_call]

        # @see OpenAI::Models::Responses::ResponseVideoReadCall#status
        module Status
          extend OpenAI::Internal::Type::Enum

          IN_PROGRESS = :in_progress
          COMPLETED = :completed
          INCOMPLETE = :incomplete

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # @see OpenAI::Models::Responses::ResponseVideoReadCall#execution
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
  end
end
