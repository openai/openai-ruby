# frozen_string_literal: true

module OpenAI
  module Models
    module Beta
      module Agents
        module MemoryStores
          # @see OpenAI::Resources::Beta::Agents::MemoryStores::Notes#list
          class NoteListParams < OpenAI::Internal::Type::BaseModel
            extend OpenAI::Internal::Type::RequestParameters::Converter
            include OpenAI::Internal::Type::RequestParameters

            # @!attribute store_id
            #
            #   @return [String]
            required :store_id, String

            # @!attribute after
            #
            #   @return [String, nil]
            optional :after, String, nil?: true

            # @!attribute limit
            #
            #   @return [Integer, nil]
            optional :limit, Integer, nil?: true

            # @!method initialize(store_id:, after: nil, limit: nil, request_options: {})
            #   @param store_id [String]
            #   @param after [String, nil]
            #   @param limit [Integer, nil]
            #   @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}]
          end
        end
      end
    end
  end
end
