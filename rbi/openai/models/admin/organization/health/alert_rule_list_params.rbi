# typed: strong

module OpenAI
  module Models

    module Admin

      module Organization

        module Health

          class AlertRuleListParams < OpenAI::Internal::Type::BaseModel

            extend OpenAI::Internal::Type::RequestParameters::Converter
            include OpenAI::Internal::Type::RequestParameters

            OrHash = T.type_alias do
              T.any(
                OpenAI::Admin::Organization::Health::AlertRuleListParams,
                OpenAI::Internal::AnyHash
              )
            end

            sig { returns(T.nilable(T::Boolean)) }
            attr_reader :enabled

            sig { params(enabled: T::Boolean).void }
            attr_writer :enabled

            sig { returns(T.nilable(Integer)) }
            attr_reader :limit

            sig { params(limit: Integer).void }
            attr_writer :limit

            sig { returns(T.nilable(String)) }
            attr_reader :page

            sig { params(page: String).void }
            attr_writer :page

            sig { returns(T.nilable(OpenAI::Admin::Organization::Health::AlertRuleListParams::Type::OrSymbol)) }
            attr_reader :type

            sig { params(type: OpenAI::Admin::Organization::Health::AlertRuleListParams::Type::OrSymbol).void }
            attr_writer :type

            sig do
              params(

                enabled: T::Boolean,

                limit: Integer,

                page: String,

                type: OpenAI::Admin::Organization::Health::AlertRuleListParams::Type::OrSymbol,

                request_options: OpenAI::RequestOptions::OrHash
              )
                .returns(T.attached_class)
            end
            def self.new(

              enabled: nil,

              limit: nil,

              page: nil,

              type: nil,

              request_options: {}
            )
            end

            sig do
              override.returns(
                {
                  enabled: T::Boolean,
                  limit: Integer,
                  page: String,
                  type: OpenAI::Admin::Organization::Health::AlertRuleListParams::Type::OrSymbol,
                  request_options: OpenAI::RequestOptions
                }
              )
            end
            def to_hash
            end

            module Type
              extend OpenAI::Internal::Type::Enum

              TaggedSymbol = T.type_alias {
                T.all(Symbol, OpenAI::Admin::Organization::Health::AlertRuleListParams::Type)
              }
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              ERROR_RATE = T.let(
                :error_rate,
                OpenAI::Admin::Organization::Health::AlertRuleListParams::Type::TaggedSymbol
              )
              PROMPT_CACHE_HIT_RATE = T.let(
                :prompt_cache_hit_rate,
                OpenAI::Admin::Organization::Health::AlertRuleListParams::Type::TaggedSymbol
              )
              RATE_LIMIT_UTILIZATION = T.let(
                :rate_limit_utilization,
                OpenAI::Admin::Organization::Health::AlertRuleListParams::Type::TaggedSymbol
              )
              SERVICE_TIER_FALLBACK_RATE = T.let(
                :service_tier_fallback_rate,
                OpenAI::Admin::Organization::Health::AlertRuleListParams::Type::TaggedSymbol
              )

              sig {
                override.returns(T::Array[OpenAI::Admin::Organization::Health::AlertRuleListParams::Type::TaggedSymbol])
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
