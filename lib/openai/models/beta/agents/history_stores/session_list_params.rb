# frozen_string_literal: true

module OpenAI
  module Models
    module Beta
      module Agents
        module HistoryStores
          # @see OpenAI::Resources::Beta::Agents::HistoryStores::Sessions#list
          class SessionListParams < OpenAI::Internal::Type::BaseModel
            extend OpenAI::Internal::Type::RequestParameters::Converter
            include OpenAI::Internal::Type::RequestParameters

            # @!attribute store_id
            #
            #   @return [String]
            required :store_id, String

            # @!attribute limit
            #
            #   @return [Integer, nil]
            optional :limit, Integer, nil?: true

            # @!attribute page
            #   Pass the next cursor from the previous page, even if that page was empty.
            #
            #   @return [String, nil]
            optional :page, String, nil?: true

            # @!method initialize(store_id:, limit: nil, page: nil, request_options: {})
            #   @param store_id [String]
            #
            #   @param limit [Integer, nil]
            #
            #   @param page [String, nil]
            #     Pass the next cursor from the previous page, even if that page was empty.
            #
            #   @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}]
          end
        end
      end
    end
  end
end
