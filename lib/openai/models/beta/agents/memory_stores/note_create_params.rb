# frozen_string_literal: true

module OpenAI
  module Models
    module Beta
      module Agents
        module MemoryStores
          # @see OpenAI::Resources::Beta::Agents::MemoryStores::Notes#create
          class NoteCreateParams < OpenAI::Internal::Type::BaseModel
            extend OpenAI::Internal::Type::RequestParameters::Converter
            include OpenAI::Internal::Type::RequestParameters

            # @!attribute store_id
            #
            #   @return [String]
            required :store_id, String

            # @!attribute content
            #
            #   @return [String]
            required :content, String

            # @!attribute path
            #
            #   @return [String]
            required :path, String

            # @!method initialize(store_id:, content:, path:, request_options: {})
            #   @param store_id [String]
            #   @param content [String]
            #   @param path [String]
            #   @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}]
          end
        end
      end
    end
  end
end
