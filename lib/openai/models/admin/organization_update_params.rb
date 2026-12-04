# frozen_string_literal: true

module OpenAI
  module Models
    module Admin
      # @see OpenAI::Resources::Admin::Organization#update
      class OrganizationUpdateParams < OpenAI::Internal::Type::BaseModel
        extend OpenAI::Internal::Type::RequestParameters::Converter
        include OpenAI::Internal::Type::RequestParameters

        # @!attribute description
        #   Organization description. Send an empty string to clear it.
        #
        #   @return [String, nil]
        optional :description, String

        # @!attribute title
        #   Organization display name, with at least one non-whitespace character.
        #
        #   @return [String, nil]
        optional :title, String

        # @!method initialize(description: nil, title: nil, request_options: {})
        #   @param description [String]
        #     Organization description. Send an empty string to clear it.
        #
        #   @param title [String]
        #     Organization display name, with at least one non-whitespace character.
        #
        #   @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}]
      end
    end
  end
end
