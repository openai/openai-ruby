# frozen_string_literal: true

require_relative "../../../models/webhooks/webhook_endpoint_with_secret"

module OpenAI
  module Models
    module Webhooks
      class WebhookEndpointWithSecret
        # Preserve method ownership while using BaseModel's recursive diagnostic redaction.
        # rubocop:disable Lint/UselessMethodDefinition
        def to_s = super
        def inspect = super
        # rubocop:enable Lint/UselessMethodDefinition
      end
    end
  end
end
