# frozen_string_literal: true

module OpenAI
  module Models
    module Beta
      module Agents
        # @see OpenAI::Resources::Beta::Agents::HistoryStores#update
        class HistoryStoreUpdateParams < OpenAI::Internal::Type::BaseModel
          extend OpenAI::Internal::Type::RequestParameters::Converter
          include OpenAI::Internal::Type::RequestParameters

          # @!attribute store_id
          #
          #   @return [String]
          required :store_id, String

          # @!attribute metadata
          #
          #   @return [Hash{Symbol=>String}, nil]
          optional :metadata, OpenAI::Internal::Type::HashOf[String]

          # @!attribute name
          #
          #   @return [String, nil]
          optional :name, String

          # @!method initialize(store_id:, metadata: nil, name: nil, request_options: {})
          #   @param store_id [String]
          #   @param metadata [Hash{Symbol=>String}]
          #   @param name [String]
          #   @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}]
        end
      end
    end
  end
end
