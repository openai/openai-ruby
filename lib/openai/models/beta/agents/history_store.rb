# frozen_string_literal: true

module OpenAI
  module Models
    module Beta
      module Agents
        # @see OpenAI::Resources::Beta::Agents::HistoryStores#create
        class HistoryStore < OpenAI::Internal::Type::BaseModel
          # @!attribute id
          #
          #   @return [String]
          required :id, String

          # @!attribute created_at
          #
          #   @return [Integer]
          required :created_at, Integer

          # @!attribute metadata
          #
          #   @return [Hash{Symbol=>String}, nil]
          required :metadata, OpenAI::Internal::Type::HashOf[String], nil?: true

          # @!attribute name
          #
          #   @return [String, nil]
          required :name, String, nil?: true

          # @!method initialize(id:, created_at:, metadata:, name:)
          #   @param id [String]
          #   @param created_at [Integer]
          #   @param metadata [Hash{Symbol=>String}, nil]
          #   @param name [String, nil]
        end
      end
    end
  end
end
