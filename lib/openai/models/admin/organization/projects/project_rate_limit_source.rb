# frozen_string_literal: true

module OpenAI
  module Models
    module Admin
      module Organization
        module Projects
          module ProjectRateLimitSource
            extend OpenAI::Internal::Type::Enum

            ORGANIZATION_DEFAULT = :organization_default
            PROJECT_OVERRIDE = :project_override

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        ProjectRateLimitSource = Projects::ProjectRateLimitSource
      end
    end
  end
end
