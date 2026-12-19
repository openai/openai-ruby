# typed: strong

module OpenAI
  module Models

    module Admin

      module Organization

        ProjectAPIKeyExpiryPolicy = Projects::ProjectAPIKeyExpiryPolicy

        module Projects

          class ProjectAPIKeyExpiryPolicy < OpenAI::Internal::Type::BaseModel

            OrHash = T.type_alias do
              T.any(
                OpenAI::Admin::Organization::Projects::ProjectAPIKeyExpiryPolicy,
                OpenAI::Internal::AnyHash
              )
            end

            # The shortest configured limit and its source. Null when expiration is optional.
            sig {
              returns(
                T.nilable(OpenAI::Admin::Organization::Projects::ProjectAPIKeyExpiryPolicy::EffectiveMaxExpirySeconds)
              )
            }
            attr_reader :effective_max_expiry_seconds

            sig {
              params(
                effective_max_expiry_seconds: T.nilable(
                  OpenAI::Admin::Organization::Projects::ProjectAPIKeyExpiryPolicy::EffectiveMaxExpirySeconds::OrHash
                )
              )
                .void
            }
            attr_writer :effective_max_expiry_seconds

            # The project's saved limit in seconds, even if the organization sets a shorter
            # limit. This value is null if the project has no limit or expiry policies are
            # disabled.
            sig { returns(T.nilable(Integer)) }
            attr_accessor :max_expiry_seconds

            sig { returns(Symbol) }
            attr_accessor :object

            sig do
              params(

                effective_max_expiry_seconds: T.nilable(
                  OpenAI::Admin::Organization::Projects::ProjectAPIKeyExpiryPolicy::EffectiveMaxExpirySeconds::OrHash
                ),

                max_expiry_seconds: T.nilable(Integer),

                object: Symbol
              )
                .returns(T.attached_class)
            end
            def self.new(

              # The shortest configured limit and its source. Null when expiration is optional.
              effective_max_expiry_seconds:,

              # The project's saved limit in seconds, even if the organization sets a shorter
              # limit. This value is null if the project has no limit or expiry policies are
              # disabled.
              max_expiry_seconds:,

              object: :"project.api_key_expiry_policy"
            )
            end

            sig do
              override.returns(
                {
                  effective_max_expiry_seconds: T.nilable(
                    OpenAI::Admin::Organization::Projects::ProjectAPIKeyExpiryPolicy::EffectiveMaxExpirySeconds
                  ),
                  max_expiry_seconds: T.nilable(Integer),
                  object: Symbol
                }
              )
            end
            def to_hash
            end

            class EffectiveMaxExpirySeconds < OpenAI::Internal::Type::BaseModel
              OrHash = T.type_alias do
                T.any(
                  OpenAI::Admin::Organization::Projects::ProjectAPIKeyExpiryPolicy::EffectiveMaxExpirySeconds,
                  OpenAI::Internal::AnyHash
                )
              end

              # The scope that sets the effective limit. If the limits are equal, the source is
              # `project`.
              sig {
                returns(
                  OpenAI::Admin::Organization::Projects::ProjectAPIKeyExpiryPolicy::EffectiveMaxExpirySeconds::Source::TaggedSymbol
                )
              }
              attr_accessor :source

              # A key must expire within this many seconds of creation or its latest expiration
              # update. Changing the limit leaves existing expiration dates unchanged.
              sig { returns(Integer) }
              attr_accessor :value

              # The shortest configured limit and its source. Null when expiration is optional.
              sig do
                params(

                  source: OpenAI::Admin::Organization::Projects::ProjectAPIKeyExpiryPolicy::EffectiveMaxExpirySeconds::Source::OrSymbol,

                  value: Integer
                )
                  .returns(T.attached_class)
              end
              def self.new(

                # The scope that sets the effective limit. If the limits are equal, the source is
                # `project`.
                source:,

                # A key must expire within this many seconds of creation or its latest expiration
                # update. Changing the limit leaves existing expiration dates unchanged.

                value:
              )
              end

              sig do
                override.returns(
                  {
                    source: OpenAI::Admin::Organization::Projects::ProjectAPIKeyExpiryPolicy::EffectiveMaxExpirySeconds::Source::TaggedSymbol,
                    value: Integer
                  }
                )
              end
              def to_hash
              end

              # The scope that sets the effective limit. If the limits are equal, the source is
              # `project`.
              module Source
                extend OpenAI::Internal::Type::Enum

                TaggedSymbol = T.type_alias {
                  T.all(
                    Symbol,
                    OpenAI::Admin::Organization::Projects::ProjectAPIKeyExpiryPolicy::EffectiveMaxExpirySeconds::Source
                  )
                }
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                ORGANIZATION = T.let(
                  :organization,
                  OpenAI::Admin::Organization::Projects::ProjectAPIKeyExpiryPolicy::EffectiveMaxExpirySeconds::Source::TaggedSymbol
                )
                PROJECT = T.let(
                  :project,
                  OpenAI::Admin::Organization::Projects::ProjectAPIKeyExpiryPolicy::EffectiveMaxExpirySeconds::Source::TaggedSymbol
                )

                sig {
                  override.returns(
                    T::Array[
                      OpenAI::Admin::Organization::Projects::ProjectAPIKeyExpiryPolicy::EffectiveMaxExpirySeconds::Source::TaggedSymbol
                    ]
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
end
