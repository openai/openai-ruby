# typed: strong

module OpenAI
  module Models

    module Admin

      module Organization

        module Projects

          class APIKeyRetrieveParams < OpenAI::Internal::Type::BaseModel

            extend OpenAI::Internal::Type::RequestParameters::Converter
            include OpenAI::Internal::Type::RequestParameters

            OrHash = T.type_alias do
              T.any(
                OpenAI::Admin::Organization::Projects::APIKeyRetrieveParams,
                OpenAI::Internal::AnyHash
              )
            end

            sig { returns(String) }
            attr_accessor :project_id

            sig { returns(String) }
            attr_accessor :api_key_id

            # Allow retrieval of disabled or revoked keys with retained owner and redacted
            # metadata. Also returns active keys whose owners have lost project access; their
            # `owner_project_access` is `inactive`. Defaults to `false`, preserving existing
            # not-found responses.
            sig { returns(T.nilable(T::Boolean)) }
            attr_reader :include_disabled

            sig { params(include_disabled: T::Boolean).void }
            attr_writer :include_disabled

            sig do
              params(

                project_id: String,

                api_key_id: String,

                include_disabled: T::Boolean,

                request_options: OpenAI::RequestOptions::OrHash
              )
                .returns(T.attached_class)
            end
            def self.new(

              project_id:,

              api_key_id:,

              # Allow retrieval of disabled or revoked keys with retained owner and redacted
              # metadata. Also returns active keys whose owners have lost project access; their
              # `owner_project_access` is `inactive`. Defaults to `false`, preserving existing
              # not-found responses.
              include_disabled: nil,

              request_options: {}
            )
            end

            sig do
              override.returns(
                {
                  project_id: String,
                  api_key_id: String,
                  include_disabled: T::Boolean,
                  request_options: OpenAI::RequestOptions
                }
              )
            end
            def to_hash
            end

          end

        end

      end

    end

  end
end
