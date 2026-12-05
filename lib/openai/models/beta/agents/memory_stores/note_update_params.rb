# frozen_string_literal: true

module OpenAI
  module Models
    module Beta
      module Agents
        module MemoryStores
          # @see OpenAI::Resources::Beta::Agents::MemoryStores::Notes#update
          class NoteUpdateParams < OpenAI::Internal::Type::BaseModel
            extend OpenAI::Internal::Type::RequestParameters::Converter
            include OpenAI::Internal::Type::RequestParameters

            # @!attribute store_id
            #
            #   @return [String]
            required :store_id, String

            # @!attribute note_id
            #
            #   @return [String]
            required :note_id, String

            # @!attribute content
            #
            #   @return [String]
            required :content, String

            # @!attribute expected_revision
            #
            #   @return [Integer]
            required :expected_revision, Integer

            # @!method initialize(store_id:, note_id:, content:, expected_revision:, request_options: {})
            #   @param store_id [String]
            #   @param note_id [String]
            #   @param content [String]
            #   @param expected_revision [Integer]
            #   @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}]
          end
        end
      end
    end
  end
end
