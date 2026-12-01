# frozen_string_literal: true

module OpenAI
  module Resources
    class Admin
      class Organization
        class Projects
          class Health
            class AlertRules
              # Create a project-owned health alert rule. Project filters are bound to the URL
              # project.
              #
              # @overload create(project_id, condition:, name:, enabled: nil, filters: nil, notifications: nil, request_options: {})
              #
              # @param project_id [String]
              # @param condition [OpenAI::Models::Admin::Organization::Projects::Health::AlertRuleCreateParams::Condition::ErrorRate, OpenAI::Models::Admin::Organization::Projects::Health::AlertRuleCreateParams::Condition::PromptCacheHitRate, OpenAI::Models::Admin::Organization::Projects::Health::AlertRuleCreateParams::Condition::RateLimitUtilization, OpenAI::Models::Admin::Organization::Projects::Health::AlertRuleCreateParams::Condition::ServiceTierFallbackRate]
              # @param name [String]
              # @param enabled [Boolean, nil]
              # @param filters [OpenAI::Models::Admin::Organization::Projects::Health::AlertRuleCreateParams::Filters, nil]
              # @param notifications [OpenAI::Models::Admin::Organization::Projects::Health::AlertRuleCreateParams::Notifications, nil]
              # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
              #
              # @return [OpenAI::Models::Admin::Organization::Health::HealthAlertRule]
              #
              # @see OpenAI::Models::Admin::Organization::Projects::Health::AlertRuleCreateParams
              def create(project_id, params)
                parsed, options = OpenAI::Admin::Organization::Projects::Health::AlertRuleCreateParams.dump_request(
                  params
                )
                @client.request(
                  method: :post,
                  path: ["organization/projects/%1$s/health/alert_rules", project_id],
                  body: parsed,
                  model: OpenAI::Admin::Organization::Health::HealthAlertRule,
                  security: {admin_api_key_auth: true},
                  options: options
                )
              end

              # Retrieve the current configuration of a health alert rule owned by this project.
              #
              # @overload retrieve(alert_rule_id, project_id:, request_options: {})
              #
              # @param alert_rule_id [String]
              # @param project_id [String]
              # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
              #
              # @return [OpenAI::Models::Admin::Organization::Health::HealthAlertRule]
              #
              # @see OpenAI::Models::Admin::Organization::Projects::Health::AlertRuleRetrieveParams
              def retrieve(alert_rule_id, params)
                parsed, options = OpenAI::Admin::Organization::Projects::Health::AlertRuleRetrieveParams.dump_request(
                  params
                )
                project_id = parsed.delete(:project_id) do
                  raise ArgumentError.new("missing required path argument #{_1}")
                end

                @client.request(
                  method: :get,
                  path: ["organization/projects/%1$s/health/alert_rules/%2$s", project_id, alert_rule_id],
                  model: OpenAI::Admin::Organization::Health::HealthAlertRule,
                  security: {admin_api_key_auth: true},
                  options: options
                )
              end

              # Update a project-owned health alert rule using its current version. Omitted
              # fields are preserved.
              #
              # @overload update(alert_rule_id, project_id:, expected_version:, condition: nil, enabled: nil, filters: nil, name: nil, notifications: nil, request_options: {})
              #
              # @param alert_rule_id [String]
              #   Path param
              #
              # @param project_id [String]
              #   Path param
              #
              # @param expected_version [Integer]
              #   Body param
              #
              # @param condition [OpenAI::Models::Admin::Organization::Projects::Health::AlertRuleUpdateParams::Condition::ErrorRate, OpenAI::Models::Admin::Organization::Projects::Health::AlertRuleUpdateParams::Condition::PromptCacheHitRate, OpenAI::Models::Admin::Organization::Projects::Health::AlertRuleUpdateParams::Condition::RateLimitUtilization, OpenAI::Models::Admin::Organization::Projects::Health::AlertRuleUpdateParams::Condition::ServiceTierFallbackRate]
              #   Body param: Update settings for the current condition type. To change the type,
              #   create a new alert rule.
              #
              # @param enabled [Boolean]
              #   Body param
              #
              # @param filters [OpenAI::Models::Admin::Organization::Projects::Health::AlertRuleUpdateParams::Filters]
              #   Body param
              #
              # @param name [String]
              #   Body param
              #
              # @param notifications [OpenAI::Models::Admin::Organization::Projects::Health::AlertRuleUpdateParams::Notifications]
              #   Body param: Partially update notification settings. Omitted channels and fields
              #   retain their current values. An empty object resets both channels to disabled.
              #
              # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
              #
              # @return [OpenAI::Models::Admin::Organization::Health::HealthAlertRule]
              #
              # @see OpenAI::Models::Admin::Organization::Projects::Health::AlertRuleUpdateParams
              def update(alert_rule_id, params)
                parsed, options = OpenAI::Admin::Organization::Projects::Health::AlertRuleUpdateParams.dump_request(
                  params
                )
                project_id = parsed.delete(:project_id) do
                  raise ArgumentError.new("missing required path argument #{_1}")
                end

                @client.request(
                  method: :post,
                  path: ["organization/projects/%1$s/health/alert_rules/%2$s", project_id, alert_rule_id],
                  body: parsed,
                  model: OpenAI::Admin::Organization::Health::HealthAlertRule,
                  security: {admin_api_key_auth: true},
                  options: options
                )
              end

              # List health alert rules owned by this project. Follow next even when a page has
              # no data.
              #
              # @overload list(project_id, enabled: nil, limit: nil, page: nil, type: nil, request_options: {})
              #
              # @param project_id [String]
              # @param enabled [Boolean]
              # @param limit [Integer]
              # @param page [String]
              # @param type [Symbol, OpenAI::Models::Admin::Organization::Projects::Health::AlertRuleListParams::Type]
              # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
              #
              # @return [OpenAI::Internal::TokenPage<OpenAI::Models::Admin::Organization::Health::HealthAlertRule>]
              #
              # @see OpenAI::Models::Admin::Organization::Projects::Health::AlertRuleListParams
              def list(project_id, params = {})
                parsed, options = OpenAI::Admin::Organization::Projects::Health::AlertRuleListParams.dump_request(
                  params
                )
                query = OpenAI::Internal::Util.encode_query_params(parsed)
                @client.request(
                  method: :get,
                  path: ["organization/projects/%1$s/health/alert_rules", project_id],
                  query: query,
                  page: OpenAI::Internal::TokenPage,
                  model: OpenAI::Admin::Organization::Health::HealthAlertRule,
                  security: {admin_api_key_auth: true},
                  options: options
                )
              end

              # Delete a project-owned health alert rule using its current version.
              #
              # @overload delete(alert_rule_id, project_id:, expected_version:, request_options: {})
              #
              # @param alert_rule_id [String]
              #   Path param
              #
              # @param project_id [String]
              #   Path param
              #
              # @param expected_version [Integer]
              #   Query param
              #
              # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
              #
              # @return [OpenAI::Models::Admin::Organization::Health::DeletedHealthAlertRule]
              #
              # @see OpenAI::Models::Admin::Organization::Projects::Health::AlertRuleDeleteParams
              def delete(alert_rule_id, params)
                parsed, options = OpenAI::Admin::Organization::Projects::Health::AlertRuleDeleteParams.dump_request(
                  params
                )
                project_id = parsed.delete(:project_id) do
                  raise ArgumentError.new("missing required path argument #{_1}")
                end

                query = OpenAI::Internal::Util.encode_query_params(parsed)
                @client.request(
                  method: :delete,
                  path: ["organization/projects/%1$s/health/alert_rules/%2$s", project_id, alert_rule_id],
                  query: query,
                  model: OpenAI::Admin::Organization::Health::DeletedHealthAlertRule,
                  security: {admin_api_key_auth: true},
                  options: options
                )
              end

              # @api private
              #
              # @param client [OpenAI::Client]
              def initialize(client:)
                @client = client
              end
            end
          end
        end
      end
    end
  end
end
