# typed: strong

module OpenAI
  module Models

    module Admin

      module Organization

        class ProjectUpdateParams < OpenAI::Internal::Type::BaseModel

          extend OpenAI::Internal::Type::RequestParameters::Converter
          include OpenAI::Internal::Type::RequestParameters

          OrHash = T.type_alias do
            T.any(
              OpenAI::Admin::Organization::ProjectUpdateParams,
              OpenAI::Internal::AnyHash
            )
          end

          sig { returns(String) }
          attr_accessor :project_id

          # Access settings for an existing project. Omit this field to keep the current
          # settings. Send changes to `external_key_id` in a separate request.
          sig { returns(T.nilable(OpenAI::Admin::Organization::ProjectUpdateParams::AccessPrograms::OrHash)) }
          attr_reader :access_programs

          sig {
            params(access_programs: OpenAI::Admin::Organization::ProjectUpdateParams::AccessPrograms::OrHash).void
          }
          attr_writer :access_programs

          # External key ID to associate with the project.
          sig { returns(T.nilable(String)) }
          attr_accessor :external_key_id

          # Geography for the project. Deprecated: use `residency` when creating a project
          # to configure data residency. This field is retained for backward compatibility.
          sig { returns(T.nilable(String)) }
          attr_accessor :geography

          # The updated name of the project, this name appears in reports.
          sig { returns(T.nilable(String)) }
          attr_accessor :name

          sig do
            params(

              project_id: String,

              access_programs: OpenAI::Admin::Organization::ProjectUpdateParams::AccessPrograms::OrHash,

              external_key_id: T.nilable(String),

              geography: T.nilable(String),

              name: T.nilable(String),

              request_options: OpenAI::RequestOptions::OrHash
            )
              .returns(T.attached_class)
          end
          def self.new(

            project_id:,

            # Access settings for an existing project. Omit this field to keep the current
            # settings. Send changes to `external_key_id` in a separate request.
            access_programs: nil,

            # External key ID to associate with the project.
            external_key_id: nil,

            # Geography for the project. Deprecated: use `residency` when creating a project
            # to configure data residency. This field is retained for backward compatibility.
            geography: nil,

            # The updated name of the project, this name appears in reports.
            name: nil,

            request_options: {}
          )
          end

          sig do
            override.returns(
              {
                project_id: String,
                access_programs: OpenAI::Admin::Organization::ProjectUpdateParams::AccessPrograms::OrHash,
                external_key_id: T.nilable(String),
                geography: T.nilable(String),
                name: T.nilable(String),
                request_options: OpenAI::RequestOptions
              }
            )
          end
          def to_hash
          end

          class AccessPrograms < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Admin::Organization::ProjectUpdateParams::AccessPrograms,
                OpenAI::Internal::AnyHash
              )
            end

            # Use `standard` or `daybreak_blue` to disable or enable Daybreak Blue. The API
            # rejects `daybreak_red` and changes to Cyber access on Red projects. Log into the
            # dashboard using SSO or phishing-resistant MFA to change Daybreak Red access.
            sig {
              returns(T.nilable(OpenAI::Admin::Organization::ProjectUpdateParams::AccessPrograms::Cyber::OrSymbol))
            }
            attr_reader :cyber

            sig {
              params(cyber: OpenAI::Admin::Organization::ProjectUpdateParams::AccessPrograms::Cyber::OrSymbol).void
            }
            attr_writer :cyber

            # Access settings for an existing project. Omit this field to keep the current
            # settings. Send changes to `external_key_id` in a separate request.
            sig do
              params(

                cyber: OpenAI::Admin::Organization::ProjectUpdateParams::AccessPrograms::Cyber::OrSymbol
              )
                .returns(T.attached_class)
            end
            def self.new(

              # Use `standard` or `daybreak_blue` to disable or enable Daybreak Blue. The API
              # rejects `daybreak_red` and changes to Cyber access on Red projects. Log into the
              # dashboard using SSO or phishing-resistant MFA to change Daybreak Red access.

              cyber: nil
            )
            end

            sig do
              override.returns(
                {cyber: OpenAI::Admin::Organization::ProjectUpdateParams::AccessPrograms::Cyber::OrSymbol}
              )
            end
            def to_hash
            end

            # Use `standard` or `daybreak_blue` to disable or enable Daybreak Blue. The API
            # rejects `daybreak_red` and changes to Cyber access on Red projects. Log into the
            # dashboard using SSO or phishing-resistant MFA to change Daybreak Red access.
            module Cyber
              extend OpenAI::Internal::Type::Enum

              TaggedSymbol = T.type_alias {
                T.all(Symbol, OpenAI::Admin::Organization::ProjectUpdateParams::AccessPrograms::Cyber)
              }
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              STANDARD = T.let(
                :standard,
                OpenAI::Admin::Organization::ProjectUpdateParams::AccessPrograms::Cyber::TaggedSymbol
              )
              DAYBREAK_BLUE = T.let(
                :daybreak_blue,
                OpenAI::Admin::Organization::ProjectUpdateParams::AccessPrograms::Cyber::TaggedSymbol
              )

              sig {
                override.returns(
                  T::Array[OpenAI::Admin::Organization::ProjectUpdateParams::AccessPrograms::Cyber::TaggedSymbol]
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
