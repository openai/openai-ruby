# frozen_string_literal: true

module OpenAI
  module Models
    module Admin
      module Organization
        # @see OpenAI::Resources::Admin::Organization::Projects#update
        class ProjectUpdateParams < OpenAI::Internal::Type::BaseModel
          extend OpenAI::Internal::Type::RequestParameters::Converter
          include OpenAI::Internal::Type::RequestParameters

          # @!attribute project_id
          #
          #   @return [String]
          required :project_id, String

          # @!attribute access_programs
          #   Access settings for an existing project. Omit this field to keep the current
          #   settings. Send changes to `external_key_id` in a separate request.
          #
          #   @return [OpenAI::Models::Admin::Organization::ProjectUpdateParams::AccessPrograms, nil]
          optional :access_programs, -> { OpenAI::Admin::Organization::ProjectUpdateParams::AccessPrograms }

          # @!attribute external_key_id
          #   External key ID to associate with the project.
          #
          #   @return [String, nil]
          optional :external_key_id, String, nil?: true

          # @!attribute geography
          #   @deprecated
          #
          #   Geography for the project. Deprecated: use `residency` when creating a project
          #   to configure data residency. This field is retained for backward compatibility.
          #
          #   @return [String, nil]
          optional :geography, String, nil?: true

          # @!attribute name
          #   The updated name of the project, this name appears in reports.
          #
          #   @return [String, nil]
          optional :name, String, nil?: true

          # @!method initialize(project_id:, access_programs: nil, external_key_id: nil, geography: nil, name: nil, request_options: {})
          #   @param project_id [String]
          #
          #   @param access_programs [OpenAI::Models::Admin::Organization::ProjectUpdateParams::AccessPrograms]
          #     Access settings for an existing project. Omit this field to keep the current
          #     settings. Send changes to `external_key_id` in a separate request.
          #
          #   @param external_key_id [String, nil]
          #     External key ID to associate with the project.
          #
          #   @param geography [String, nil]
          #     Geography for the project. Deprecated: use `residency` when creating a project
          #     to configure data residency. This field is retained for backward compatibility.
          #
          #   @param name [String, nil]
          #     The updated name of the project, this name appears in reports.
          #
          #   @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}]

          class AccessPrograms < OpenAI::Internal::Type::BaseModel
            # @!attribute cyber
            #   Use `standard` or `daybreak_blue` to disable or enable Daybreak Blue. The API
            #   rejects `daybreak_red` and changes to Cyber access on Red projects. Log into the
            #   dashboard using SSO or phishing-resistant MFA to change Daybreak Red access.
            #
            #   @return [Symbol, OpenAI::Models::Admin::Organization::ProjectUpdateParams::AccessPrograms::Cyber, nil]
            optional :cyber, enum: -> { OpenAI::Admin::Organization::ProjectUpdateParams::AccessPrograms::Cyber }

            # @!method initialize(cyber: nil)
            #   Access settings for an existing project. Omit this field to keep the current
            #   settings. Send changes to `external_key_id` in a separate request.
            #
            #   @param cyber [Symbol, OpenAI::Models::Admin::Organization::ProjectUpdateParams::AccessPrograms::Cyber]
            #     Use `standard` or `daybreak_blue` to disable or enable Daybreak Blue. The API
            #     rejects `daybreak_red` and changes to Cyber access on Red projects. Log into the
            #     dashboard using SSO or phishing-resistant MFA to change Daybreak Red access.

            # Use `standard` or `daybreak_blue` to disable or enable Daybreak Blue. The API
            # rejects `daybreak_red` and changes to Cyber access on Red projects. Log into the
            # dashboard using SSO or phishing-resistant MFA to change Daybreak Red access.
            #
            # @see OpenAI::Models::Admin::Organization::ProjectUpdateParams::AccessPrograms#cyber
            module Cyber
              extend OpenAI::Internal::Type::Enum

              STANDARD = :standard
              DAYBREAK_BLUE = :daybreak_blue

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end
        end
      end
    end
  end
end
