# typed: strong

module OpenAI
  module Models

    module Admin

      module Organization

        ProjectRateLimitSource = Projects::ProjectRateLimitSource

        module Projects

          module ProjectRateLimitSource
            extend OpenAI::Internal::Type::Enum

            TaggedSymbol = T.type_alias {
              T.all(Symbol, OpenAI::Admin::Organization::Projects::ProjectRateLimitSource)
            }
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            ORGANIZATION_DEFAULT = T.let(
              :organization_default,
              OpenAI::Admin::Organization::Projects::ProjectRateLimitSource::TaggedSymbol
            )
            PROJECT_OVERRIDE = T.let(
              :project_override,
              OpenAI::Admin::Organization::Projects::ProjectRateLimitSource::TaggedSymbol
            )

            sig {
              override.returns(T::Array[OpenAI::Admin::Organization::Projects::ProjectRateLimitSource::TaggedSymbol])
            }
            def self.values
            end
          end

        end

      end

    end

  end
end
