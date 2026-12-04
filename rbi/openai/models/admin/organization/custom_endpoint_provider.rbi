# typed: strong

module OpenAI
  module Models

    module Admin

      module Organization

        class CustomEndpointProvider < OpenAI::Internal::Type::BaseModel

          OrHash = T.type_alias do
            T.any(
              OpenAI::Admin::Organization::CustomEndpointProvider,
              OpenAI::Internal::AnyHash
            )
          end

          sig { returns(String) }
          attr_accessor :endpoint_url

          sig { returns(String) }
          attr_accessor :signing_secret_hint

          sig { returns(Symbol) }
          attr_accessor :type

          # Returned only when creating a custom endpoint. Save it when you create the
          # endpoint.
          sig { returns(T.nilable(String)) }
          attr_reader :signing_secret

          sig { params(signing_secret: String).void }
          attr_writer :signing_secret

          sig do
            params(

              endpoint_url: String,

              signing_secret_hint: String,

              signing_secret: String,

              type: Symbol
            )
              .returns(T.attached_class)
          end
          def self.new(

            endpoint_url:,

            signing_secret_hint:,

            # Returned only when creating a custom endpoint. Save it when you create the
            # endpoint.
            signing_secret: nil,

            type: :custom_endpoint
          )
          end

          sig do
            override.returns(
              {endpoint_url: String, signing_secret_hint: String, type: Symbol, signing_secret: String}
            )
          end
          def to_hash
          end

        end

      end

    end

  end
end
