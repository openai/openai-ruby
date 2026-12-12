# frozen_string_literal: true

module OpenAI
  module Models
    module Beta
      class AgentSessionExpirationParam < OpenAI::Internal::Type::BaseModel
        # @!attribute anchor
        #   Session timestamp from which to measure inactivity.
        #
        #   @return [Symbol, :last_active_at]
        required :anchor, const: :last_active_at

        # @!attribute minutes
        #   Minutes of inactivity before the session expires.
        #
        #   @return [Integer]
        required :minutes, Integer

        # @!method initialize(minutes:, anchor: :last_active_at)
        #   @param minutes [Integer]
        #     Minutes of inactivity before the session expires.
        #
        #   @param anchor [Symbol, :last_active_at]
        #     Session timestamp from which to measure inactivity.
      end
    end
  end
end
