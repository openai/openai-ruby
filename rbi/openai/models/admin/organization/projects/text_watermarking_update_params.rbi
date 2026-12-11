# typed: strong

module OpenAI
  module Models

    module Admin

      module Organization

        module Projects

          class TextWatermarkingUpdateParams < OpenAI::Internal::Type::BaseModel

            extend OpenAI::Internal::Type::RequestParameters::Converter
            include OpenAI::Internal::Type::RequestParameters

            OrHash = T.type_alias do
              T.any(
                OpenAI::Admin::Organization::Projects::TextWatermarkingUpdateParams,
                OpenAI::Internal::AnyHash
              )
            end

            sig { returns(String) }
            attr_accessor :project_id

            # Replace the selected model IDs. An empty list disables watermarking. Accepts at
            # most 100 distinct model IDs; duplicates are ignored.
            sig { returns(T.nilable(T::Array[String])) }
            attr_reader :enabled_model_ids

            sig { params(enabled_model_ids: T::Array[String]).void }
            attr_writer :enabled_model_ids

            # Use organization_default to restore inheritance without enabled_model_ids. Use
            # project_override with enabled_model_ids to create an override. A model list
            # without source also creates an override.
            sig {
              returns(T.nilable(OpenAI::Admin::Organization::Projects::TextWatermarkingUpdateParams::Source::OrSymbol))
            }
            attr_reader :source

            sig {
              params(source: OpenAI::Admin::Organization::Projects::TextWatermarkingUpdateParams::Source::OrSymbol).void
            }
            attr_writer :source

            sig do
              params(

                project_id: String,

                enabled_model_ids: T::Array[String],

                source: OpenAI::Admin::Organization::Projects::TextWatermarkingUpdateParams::Source::OrSymbol,

                request_options: OpenAI::RequestOptions::OrHash
              )
                .returns(T.attached_class)
            end
            def self.new(

              project_id:,

              # Replace the selected model IDs. An empty list disables watermarking. Accepts at
              # most 100 distinct model IDs; duplicates are ignored.
              enabled_model_ids: nil,

              # Use organization_default to restore inheritance without enabled_model_ids. Use
              # project_override with enabled_model_ids to create an override. A model list
              # without source also creates an override.
              source: nil,

              request_options: {}
            )
            end

            sig do
              override.returns(
                {
                  project_id: String,
                  enabled_model_ids: T::Array[String],
                  source: OpenAI::Admin::Organization::Projects::TextWatermarkingUpdateParams::Source::OrSymbol,
                  request_options: OpenAI::RequestOptions
                }
              )
            end
            def to_hash
            end

            # Use organization_default to restore inheritance without enabled_model_ids. Use
            # project_override with enabled_model_ids to create an override. A model list
            # without source also creates an override.
            module Source
              extend OpenAI::Internal::Type::Enum

              TaggedSymbol = T.type_alias {
                T.all(Symbol, OpenAI::Admin::Organization::Projects::TextWatermarkingUpdateParams::Source)
              }
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              ORGANIZATION_DEFAULT = T.let(
                :organization_default,
                OpenAI::Admin::Organization::Projects::TextWatermarkingUpdateParams::Source::TaggedSymbol
              )
              PROJECT_OVERRIDE = T.let(
                :project_override,
                OpenAI::Admin::Organization::Projects::TextWatermarkingUpdateParams::Source::TaggedSymbol
              )

              sig {
                override.returns(
                  T::Array[OpenAI::Admin::Organization::Projects::TextWatermarkingUpdateParams::Source::TaggedSymbol]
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
