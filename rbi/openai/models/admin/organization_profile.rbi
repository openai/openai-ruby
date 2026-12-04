# typed: strong

module OpenAI
  module Models

    module Admin

      class OrganizationProfile < OpenAI::Internal::Type::BaseModel

        OrHash = T.type_alias do
          T.any(
            OpenAI::Admin::OrganizationProfile,
            OpenAI::Internal::AnyHash
          )
        end

        # The public organization ID.
        sig { returns(String) }
        attr_accessor :id

        sig { returns(Integer) }
        attr_accessor :created_at

        sig { returns(T.nilable(String)) }
        attr_accessor :description

        # The organization slug.
        sig { returns(T.nilable(String)) }
        attr_accessor :name

        sig { returns(Symbol) }
        attr_accessor :object

        sig { returns(T::Boolean) }
        attr_accessor :personal

        # The organization display name.
        sig { returns(T.nilable(String)) }
        attr_accessor :title

        sig do
          params(

            id: String,

            created_at: Integer,

            description: T.nilable(String),

            name: T.nilable(String),

            personal: T::Boolean,

            title: T.nilable(String),

            object: Symbol
          )
            .returns(T.attached_class)
        end
        def self.new(

          # The public organization ID.
          id:,

          created_at:,

          description:,

          # The organization slug.
          name:,

          personal:,

          # The organization display name.
          title:,

          object: :organization
        )
        end

        sig do
          override.returns(
            {
              id: String,
              created_at: Integer,
              description: T.nilable(String),
              name: T.nilable(String),
              object: Symbol,
              personal: T::Boolean,
              title: T.nilable(String)
            }
          )
        end
        def to_hash
        end

      end

    end

  end
end
