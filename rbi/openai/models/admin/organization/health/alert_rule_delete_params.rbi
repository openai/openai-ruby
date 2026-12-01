# typed: strong

module OpenAI
  module Models

    module Admin

      module Organization

        module Health

          class AlertRuleDeleteParams < OpenAI::Internal::Type::BaseModel

            extend OpenAI::Internal::Type::RequestParameters::Converter
            include OpenAI::Internal::Type::RequestParameters

            OrHash = T.type_alias do
              T.any(
                OpenAI::Admin::Organization::Health::AlertRuleDeleteParams,
                OpenAI::Internal::AnyHash
              )
            end

            sig { returns(String) }
            attr_accessor :alert_rule_id

            sig { returns(Integer) }
            attr_accessor :expected_version

            sig do
              params(

                alert_rule_id: String,

                expected_version: Integer,

                request_options: OpenAI::RequestOptions::OrHash
              )
                .returns(T.attached_class)
            end
            def self.new(

              alert_rule_id:,

              expected_version:,

              request_options: {}
            )
            end

            sig do
              override.returns(
                {alert_rule_id: String, expected_version: Integer, request_options: OpenAI::RequestOptions}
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
