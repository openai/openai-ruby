# frozen_string_literal: true

module OpenAI
  module Models
    module Beta
      class SessionTurnError < OpenAI::Internal::Type::BaseModel
        # @!attribute code
        #   A stable, machine-readable failure category.
        #
        #   @return [Symbol, OpenAI::Models::Beta::SessionTurnError::Code]
        required :code, enum: -> { OpenAI::Beta::SessionTurnError::Code }

        # @!attribute message
        #   A customer-safe explanation of the failure.
        #
        #   @return [String]
        required :message, String

        # @!method initialize(code:, message:)
        #   A customer-safe error describing why a session request failed.
        #
        #   @param code [Symbol, OpenAI::Models::Beta::SessionTurnError::Code]
        #     A stable, machine-readable failure category.
        #
        #   @param message [String]
        #     A customer-safe explanation of the failure.

        # A stable, machine-readable failure category.
        #
        # @see OpenAI::Models::Beta::SessionTurnError#code
        module Code
          extend OpenAI::Internal::Type::Enum

          # The request exceeds the model's context window.
          CONTEXT_LENGTH_EXCEEDED = :context_length_exceeded

          # The model reached its output token limit before finishing the response.
          MAX_OUTPUT_TOKENS = :max_output_tokens

          # The session has reached its usage budget.
          SESSION_BUDGET_EXCEEDED = :session_budget_exceeded

          # The organization has reached a usage, plan, or billing limit.
          USAGE_LIMIT_EXCEEDED = :usage_limit_exceeded

          # The API key has reached its enforced spend limit.
          API_KEY_SPEND_LIMIT_EXCEEDED = :api_key_spend_limit_exceeded

          # The project has reached its enforced spend limit.
          PROJECT_SPEND_LIMIT_EXCEEDED = :project_spend_limit_exceeded

          # The organization has reached its enforced spend limit.
          ORGANIZATION_SPEND_LIMIT_EXCEEDED = :organization_spend_limit_exceeded

          # The organization has reached its OpenAI-assigned usage limit.
          ORGANIZATION_USAGE_LIMIT_EXCEEDED = :organization_usage_limit_exceeded

          # Billing is not active for the account.
          BILLING_NOT_ACTIVE = :billing_not_active

          # The organization has no API credits remaining.
          CREDIT_BALANCE_EXHAUSTED = :credit_balance_exhausted

          # The request exceeds the available rate limit.
          RATE_LIMIT_EXCEEDED = :rate_limit_exceeded

          # Flex processing is temporarily unavailable.
          FLEX_UNAVAILABLE = :flex_unavailable

          # The model service is temporarily overloaded.
          SERVER_OVERLOADED = :server_overloaded

          # The request was rejected by a safety policy.
          CYBER_POLICY = :cyber_policy

          # The request was blocked by the safety systems.
          MISALIGNMENT_POLICY_VIOLATION = :misalignment_policy_violation

          # Audio input is unavailable for the organization.
          AUDIO_INPUT_UNAVAILABLE = :audio_input_unavailable

          # The request could not connect to the model service.
          CONNECTION_FAILED = :connection_failed

          # The model service encountered an unexpected error.
          SERVER_ERROR = :server_error

          # The API credentials are invalid or lack the required access.
          AUTHENTICATION_ERROR = :authentication_error

          # The request contains invalid input or configuration.
          INVALID_REQUEST = :invalid_request

          # The requested model or resource is unavailable.
          RESOURCE_NOT_FOUND = :resource_not_found

          # The request could not complete in its execution environment.
          SANDBOX_ERROR = :sandbox_error

          # The executor must be upgraded before it can run this turn.
          EXECUTOR_VERSION_INCOMPATIBLE = :executor_version_incompatible

          # The session cannot accept additional input while a request is running.
          ACTIVE_TURN_NOT_STEERABLE = :active_turn_not_steerable

          # The request timed out before the model service responded.
          REQUEST_TIMEOUT = :request_timeout

          # An unexpected internal error prevented the session request from completing.
          INTERNAL_ERROR = :internal_error

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end
    end
  end
end
