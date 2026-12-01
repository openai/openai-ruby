# typed: strong

module OpenAI
  module Resources

    class Admin

      class Organization

        class Health

          class AlertRules

            # Create an organization-owned health alert rule.
            sig {
              params(
                condition: T.any(
                  OpenAI::Admin::Organization::Health::AlertRuleCreateParams::Condition::ErrorRate::OrHash,
                  OpenAI::Admin::Organization::Health::AlertRuleCreateParams::Condition::PromptCacheHitRate::OrHash,
                  OpenAI::Admin::Organization::Health::AlertRuleCreateParams::Condition::RateLimitUtilization::OrHash,
                  OpenAI::Admin::Organization::Health::AlertRuleCreateParams::Condition::ServiceTierFallbackRate::OrHash
                ),
                name: String,
                enabled: T.nilable(T::Boolean),
                filters: T.nilable(OpenAI::Admin::Organization::Health::AlertRuleCreateParams::Filters::OrHash),
                notifications: T.nilable(
                  OpenAI::Admin::Organization::Health::AlertRuleCreateParams::Notifications::OrHash
                ),
                request_options: OpenAI::RequestOptions::OrHash
              )
                .returns(OpenAI::Admin::Organization::Health::HealthAlertRule)
            }
            def create(condition:, name:, enabled: nil, filters: nil, notifications: nil, request_options: {})
            end

            # Retrieve the current configuration of an organization-owned health alert rule.
            sig {
              params(alert_rule_id: String, request_options: OpenAI::RequestOptions::OrHash).returns(
                OpenAI::Admin::Organization::Health::HealthAlertRule
              )
            }
            def retrieve(alert_rule_id, request_options: {})
            end

            # Update an organization-owned health alert rule using its current version.
            # Omitted fields are preserved.
            sig {
              params(
                alert_rule_id: String,
                expected_version: Integer,
                condition: T.any(
                  OpenAI::Admin::Organization::Health::AlertRuleUpdateParams::Condition::ErrorRate::OrHash,
                  OpenAI::Admin::Organization::Health::AlertRuleUpdateParams::Condition::PromptCacheHitRate::OrHash,
                  OpenAI::Admin::Organization::Health::AlertRuleUpdateParams::Condition::RateLimitUtilization::OrHash,
                  OpenAI::Admin::Organization::Health::AlertRuleUpdateParams::Condition::ServiceTierFallbackRate::OrHash
                ),
                enabled: T::Boolean,
                filters: OpenAI::Admin::Organization::Health::AlertRuleUpdateParams::Filters::OrHash,
                name: String,
                notifications: OpenAI::Admin::Organization::Health::AlertRuleUpdateParams::Notifications::OrHash,
                request_options: OpenAI::RequestOptions::OrHash
              )
                .returns(OpenAI::Admin::Organization::Health::HealthAlertRule)
            }
            def update(
              alert_rule_id,
              expected_version:,
              # Update settings for the current condition type. To change the type, create a new
              # alert rule.
              condition: nil,
              enabled: nil,
              filters: nil,
              name: nil,
              # Partially update notification settings. Omitted channels and fields retain their
              # current values. An empty object resets both channels to disabled.
              notifications: nil,
              request_options: {}
            )
            end

            # List organization-owned health alert rules. Follow next even when a page has no
            # data.
            sig {
              params(
                enabled: T::Boolean,
                limit: Integer,
                page: String,
                type: OpenAI::Admin::Organization::Health::AlertRuleListParams::Type::OrSymbol,
                request_options: OpenAI::RequestOptions::OrHash
              )
                .returns(OpenAI::Internal::TokenPage[OpenAI::Admin::Organization::Health::HealthAlertRule])
            }
            def list(enabled: nil, limit: nil, page: nil, type: nil, request_options: {})
            end

            # Delete an organization-owned health alert rule using its current version.
            sig {
              params(alert_rule_id: String, expected_version: Integer, request_options: OpenAI::RequestOptions::OrHash)
                .returns(OpenAI::Admin::Organization::Health::DeletedHealthAlertRule)
            }
            def delete(alert_rule_id, expected_version:, request_options: {})
            end

            # @api private
            sig { params(client: OpenAI::Client).returns(T.attached_class) }
            def self.new(client:)
            end
          end

        end

      end

    end

  end
end
