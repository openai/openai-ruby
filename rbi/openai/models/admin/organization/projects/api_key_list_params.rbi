# typed: strong

module OpenAI
  module Models

    module Admin

      module Organization

        module Projects

          class APIKeyListParams < OpenAI::Internal::Type::BaseModel

            extend OpenAI::Internal::Type::RequestParameters::Converter
            include OpenAI::Internal::Type::RequestParameters

            OrHash = T.type_alias do
              T.any(
                OpenAI::Admin::Organization::Projects::APIKeyListParams,
                OpenAI::Internal::AnyHash
              )
            end

            sig { returns(String) }
            attr_accessor :project_id

            # A cursor for use in pagination. `after` is an object ID that defines your place
            # in the list. For instance, if you make a list request and receive 100 objects,
            # ending with obj_foo, your subsequent call can include after=obj_foo in order to
            # fetch the next page of the list.
            sig { returns(T.nilable(String)) }
            attr_reader :after

            sig { params(after: String).void }
            attr_writer :after

            # A limit on the number of objects to be returned. Limit can range between 1 and
            # 100, and the default is 20.
            sig { returns(T.nilable(Integer)) }
            attr_reader :limit

            sig { params(limit: Integer).void }
            attr_writer :limit

            # Filter API keys by whether the owner currently has effective access to the
            # project. Use `active` for owners with access, `inactive` for owners without
            # access, or `any` to include retained keys whose owners have lost access. This
            # filter is independent of the key's `status`. If omitted, the endpoint applies
            # its existing membership-based visibility rules.
            sig {
              returns(T.nilable(OpenAI::Admin::Organization::Projects::APIKeyListParams::OwnerProjectAccess::OrSymbol))
            }
            attr_reader :owner_project_access

            sig {
              params(
                owner_project_access: OpenAI::Admin::Organization::Projects::APIKeyListParams::OwnerProjectAccess::OrSymbol
              )
                .void
            }
            attr_writer :owner_project_access

            # Filter by the credential's status, independently of its owner's project access.
            # Use `active` for enabled, unexpired keys, `inactive` for expired, disabled, or
            # revoked keys, or `all` for both. If omitted, existing results and ordering are
            # preserved, which can include expired keys.
            sig { returns(T.nilable(OpenAI::Admin::Organization::Projects::APIKeyListParams::Status::OrSymbol)) }
            attr_reader :status

            sig { params(status: OpenAI::Admin::Organization::Projects::APIKeyListParams::Status::OrSymbol).void }
            attr_writer :status

            sig do
              params(

                project_id: String,

                after: String,

                limit: Integer,

                owner_project_access: OpenAI::Admin::Organization::Projects::APIKeyListParams::OwnerProjectAccess::OrSymbol,

                status: OpenAI::Admin::Organization::Projects::APIKeyListParams::Status::OrSymbol,

                request_options: OpenAI::RequestOptions::OrHash
              )
                .returns(T.attached_class)
            end
            def self.new(

              project_id:,

              # A cursor for use in pagination. `after` is an object ID that defines your place
              # in the list. For instance, if you make a list request and receive 100 objects,
              # ending with obj_foo, your subsequent call can include after=obj_foo in order to
              # fetch the next page of the list.
              after: nil,

              # A limit on the number of objects to be returned. Limit can range between 1 and
              # 100, and the default is 20.
              limit: nil,

              # Filter API keys by whether the owner currently has effective access to the
              # project. Use `active` for owners with access, `inactive` for owners without
              # access, or `any` to include retained keys whose owners have lost access. This
              # filter is independent of the key's `status`. If omitted, the endpoint applies
              # its existing membership-based visibility rules.
              owner_project_access: nil,

              # Filter by the credential's status, independently of its owner's project access.
              # Use `active` for enabled, unexpired keys, `inactive` for expired, disabled, or
              # revoked keys, or `all` for both. If omitted, existing results and ordering are
              # preserved, which can include expired keys.
              status: nil,

              request_options: {}
            )
            end

            sig do
              override.returns(
                {
                  project_id: String,
                  after: String,
                  limit: Integer,
                  owner_project_access: OpenAI::Admin::Organization::Projects::APIKeyListParams::OwnerProjectAccess::OrSymbol,
                  status: OpenAI::Admin::Organization::Projects::APIKeyListParams::Status::OrSymbol,
                  request_options: OpenAI::RequestOptions
                }
              )
            end
            def to_hash
            end

            # Filter API keys by whether the owner currently has effective access to the
            # project. Use `active` for owners with access, `inactive` for owners without
            # access, or `any` to include retained keys whose owners have lost access. This
            # filter is independent of the key's `status`. If omitted, the endpoint applies
            # its existing membership-based visibility rules.
            module OwnerProjectAccess
              extend OpenAI::Internal::Type::Enum

              TaggedSymbol = T.type_alias {
                T.all(Symbol, OpenAI::Admin::Organization::Projects::APIKeyListParams::OwnerProjectAccess)
              }
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              ACTIVE = T.let(
                :active,
                OpenAI::Admin::Organization::Projects::APIKeyListParams::OwnerProjectAccess::TaggedSymbol
              )
              INACTIVE = T.let(
                :inactive,
                OpenAI::Admin::Organization::Projects::APIKeyListParams::OwnerProjectAccess::TaggedSymbol
              )
              ANY = T.let(
                :any,
                OpenAI::Admin::Organization::Projects::APIKeyListParams::OwnerProjectAccess::TaggedSymbol
              )

              sig {
                override.returns(
                  T::Array[OpenAI::Admin::Organization::Projects::APIKeyListParams::OwnerProjectAccess::TaggedSymbol]
                )
              }
              def self.values
              end
            end

            # Filter by the credential's status, independently of its owner's project access.
            # Use `active` for enabled, unexpired keys, `inactive` for expired, disabled, or
            # revoked keys, or `all` for both. If omitted, existing results and ordering are
            # preserved, which can include expired keys.
            module Status
              extend OpenAI::Internal::Type::Enum

              TaggedSymbol = T.type_alias {
                T.all(Symbol, OpenAI::Admin::Organization::Projects::APIKeyListParams::Status)
              }
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              ACTIVE = T.let(:active, OpenAI::Admin::Organization::Projects::APIKeyListParams::Status::TaggedSymbol)
              INACTIVE = T.let(:inactive, OpenAI::Admin::Organization::Projects::APIKeyListParams::Status::TaggedSymbol)
              ALL = T.let(:all, OpenAI::Admin::Organization::Projects::APIKeyListParams::Status::TaggedSymbol)

              sig {
                override.returns(
                  T::Array[OpenAI::Admin::Organization::Projects::APIKeyListParams::Status::TaggedSymbol]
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
