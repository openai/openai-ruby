# frozen_string_literal: true

module OpenAI
  module Models
    module Admin
      module Organization
        # @see OpenAI::Resources::Admin::Organization::Webhooks#create
        class WebhookCreateParams < OpenAI::Internal::Type::BaseModel
          extend OpenAI::Internal::Type::RequestParameters::Converter
          include OpenAI::Internal::Type::RequestParameters

          # @!attribute event_types
          #   The event types that trigger deliveries to this endpoint.
          #
          #   @return [Array<String>]
          required :event_types, OpenAI::Internal::Type::ArrayOf[String]

          # @!attribute name
          #   A human-readable name for the webhook endpoint.
          #
          #   @return [String]
          required :name, String

          # @!attribute url
          #   The HTTPS URL that receives webhook deliveries.
          #
          #   @return [String]
          required :url, String

          # @!method initialize(event_types:, name:, url:, request_options: {})
          #   @param event_types [Array<String>]
          #     The event types that trigger deliveries to this endpoint.
          #
          #   @param name [String]
          #     A human-readable name for the webhook endpoint.
          #
          #   @param url [String]
          #     The HTTPS URL that receives webhook deliveries.
          #
          #   @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}]
        end
      end
    end
  end
end
