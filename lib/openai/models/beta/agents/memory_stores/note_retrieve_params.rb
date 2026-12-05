# frozen_string_literal: true

module OpenAI
  module Models
    module Beta
      module Agents
        module MemoryStores
          # @see OpenAI::Resources::Beta::Agents::MemoryStores::Notes#retrieve
          class NoteRetrieveParams < OpenAI::Internal::Type::BaseModel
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

            # @!method initialize(store_id:, note_id:, request_options: {})
            #   @param store_id [String]
            #   @param note_id [String]
            #   @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}]
          end
        end
      end
    end
  end
end
