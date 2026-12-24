# frozen_string_literal: true

module OpenAI
  module Models
    module Admin
      module Organization
        # @see OpenAI::Resources::Admin::Organization::Projects#create
        class Project < OpenAI::Internal::Type::BaseModel
          # @!attribute id
          #   The identifier, which can be referenced in API endpoints
          #
          #   @return [String]
          required :id, String

          # @!attribute created_at
          #   The Unix timestamp (in seconds) of when the project was created.
          #
          #   @return [Integer]
          required :created_at, Integer

          # @!attribute object
          #   The object type, which is always `organization.project`
          #
          #   @return [Symbol, :"organization.project"]
          required :object, const: :"organization.project"

          # @!attribute access_programs
          #   The project's saved access settings. For the default project and projects where
          #   the organization manages Daybreak access, `cyber` is read-only and returns
          #   `organization_managed`.
          #
          #   @return [OpenAI::Models::Admin::Organization::Project::AccessPrograms, nil]
          optional :access_programs, -> { OpenAI::Admin::Organization::Project::AccessPrograms }

          # @!attribute archived_at
          #   The Unix timestamp (in seconds) of when the project was archived or `null`.
          #
          #   @return [Integer, nil]
          optional :archived_at, Integer, nil?: true

          # @!attribute external_key_id
          #   The external key associated with the project.
          #
          #   @return [String, nil]
          optional :external_key_id, String, nil?: true

          # @!attribute name
          #   The name of the project. This appears in reporting.
          #
          #   @return [String, nil]
          optional :name, String, nil?: true

          # @!attribute residency
          #   The residency configuration for the project.
          #
          #   @return [Symbol, OpenAI::Models::Admin::Organization::ProjectResidency, nil]
          optional :residency, enum: -> { OpenAI::Admin::Organization::ProjectResidency }

          # @!attribute status
          #   `active` or `archived`
          #
          #   @return [String, nil]
          optional :status, String, nil?: true

          # @!method initialize(id:, created_at:, access_programs: nil, archived_at: nil, external_key_id: nil, name: nil, residency: nil, status: nil, object: :"organization.project")
          #   Represents an individual project.
          #
          #   @param id [String]
          #     The identifier, which can be referenced in API endpoints
          #
          #   @param created_at [Integer]
          #     The Unix timestamp (in seconds) of when the project was created.
          #
          #   @param access_programs [OpenAI::Models::Admin::Organization::Project::AccessPrograms]
          #     The project's saved access settings. For the default project and projects where
          #     the organization manages Daybreak access, `cyber` is read-only and returns
          #     `organization_managed`.
          #
          #   @param archived_at [Integer, nil]
          #     The Unix timestamp (in seconds) of when the project was archived or `null`.
          #
          #   @param external_key_id [String, nil]
          #     The external key associated with the project.
          #
          #   @param name [String, nil]
          #     The name of the project. This appears in reporting.
          #
          #   @param residency [Symbol, OpenAI::Models::Admin::Organization::ProjectResidency]
          #     The residency configuration for the project.
          #
          #   @param status [String, nil]
          #     `active` or `archived`
          #
          #   @param object [Symbol, :"organization.project"]
          #     The object type, which is always `organization.project`

          # @see OpenAI::Models::Admin::Organization::Project#access_programs
          class AccessPrograms < OpenAI::Internal::Type::BaseModel
            # @!attribute cyber
            #   Saved project Cyber access, or organization_managed when the organization
            #   manages access.
            #
            #   @return [Symbol, OpenAI::Models::Admin::Organization::Project::AccessPrograms::Cyber]
            required :cyber, enum: -> { OpenAI::Admin::Organization::Project::AccessPrograms::Cyber }

            # @!method initialize(cyber:)
            #   The project's saved access settings. For the default project and projects where
            #   the organization manages Daybreak access, `cyber` is read-only and returns
            #   `organization_managed`.
            #
            #   @param cyber [Symbol, OpenAI::Models::Admin::Organization::Project::AccessPrograms::Cyber]
            #     Saved project Cyber access, or organization_managed when the organization
            #     manages access.

            # Saved project Cyber access, or organization_managed when the organization
            # manages access.
            #
            # @see OpenAI::Models::Admin::Organization::Project::AccessPrograms#cyber
            module Cyber
              extend OpenAI::Internal::Type::Enum

              STANDARD = :standard
              DAYBREAK_BLUE = :daybreak_blue
              DAYBREAK_RED = :daybreak_red
              ORGANIZATION_MANAGED = :organization_managed

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end
        end
      end
    end
  end
end
