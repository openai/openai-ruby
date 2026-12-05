# frozen_string_literal: true

module OpenAI
  module Models
    module Beta
      module Agents
        module MemoryStores
          # @see OpenAI::Resources::Beta::Agents::MemoryStores::Notes#list
          class MemoryNoteMetadata < OpenAI::Internal::Type::BaseModel
            # @!attribute id
            #
            #   @return [String]
            required :id, String

            # @!attribute created_at
            #
            #   @return [Integer]
            required :created_at, Integer

            # @!attribute path
            #
            #   @return [String]
            required :path, String

            # @!attribute revision
            #
            #   @return [Integer]
            required :revision, Integer

            # @!attribute updated_at
            #
            #   @return [Integer]
            required :updated_at, Integer

            # @!method initialize(id:, created_at:, path:, revision:, updated_at:)
            #   @param id [String]
            #   @param created_at [Integer]
            #   @param path [String]
            #   @param revision [Integer]
            #   @param updated_at [Integer]
          end
        end
      end
    end
  end
end
