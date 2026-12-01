# frozen_string_literal: true

module OpenAI
  module Resources
    class Admin
      class Organization
        class Health
          class AlertRules
            # Create an organization-owned health alert rule.
            #
            # @overload create(condition:, name:, enabled: nil, filters: nil, notifications: nil, request_options: {})
            #
            # @param condition [OpenAI::Models::Admin::Organization::Health::AlertRuleCreateParams::Condition::ErrorRate, OpenAI::Models::Admin::Organization::Health::AlertRuleCreateParams::Condition::PromptCacheHitRate, OpenAI::Models::Admin::Organization::Health::AlertRuleCreateParams::Condition::RateLimitUtilization, OpenAI::Models::Admin::Organization::Health::AlertRuleCreateParams::Condition::ServiceTierFallbackRate]
            # @param name [String]
            # @param enabled [Boolean, nil]
            # @param filters [OpenAI::Models::Admin::Organization::Health::AlertRuleCreateParams::Filters, nil]
            # @param notifications [OpenAI::Models::Admin::Organization::Health::AlertRuleCreateParams::Notifications, nil]
            # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
            #
            # @return [OpenAI::Models::Admin::Organization::Health::HealthAlertRule]
            #
            # @see OpenAI::Models::Admin::Organization::Health::AlertRuleCreateParams
            def create(params)
              parsed, options = OpenAI::Admin::Organization::Health::AlertRuleCreateParams.dump_request(params)
              @client.request(
                method: :post,
                path: "organization/health/alert_rules",
                body: parsed,
                model: OpenAI::Admin::Organization::Health::HealthAlertRule,
                security: {admin_api_key_auth: true},
                options: options
              )
            end

            # Retrieve the current configuration of an organization-owned health alert rule.
            #
            # @overload retrieve(alert_rule_id, request_options: {})
            #
            # @param alert_rule_id [String]
            # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
            #
            # @return [OpenAI::Models::Admin::Organization::Health::HealthAlertRule]
            #
            # @see OpenAI::Models::Admin::Organization::Health::AlertRuleRetrieveParams
            def retrieve(alert_rule_id, params = {})
              @client.request(
                method: :get,
                path: ["organization/health/alert_rules/%1$s", alert_rule_id],
                model: OpenAI::Admin::Organization::Health::HealthAlertRule,
                security: {admin_api_key_auth: true},
                options: params[:request_options]
              )
            end

            # Update an organization-owned health alert rule using its current version.
            # Omitted fields are preserved.
            #
            # @overload update(alert_rule_id, expected_version:, condition: nil, enabled: nil, filters: nil, name: nil, notifications: nil, request_options: {})
            #
            # @param alert_rule_id [String]
            #
            # @param expected_version [Integer]
            #
            # @param condition [OpenAI::Models::Admin::Organization::Health::AlertRuleUpdateParams::Condition::ErrorRate, OpenAI::Models::Admin::Organization::Health::AlertRuleUpdateParams::Condition::PromptCacheHitRate, OpenAI::Models::Admin::Organization::Health::AlertRuleUpdateParams::Condition::RateLimitUtilization, OpenAI::Models::Admin::Organization::Health::AlertRuleUpdateParams::Condition::ServiceTierFallbackRate]
            #   Update settings for the current condition type. To change the type, create a new
            #   alert rule.
            #
            # @param enabled [Boolean]
            #
            # @param filters [OpenAI::Models::Admin::Organization::Health::AlertRuleUpdateParams::Filters]
            #
            # @param name [String]
            #
            # @param notifications [OpenAI::Models::Admin::Organization::Health::AlertRuleUpdateParams::Notifications]
            #   Partially update notification settings. Omitted channels and fields retain their
            #   current values. An empty object resets both channels to disabled.
            #
            # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
            #
            # @return [OpenAI::Models::Admin::Organization::Health::HealthAlertRule]
            #
            # @see OpenAI::Models::Admin::Organization::Health::AlertRuleUpdateParams
            def update(alert_rule_id, params)
              parsed, options = OpenAI::Admin::Organization::Health::AlertRuleUpdateParams.dump_request(params)
              @client.request(
                method: :post,
                path: ["organization/health/alert_rules/%1$s", alert_rule_id],
                body: parsed,
                model: OpenAI::Admin::Organization::Health::HealthAlertRule,
                security: {admin_api_key_auth: true},
                options: options
              )
            end

            # List organization-owned health alert rules. Follow next even when a page has no
            # data.
            #
            # @overload list(enabled: nil, limit: nil, page: nil, type: nil, request_options: {})
            #
            # @param enabled [Boolean]
            # @param limit [Integer]
            # @param page [String]
            # @param type [Symbol, OpenAI::Models::Admin::Organization::Health::AlertRuleListParams::Type]
            # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
            #
            # @return [OpenAI::Internal::TokenPage<OpenAI::Models::Admin::Organization::Health::HealthAlertRule>]
            #
            # @see OpenAI::Models::Admin::Organization::Health::AlertRuleListParams
            def list(params = {})
              parsed, options = OpenAI::Admin::Organization::Health::AlertRuleListParams.dump_request(params)
              query = OpenAI::Internal::Util.encode_query_params(parsed)
              @client.request(
                method: :get,
                path: "organization/health/alert_rules",
                query: query,
                page: OpenAI::Internal::TokenPage,
                model: OpenAI::Admin::Organization::Health::HealthAlertRule,
                security: {admin_api_key_auth: true},
                options: options
              )
            end

            # Delete an organization-owned health alert rule using its current version.
            #
            # @overload delete(alert_rule_id, expected_version:, request_options: {})
            #
            # @param alert_rule_id [String]
            # @param expected_version [Integer]
            # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
            #
            # @return [OpenAI::Models::Admin::Organization::Health::DeletedHealthAlertRule]
            #
            # @see OpenAI::Models::Admin::Organization::Health::AlertRuleDeleteParams
            def delete(alert_rule_id, params)
              parsed, options = OpenAI::Admin::Organization::Health::AlertRuleDeleteParams.dump_request(params)
              query = OpenAI::Internal::Util.encode_query_params(parsed)
              @client.request(
                method: :delete,
                path: ["organization/health/alert_rules/%1$s", alert_rule_id],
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
