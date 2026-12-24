# frozen_string_literal: true

module OpenAI
  module Models
    # @see OpenAI::Resources::Models#list
    class ModelListParams < OpenAI::Internal::Type::BaseModel
      extend OpenAI::Internal::Type::RequestParameters::Converter
      include OpenAI::Internal::Type::RequestParameters

      # @!attribute after
      #   Pass the previous page's last_id to continue when has_more is true. Each request
      #   uses the current catalog and permissions. If the model is no longer visible, the
      #   request returns a 400 error. Omit after to restart from the beginning.
      #
      #   @return [String, nil]
      optional :after, String

      # @!attribute limit
      #   Maximum number of models to return. Defaults to 10,000.
      #
      #   @return [Integer, nil]
      optional :limit, Integer

      # @!attribute order
      #   Sort by creation time. Use `desc` for newest first (the default) or `asc` for
      #   oldest first. Exact ties are ordered by model ID in the same direction. Keep the
      #   same order when continuing.
      #
      #   @return [Symbol, OpenAI::Models::ModelListParams::Order, nil]
      optional :order, enum: -> { OpenAI::ModelListParams::Order }

      # @!method initialize(after: nil, limit: nil, order: nil, request_options: {})
      #   @param after [String]
      #     Pass the previous page's last_id to continue when has_more is true. Each request
      #     uses the current catalog and permissions. If the model is no longer visible, the
      #     request returns a 400 error. Omit after to restart from the beginning.
      #
      #   @param limit [Integer]
      #     Maximum number of models to return. Defaults to 10,000.
      #
      #   @param order [Symbol, OpenAI::Models::ModelListParams::Order]
      #     Sort by creation time. Use `desc` for newest first (the default) or `asc` for
      #     oldest first. Exact ties are ordered by model ID in the same direction. Keep the
      #     same order when continuing.
      #
      #   @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}]

      # Sort by creation time. Use `desc` for newest first (the default) or `asc` for
      # oldest first. Exact ties are ordered by model ID in the same direction. Keep the
      # same order when continuing.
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
