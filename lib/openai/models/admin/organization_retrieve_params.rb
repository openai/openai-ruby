# frozen_string_literal: true

module OpenAI
  module Models
    module Admin
      # @see OpenAI::Resources::Admin::Organization#retrieve
      class OrganizationRetrieveParams < OpenAI::Internal::Type::BaseModel
        extend OpenAI::Internal::Type::RequestParameters::Converter
        include OpenAI::Internal::Type::RequestParameters

        # @!method initialize(request_options: {})
        #   @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}]
      end
    end
  end
end
