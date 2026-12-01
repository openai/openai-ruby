# typed: strong

module OpenAI
  module Resources

    class Admin

      class Organization

        class Projects

          class Health

            class AlertRules

              # Create a project-owned health alert rule. Project filters are bound to the URL
              # project.
              sig {
                params(
                  project_id: String,
                  condition: T.any(
                    OpenAI::Admin::Organization::Projects::Health::AlertRuleCreateParams::Condition::ErrorRate::OrHash,
                    OpenAI::Admin::Organization::Projects::Health::AlertRuleCreateParams::Condition::PromptCacheHitRate::OrHash,
                    OpenAI::Admin::Organization::Projects::Health::AlertRuleCreateParams::Condition::RateLimitUtilization::OrHash,
                    OpenAI::Admin::Organization::Projects::Health::AlertRuleCreateParams::Condition::ServiceTierFallbackRate::OrHash
                  ),
                  name: String,
                  enabled: T.nilable(T::Boolean),
                  filters: T.nilable(
                    OpenAI::Admin::Organization::Projects::Health::AlertRuleCreateParams::Filters::OrHash
                  ),
                  notifications: T.nilable(
                    OpenAI::Admin::Organization::Projects::Health::AlertRuleCreateParams::Notifications::OrHash
                  ),
                  request_options: OpenAI::RequestOptions::OrHash
                )
                  .returns(OpenAI::Admin::Organization::Health::HealthAlertRule)
              }
              def create(
                project_id,
                condition:,
                name:,
                enabled: nil,
                filters: nil,
                notifications: nil,
                request_options: {}
              )
              end

              # Retrieve the current configuration of a health alert rule owned by this project.
              sig {
                params(alert_rule_id: String, project_id: String, request_options: OpenAI::RequestOptions::OrHash)
                  .returns(OpenAI::Admin::Organization::Health::HealthAlertRule)
              }
              def retrieve(alert_rule_id, project_id:, request_options: {})
              end

              # Update a project-owned health alert rule using its current version. Omitted
              # fields are preserved.
              sig {
                params(
                  alert_rule_id: String,
                  project_id: String,
                  expected_version: Integer,
                  condition: T.any(
                    OpenAI::Admin::Organization::Projects::Health::AlertRuleUpdateParams::Condition::ErrorRate::OrHash,
                    OpenAI::Admin::Organization::Projects::Health::AlertRuleUpdateParams::Condition::PromptCacheHitRate::OrHash,
                    OpenAI::Admin::Organization::Projects::Health::AlertRuleUpdateParams::Condition::RateLimitUtilization::OrHash,
                    OpenAI::Admin::Organization::Projects::Health::AlertRuleUpdateParams::Condition::ServiceTierFallbackRate::OrHash
                  ),
                  enabled: T::Boolean,
                  filters: OpenAI::Admin::Organization::Projects::Health::AlertRuleUpdateParams::Filters::OrHash,
                  name: String,
                  notifications: OpenAI::Admin::Organization::Projects::Health::AlertRuleUpdateParams::Notifications::OrHash,
                  request_options: OpenAI::RequestOptions::OrHash
                )
                  .returns(OpenAI::Admin::Organization::Health::HealthAlertRule)
              }
              def update(
                # Path param
                alert_rule_id,
                # Path param
                project_id:,
                # Body param
                expected_version:,
                # Body param: Update settings for the current condition type. To change the type,
                # create a new alert rule.
                condition: nil,
                # Body param
                enabled: nil,
                # Body param
                filters: nil,
                # Body param
                name: nil,
                # Body param: Partially update notification settings. Omitted channels and fields
                # retain their current values. An empty object resets both channels to disabled.
                notifications: nil,
                request_options: {}
              )
              end

              # List health alert rules owned by this project. Follow next even when a page has
              # no data.
              sig {
                params(
                  project_id: String,
                  enabled: T::Boolean,
                  limit: Integer,
                  page: String,
                  type: OpenAI::Admin::Organization::Projects::Health::AlertRuleListParams::Type::OrSymbol,
                  request_options: OpenAI::RequestOptions::OrHash
                )
                  .returns(OpenAI::Internal::TokenPage[OpenAI::Admin::Organization::Health::HealthAlertRule])
              }
              def list(project_id, enabled: nil, limit: nil, page: nil, type: nil, request_options: {})
              end

              # Delete a project-owned health alert rule using its current version.
              sig {
                params(
                  alert_rule_id: String,
                  project_id: String,
                  expected_version: Integer,
                  request_options: OpenAI::RequestOptions::OrHash
                )
                  .returns(OpenAI::Admin::Organization::Health::DeletedHealthAlertRule)
              }
              def delete(
                # Path param
                alert_rule_id,
                # Path param
                project_id:,
                # Query param
                expected_version:,
                request_options: {}
              )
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
end
