# frozen_string_literal: true

module OpenAI
  module Models
    module Admin
      module Organization
        # @see OpenAI::Resources::Admin::Organization::Webhooks#list
        class WebhookListParams < OpenAI::Internal::Type::BaseModel
          extend OpenAI::Internal::Type::RequestParameters::Converter
          include OpenAI::Internal::Type::RequestParameters

          # @!attribute after
          #   ID of the last webhook endpoint from the previous page.
          #
          #   @return [String, nil]
          optional :after, String, nil?: true

          # @!attribute limit
          #   Maximum number of webhook endpoints to return. Defaults to 20.
          #
          #   @return [Integer, nil]
          optional :limit, Integer

          # @!attribute order
          #   Creation order, with ID as the tie-breaker.
          #
          #   @return [Symbol, OpenAI::Models::Admin::Organization::WebhookListParams::Order, nil]
          optional :order, enum: -> { OpenAI::Admin::Organization::WebhookListParams::Order }

          # @!method initialize(after: nil, limit: nil, order: nil, request_options: {})
          #   @param after [String, nil]
          #     ID of the last webhook endpoint from the previous page.
          #
          #   @param limit [Integer]
          #     Maximum number of webhook endpoints to return. Defaults to 20.
          #
          #   @param order [Symbol, OpenAI::Models::Admin::Organization::WebhookListParams::Order]
          #     Creation order, with ID as the tie-breaker.
          #
          #   @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}]

          # Creation order, with ID as the tie-breaker.
          module Order
            extend OpenAI::Internal::Type::Enum

            ASC = :asc
            DESC = :desc

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end
      end
    end
  end
end
