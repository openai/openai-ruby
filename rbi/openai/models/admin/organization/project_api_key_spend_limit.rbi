# typed: strong

module OpenAI
  module Models

    module Admin

      module Organization

        class ProjectAPIKeySpendLimit < OpenAI::Internal::Type::BaseModel

          OrHash = T.type_alias do
            T.any(
              OpenAI::Admin::Organization::ProjectAPIKeySpendLimit,
              OpenAI::Internal::AnyHash
            )
          end

          # The currency for the threshold amount. Currently, only `USD` is supported.
          sig { returns(Symbol) }
          attr_accessor :currency

          # The current enforcement state of the hard spend limit.
          sig { returns(OpenAI::Admin::Organization::ProjectAPIKeySpendLimit::Enforcement) }
          attr_reader :enforcement

          sig { params(enforcement: OpenAI::Admin::Organization::ProjectAPIKeySpendLimit::Enforcement::OrHash).void }
          attr_writer :enforcement

          # The time interval for evaluating spend against the threshold. Currently, only
          # `month` is supported.
          sig { returns(Symbol) }
          attr_accessor :interval

          # The monthly hard spend limit amount, in USD cents.
          sig { returns(Integer) }
          attr_accessor :threshold_amount

          # Represents a hard spend limit configured for a project API key.
          sig do
            params(

              enforcement: OpenAI::Admin::Organization::ProjectAPIKeySpendLimit::Enforcement::OrHash,

              threshold_amount: Integer,

              currency: Symbol,

              interval: Symbol
            )
              .returns(T.attached_class)
          end
          def self.new(

            # The current enforcement state of the hard spend limit.
            enforcement:,

            # The monthly hard spend limit amount, in USD cents.
            threshold_amount:,

            # The currency for the threshold amount. Currently, only `USD` is supported.
            currency: :USD,

            # The time interval for evaluating spend against the threshold. Currently, only
            # `month` is supported.

            interval: :month
          )
          end

          sig do
            override.returns(
              {
                currency: Symbol,
                enforcement: OpenAI::Admin::Organization::ProjectAPIKeySpendLimit::Enforcement,
                interval: Symbol,
                threshold_amount: Integer
              }
            )
          end
          def to_hash
          end

          class Enforcement < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Admin::Organization::ProjectAPIKeySpendLimit::Enforcement,
                OpenAI::Internal::AnyHash
              )
            end

            # The status is `enforcing` while the spend limit is blocking requests made with
            # this API key, and `inactive` otherwise.
            sig { returns(OpenAI::Admin::Organization::ProjectAPIKeySpendLimit::Enforcement::Status::TaggedSymbol) }
            attr_accessor :status

            # The current enforcement state of the hard spend limit.
            sig do
              params(

                status: OpenAI::Admin::Organization::ProjectAPIKeySpendLimit::Enforcement::Status::OrSymbol
              )
                .returns(T.attached_class)
            end
            def self.new(

              # The status is `enforcing` while the spend limit is blocking requests made with
              # this API key, and `inactive` otherwise.

              status:
            )
            end

            sig do
              override.returns(
                {status: OpenAI::Admin::Organization::ProjectAPIKeySpendLimit::Enforcement::Status::TaggedSymbol}
              )
            end
            def to_hash
            end

            # The status is `enforcing` while the spend limit is blocking requests made with
            # this API key, and `inactive` otherwise.
            module Status
              extend OpenAI::Internal::Type::Enum

              TaggedSymbol = T.type_alias {
                T.all(Symbol, OpenAI::Admin::Organization::ProjectAPIKeySpendLimit::Enforcement::Status)
              }
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              INACTIVE = T.let(
                :inactive,
                OpenAI::Admin::Organization::ProjectAPIKeySpendLimit::Enforcement::Status::TaggedSymbol
              )
              ENFORCING = T.let(
                :enforcing,
                OpenAI::Admin::Organization::ProjectAPIKeySpendLimit::Enforcement::Status::TaggedSymbol
              )

              sig {
                override.returns(
                  T::Array[OpenAI::Admin::Organization::ProjectAPIKeySpendLimit::Enforcement::Status::TaggedSymbol]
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
