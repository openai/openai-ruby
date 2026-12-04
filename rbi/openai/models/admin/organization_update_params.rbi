# typed: strong

module OpenAI
  module Models

    module Admin

      class OrganizationUpdateParams < OpenAI::Internal::Type::BaseModel

        extend OpenAI::Internal::Type::RequestParameters::Converter
        include OpenAI::Internal::Type::RequestParameters

        OrHash = T.type_alias do
          T.any(
            OpenAI::Admin::OrganizationUpdateParams,
            OpenAI::Internal::AnyHash
          )
        end

        # Organization description. Send an empty string to clear it.
        sig { returns(T.nilable(String)) }
        attr_reader :description

        sig { params(description: String).void }
        attr_writer :description

        # Organization display name, with at least one non-whitespace character.
        sig { returns(T.nilable(String)) }
        attr_reader :title

        sig { params(title: String).void }
        attr_writer :title

        sig do
          params(

            description: String,

            title: String,

            request_options: OpenAI::RequestOptions::OrHash
          )
            .returns(T.attached_class)
        end
        def self.new(

          # Organization description. Send an empty string to clear it.
          description: nil,

          # Organization display name, with at least one non-whitespace character.
          title: nil,

          request_options: {}
        )
        end

        sig do
          override.returns(
            {description: String, title: String, request_options: OpenAI::RequestOptions}
          )
        end
        def to_hash
        end

      end

    end

  end
end
