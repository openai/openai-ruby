# frozen_string_literal: true

module OpenAI
  module Models
    module Beta
      module Agents
        # @see OpenAI::Resources::Beta::Agents::HistoryStores#create
        class HistoryStoreCreateParams < OpenAI::Internal::Type::BaseModel
          extend OpenAI::Internal::Type::RequestParameters::Converter
          include OpenAI::Internal::Type::RequestParameters

          # @!attribute metadata
          #
          #   @return [Hash{Symbol=>String}, nil]
          optional :metadata, OpenAI::Internal::Type::HashOf[String]

          # @!attribute name
          #
          #   @return [String, nil]
          optional :name, String

          # @!method initialize(metadata: nil, name: nil, request_options: {})
          #   @param metadata [Hash{Symbol=>String}]
          #   @param name [String]
          #   @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}]
        end
      end
    end
  end
end
