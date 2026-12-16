# frozen_string_literal: true

module OpenAI
  module Models
    module Admin
      module Organization
        # @see OpenAI::Resources::Admin::Organization::Webhooks#test_
        class WebhookTestParams < OpenAI::Internal::Type::BaseModel
          extend OpenAI::Internal::Type::RequestParameters::Converter
          include OpenAI::Internal::Type::RequestParameters

          # @!attribute webhook_endpoint_id
          #
          #   @return [String]
          required :webhook_endpoint_id, String

          # @!attribute event_type
          #   The event type to send as a sample delivery.
          #
          #   @return [String]
          required :event_type, String

          # @!method initialize(webhook_endpoint_id:, event_type:, request_options: {})
          #   @param webhook_endpoint_id [String]
          #
          #   @param event_type [String]
          #     The event type to send as a sample delivery.
          #
          #   @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}]
        end
      end
    end
  end
end
