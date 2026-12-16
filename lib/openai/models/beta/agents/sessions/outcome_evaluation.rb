# frozen_string_literal: true

module OpenAI
  module Models
    module Beta
      module Agents
        module Sessions
          # @see OpenAI::Resources::Beta::Agents::Sessions::OutcomeEvaluations#retrieve
          class OutcomeEvaluation < OpenAI::Internal::Type::BaseModel
            # @!attribute id
            #
            #   @return [String]
            required :id, String

            # @!attribute error
            #
            #   @return [OpenAI::Models::Beta::Agents::Sessions::OutcomeEvaluation::Error, nil]
            required :error, -> { OpenAI::Beta::Agents::Sessions::OutcomeEvaluation::Error }, nil?: true

            # @!attribute feedback
            #
            #   @return [String, nil]
            required :feedback, String, nil?: true

            # @!attribute iteration
            #
            #   @return [Integer]
            required :iteration, Integer

            # @!attribute outcome_id
            #
            #   @return [String]
            required :outcome_id, String

            # @!attribute session_id
            #
            #   @return [String]
            required :session_id, String

            # @!attribute status
            #
            #   @return [Symbol, OpenAI::Models::Beta::Agents::Sessions::OutcomeEvaluation::Status]
            required :status, enum: -> { OpenAI::Beta::Agents::Sessions::OutcomeEvaluation::Status }

            # @!attribute turn_id
            #
            #   @return [String]
            required :turn_id, String

            # @!attribute usage
            #   Tokens used by this evaluation alone, or null when unavailable.
            #
            #   @return [OpenAI::Models::Beta::TokenUsage, nil]
            required :usage, -> { OpenAI::Beta::TokenUsage }, nil?: true

            # @!attribute verdict
            #
            #   @return [Symbol, OpenAI::Models::Beta::Agents::Sessions::OutcomeEvaluation::Verdict, nil]
            required(
              :verdict,
              enum: -> {
                OpenAI::Beta::Agents::Sessions::OutcomeEvaluation::Verdict
              },
              nil?: true
            )

            # @!method initialize(id:, error:, feedback:, iteration:, outcome_id:, session_id:, status:, turn_id:, usage:, verdict:)
            #   @param id [String]
            #
            #   @param error [OpenAI::Models::Beta::Agents::Sessions::OutcomeEvaluation::Error, nil]
            #
            #   @param feedback [String, nil]
            #
            #   @param iteration [Integer]
            #
            #   @param outcome_id [String]
            #
            #   @param session_id [String]
            #
            #   @param status [Symbol, OpenAI::Models::Beta::Agents::Sessions::OutcomeEvaluation::Status]
            #
            #   @param turn_id [String]
            #
            #   @param usage [OpenAI::Models::Beta::TokenUsage, nil]
            #     Tokens used by this evaluation alone, or null when unavailable.
            #
            #   @param verdict [Symbol, OpenAI::Models::Beta::Agents::Sessions::OutcomeEvaluation::Verdict, nil]

            # @see OpenAI::Models::Beta::Agents::Sessions::OutcomeEvaluation#error
            class Error < OpenAI::Internal::Type::BaseModel
              # @!attribute code
              #
              #   @return [String]
              required :code, String

              # @!attribute message
              #
              #   @return [String]
              required :message, String

              # @!method initialize(code:, message:)
              #   @param code [String]
              #   @param message [String]
            end

            # @see OpenAI::Models::Beta::Agents::Sessions::OutcomeEvaluation#status
            module Status
              extend OpenAI::Internal::Type::Enum

              QUEUED = :queued
              IN_PROGRESS = :in_progress
              COMPLETED = :completed
              INTERRUPTED = :interrupted
              FAILED = :failed

              # @!method self.values
              #   @return [Array<Symbol>]
            end

            # @see OpenAI::Models::Beta::Agents::Sessions::OutcomeEvaluation#verdict
            module Verdict
              extend OpenAI::Internal::Type::Enum

              PASS = :pass
              NEEDS_REVISION = :needs_revision

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end
        end
      end
    end
  end
end
