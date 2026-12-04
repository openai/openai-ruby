# frozen_string_literal: true

module OpenAI
  module Models
    module Admin
      # @see OpenAI::Resources::Admin::Organization#retrieve
      class OrganizationProfile < OpenAI::Internal::Type::BaseModel
        # @!attribute id
        #   The public organization ID.
        #
        #   @return [String]
        required :id, String

        # @!attribute created_at
        #
        #   @return [Integer]
        required :created_at, Integer

        # @!attribute description
        #
        #   @return [String, nil]
        required :description, String, nil?: true

        # @!attribute name
        #   The organization slug.
        #
        #   @return [String, nil]
        required :name, String, nil?: true

        # @!attribute object
        #
        #   @return [Symbol, :organization]
        required :object, const: :organization

        # @!attribute personal
        #
        #   @return [Boolean]
        required :personal, OpenAI::Internal::Type::Boolean

        # @!attribute title
        #   The organization display name.
        #
        #   @return [String, nil]
        required :title, String, nil?: true

        # @!method initialize(id:, created_at:, description:, name:, personal:, title:, object: :organization)
        #   @param id [String]
        #     The public organization ID.
        #
        #   @param created_at [Integer]
        #
        #   @param description [String, nil]
        #
        #   @param name [String, nil]
        #     The organization slug.
        #
        #   @param personal [Boolean]
        #
        #   @param title [String, nil]
        #     The organization display name.
        #
        #   @param object [Symbol, :organization]
      end
    end
  end
end
