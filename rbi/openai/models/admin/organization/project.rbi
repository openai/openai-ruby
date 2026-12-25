# typed: strong

module OpenAI
  module Models

    module Admin

      module Organization

        class Project < OpenAI::Internal::Type::BaseModel

          OrHash = T.type_alias do
            T.any(
              OpenAI::Admin::Organization::Project,
              OpenAI::Internal::AnyHash
            )
          end

          # The identifier, which can be referenced in API endpoints
          sig { returns(String) }
          attr_accessor :id

          # The Unix timestamp (in seconds) of when the project was created.
          sig { returns(Integer) }
          attr_accessor :created_at

          # The object type, which is always `organization.project`
          sig { returns(Symbol) }
          attr_accessor :object

          # The project's saved access settings. For the default project and projects where
          # the organization manages Daybreak access, `cyber` is read-only and returns
          # `organization_managed`.
          sig { returns(T.nilable(OpenAI::Admin::Organization::Project::AccessPrograms::OrHash)) }
          attr_reader :access_programs

          sig { params(access_programs: OpenAI::Admin::Organization::Project::AccessPrograms::OrHash).void }
          attr_writer :access_programs

          # The Unix timestamp (in seconds) of when the project was archived or `null`.
          sig { returns(T.nilable(Integer)) }
          attr_accessor :archived_at

          # The external key associated with the project.
          sig { returns(T.nilable(String)) }
          attr_accessor :external_key_id

          # The name of the project. This appears in reporting.
          sig { returns(T.nilable(String)) }
          attr_accessor :name

          # The residency configuration for the project.
          sig { returns(T.nilable(OpenAI::Admin::Organization::ProjectResidency::TaggedSymbol)) }
          attr_reader :residency

          sig { params(residency: OpenAI::Admin::Organization::ProjectResidency::OrSymbol).void }
          attr_writer :residency

          # `active` or `archived`
          sig { returns(T.nilable(String)) }
          attr_accessor :status

          # Represents an individual project.
          sig do
            params(

              id: String,

              created_at: Integer,

              access_programs: OpenAI::Admin::Organization::Project::AccessPrograms::OrHash,

              archived_at: T.nilable(Integer),

              external_key_id: T.nilable(String),

              name: T.nilable(String),

              residency: OpenAI::Admin::Organization::ProjectResidency::OrSymbol,

              status: T.nilable(String),

              object: Symbol
            )
              .returns(T.attached_class)
          end
          def self.new(

            # The identifier, which can be referenced in API endpoints
            id:,

            # The Unix timestamp (in seconds) of when the project was created.
            created_at:,

            # The project's saved access settings. For the default project and projects where
            # the organization manages Daybreak access, `cyber` is read-only and returns
            # `organization_managed`.
            access_programs: nil,

            # The Unix timestamp (in seconds) of when the project was archived or `null`.
            archived_at: nil,

            # The external key associated with the project.
            external_key_id: nil,

            # The name of the project. This appears in reporting.
            name: nil,

            # The residency configuration for the project.
            residency: nil,

            # `active` or `archived`
            status: nil,

            # The object type, which is always `organization.project`

            object: :"organization.project"
          )
          end

          sig do
            override.returns(
              {
                id: String,
                created_at: Integer,
                object: Symbol,
                access_programs: OpenAI::Admin::Organization::Project::AccessPrograms::OrHash,
                archived_at: T.nilable(Integer),
                external_key_id: T.nilable(String),
                name: T.nilable(String),
                residency: OpenAI::Admin::Organization::ProjectResidency::TaggedSymbol,
                status: T.nilable(String)
              }
            )
          end
          def to_hash
          end

          class AccessPrograms < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Admin::Organization::Project::AccessPrograms,
                OpenAI::Internal::AnyHash
              )
            end

            # Saved project Cyber access, or organization_managed when the organization
            # manages access.
            sig { returns(OpenAI::Admin::Organization::Project::AccessPrograms::Cyber::TaggedSymbol) }
            attr_accessor :cyber

            # The project's saved access settings. For the default project and projects where
            # the organization manages Daybreak access, `cyber` is read-only and returns
            # `organization_managed`.
            sig do
              params(

                cyber: OpenAI::Admin::Organization::Project::AccessPrograms::Cyber::OrSymbol
              )
                .returns(T.attached_class)
            end
            def self.new(

              # Saved project Cyber access, or organization_managed when the organization
              # manages access.

              cyber:
            )
            end

            sig do
              override.returns(
                {cyber: OpenAI::Admin::Organization::Project::AccessPrograms::Cyber::TaggedSymbol}
              )
            end
            def to_hash
            end

            # Saved project Cyber access, or organization_managed when the organization
            # manages access.
            module Cyber
              extend OpenAI::Internal::Type::Enum

              TaggedSymbol = T.type_alias {
                T.all(Symbol, OpenAI::Admin::Organization::Project::AccessPrograms::Cyber)
              }
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              STANDARD = T.let(:standard, OpenAI::Admin::Organization::Project::AccessPrograms::Cyber::TaggedSymbol)
              DAYBREAK_BLUE = T.let(
                :daybreak_blue,
                OpenAI::Admin::Organization::Project::AccessPrograms::Cyber::TaggedSymbol
              )
              DAYBREAK_RED = T.let(
                :daybreak_red,
                OpenAI::Admin::Organization::Project::AccessPrograms::Cyber::TaggedSymbol
              )
              ORGANIZATION_MANAGED = T.let(
                :organization_managed,
                OpenAI::Admin::Organization::Project::AccessPrograms::Cyber::TaggedSymbol
              )

              sig {
                override.returns(T::Array[OpenAI::Admin::Organization::Project::AccessPrograms::Cyber::TaggedSymbol])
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
