# frozen_string_literal: true

module OpenAI
  module Models
    module Admin
      module Organization
        # @see OpenAI::Resources::Admin::Organization::Webhooks#update
        class WebhookUpdateParams < OpenAI::Internal::Type::BaseModel
          extend OpenAI::Internal::Type::RequestParameters::Converter
          include OpenAI::Internal::Type::RequestParameters

          # @!attribute webhook_endpoint_id
          #
          #   @return [String]
          required :webhook_endpoint_id, String

          # @!attribute event_types
          #   The complete set of event types that should trigger deliveries.
          #
          #   @return [Array<String>, nil]
          optional :event_types, OpenAI::Internal::Type::ArrayOf[String]

          # @!attribute name
          #   A new human-readable name for the webhook endpoint.
          #
          #   @return [String, nil]
          optional :name, String

          # @!attribute url
          #   A new HTTPS URL that receives webhook deliveries.
          #
          #   @return [String, nil]
          optional :url, String

          # @!method initialize(webhook_endpoint_id:, event_types: nil, name: nil, url: nil, request_options: {})
          #   @param webhook_endpoint_id [String]
          #
          #   @param event_types [Array<String>]
          #     The complete set of event types that should trigger deliveries.
          #
          #   @param name [String]
          #     A new human-readable name for the webhook endpoint.
          #
          #   @param url [String]
          #     A new HTTPS URL that receives webhook deliveries.
          #
          #   @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}]
        end
      end
    end
  end
end
