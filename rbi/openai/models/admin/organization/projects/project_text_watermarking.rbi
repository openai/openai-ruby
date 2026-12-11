# typed: strong

module OpenAI
  module Models

    module Admin

      module Organization

        ProjectTextWatermarking = Projects::ProjectTextWatermarking

        module Projects

          class ProjectTextWatermarking < OpenAI::Internal::Type::BaseModel

            OrHash = T.type_alias do
              T.any(
                OpenAI::Admin::Organization::Projects::ProjectTextWatermarking,
                OpenAI::Internal::AnyHash
              )
            end

            sig { returns(T::Array[String]) }
            attr_accessor :enabled_model_ids

            sig { returns(Symbol) }
            attr_accessor :object

            sig { returns(OpenAI::Admin::Organization::Projects::ProjectTextWatermarking::Source::TaggedSymbol) }
            attr_accessor :source

            sig do
              params(

                enabled_model_ids: T::Array[String],

                source: OpenAI::Admin::Organization::Projects::ProjectTextWatermarking::Source::OrSymbol,

                object: Symbol
              )
                .returns(T.attached_class)
            end
            def self.new(

              enabled_model_ids:,

              source:,

              object: :"project.text_watermarking"
            )
            end

            sig do
              override.returns(
                {
                  enabled_model_ids: T::Array[String],
                  object: Symbol,
                  source: OpenAI::Admin::Organization::Projects::ProjectTextWatermarking::Source::TaggedSymbol
                }
              )
            end
            def to_hash
            end

            module Source
              extend OpenAI::Internal::Type::Enum

              TaggedSymbol = T.type_alias {
                T.all(Symbol, OpenAI::Admin::Organization::Projects::ProjectTextWatermarking::Source)
              }
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              ORGANIZATION_DEFAULT = T.let(
                :organization_default,
                OpenAI::Admin::Organization::Projects::ProjectTextWatermarking::Source::TaggedSymbol
              )
              PROJECT_OVERRIDE = T.let(
                :project_override,
                OpenAI::Admin::Organization::Projects::ProjectTextWatermarking::Source::TaggedSymbol
              )

              sig {
                override.returns(
                  T::Array[OpenAI::Admin::Organization::Projects::ProjectTextWatermarking::Source::TaggedSymbol]
                )
              }
              def self.values
              end
            end

          end

        end

      end

    end

  end
end
