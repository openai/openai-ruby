# frozen_string_literal: true

module OpenAI
  module Models
    module Admin
      module Organization
        module Health
          # @see OpenAI::Resources::Admin::Organization::Health::AlertRules#create
          class HealthAlertRule < OpenAI::Internal::Type::BaseModel
            # @!attribute id
            #
            #   @return [String]
            required :id, String

            # @!attribute condition
            #
            #   @return [OpenAI::Models::Admin::Organization::Health::HealthAlertRule::Condition::ErrorRate, OpenAI::Models::Admin::Organization::Health::HealthAlertRule::Condition::PromptCacheHitRate, OpenAI::Models::Admin::Organization::Health::HealthAlertRule::Condition::RateLimitUtilization, OpenAI::Models::Admin::Organization::Health::HealthAlertRule::Condition::ServiceTierFallbackRate]
            required :condition, union: -> { OpenAI::Admin::Organization::Health::HealthAlertRule::Condition }

            # @!attribute created_at
            #
            #   @return [Integer]
            required :created_at, Integer

            # @!attribute enabled
            #
            #   @return [Boolean]
            required :enabled, OpenAI::Internal::Type::Boolean

            # @!attribute filters
            #
            #   @return [OpenAI::Models::Admin::Organization::Health::HealthAlertRule::Filters]
            required :filters, -> { OpenAI::Admin::Organization::Health::HealthAlertRule::Filters }

            # @!attribute name
            #
            #   @return [String]
            required :name, String

            # @!attribute notifications
            #
            #   @return [OpenAI::Models::Admin::Organization::Health::HealthAlertRule::Notifications]
            required :notifications, -> { OpenAI::Admin::Organization::Health::HealthAlertRule::Notifications }

            # @!attribute object
            #
            #   @return [Symbol, :"health.alert_rule"]
            required :object, const: :"health.alert_rule"

            # @!attribute organization_id
            #
            #   @return [String]
            required :organization_id, String

            # @!attribute updated_at
            #
            #   @return [Integer]
            required :updated_at, Integer

            # @!attribute version
            #
            #   @return [Integer]
            required :version, Integer

            # @!method initialize(id:, condition:, created_at:, enabled:, filters:, name:, notifications:, organization_id:, updated_at:, version:, object: :"health.alert_rule")
            #   @param id [String]
            #   @param condition [OpenAI::Models::Admin::Organization::Health::HealthAlertRule::Condition::ErrorRate, OpenAI::Models::Admin::Organization::Health::HealthAlertRule::Condition::PromptCacheHitRate, OpenAI::Models::Admin::Organization::Health::HealthAlertRule::Condition::RateLimitUtilization, OpenAI::Models::Admin::Organization::Health::HealthAlertRule::Condition::ServiceTierFallbackRate]
            #   @param created_at [Integer]
            #   @param enabled [Boolean]
            #   @param filters [OpenAI::Models::Admin::Organization::Health::HealthAlertRule::Filters]
            #   @param name [String]
            #   @param notifications [OpenAI::Models::Admin::Organization::Health::HealthAlertRule::Notifications]
            #   @param organization_id [String]
            #   @param updated_at [Integer]
            #   @param version [Integer]
            #   @param object [Symbol, :"health.alert_rule"]

            # @see OpenAI::Models::Admin::Organization::Health::HealthAlertRule#condition
            module Condition
              extend OpenAI::Internal::Type::Union

              discriminator :type

              variant :error_rate, -> { OpenAI::Admin::Organization::Health::HealthAlertRule::Condition::ErrorRate }

              variant(
                :prompt_cache_hit_rate,
                -> { OpenAI::Admin::Organization::Health::HealthAlertRule::Condition::PromptCacheHitRate }
              )

              variant(
                :rate_limit_utilization,
                -> { OpenAI::Admin::Organization::Health::HealthAlertRule::Condition::RateLimitUtilization }
              )

              variant(
                :service_tier_fallback_rate,
                -> { OpenAI::Admin::Organization::Health::HealthAlertRule::Condition::ServiceTierFallbackRate }
              )

              class ErrorRate < OpenAI::Internal::Type::BaseModel
                # @!attribute status_class
                #
                #   @return [Symbol, OpenAI::Models::Admin::Organization::Health::HealthAlertRule::Condition::ErrorRate::StatusClass]
                required(
                  :status_class,
                  enum: -> { OpenAI::Admin::Organization::Health::HealthAlertRule::Condition::ErrorRate::StatusClass }
                )

                # @!attribute status_codes
                #
                #   @return [Array<Integer>, nil]
                required :status_codes, OpenAI::Internal::Type::ArrayOf[Integer], nil?: true

                # @!attribute threshold
                #
                #   @return [Float]
                required :threshold, Float

                # @!attribute type
                #
                #   @return [Symbol, :error_rate]
                required :type, const: :error_rate

                # @!attribute window_seconds
                #
                #   @return [Integer]
                required :window_seconds, Integer

                # @!method initialize(status_class:, status_codes:, threshold:, window_seconds:, type: :error_rate)
                #   @param status_class [Symbol, OpenAI::Models::Admin::Organization::Health::HealthAlertRule::Condition::ErrorRate::StatusClass]
                #   @param status_codes [Array<Integer>, nil]
                #   @param threshold [Float]
                #   @param window_seconds [Integer]
                #   @param type [Symbol, :error_rate]

                # @see OpenAI::Models::Admin::Organization::Health::HealthAlertRule::Condition::ErrorRate#status_class
                module StatusClass
                  extend OpenAI::Internal::Type::Enum

                  ALL = :all
                  STATUS_CLASS_4XX = :"4xx"
                  STATUS_CLASS_5XX = :"5xx"

                  # @!method self.values
                  #   @return [Array<Symbol>]
                end
              end

              class PromptCacheHitRate < OpenAI::Internal::Type::BaseModel
                # @!attribute threshold
                #
                #   @return [Float]
                required :threshold, Float

                # @!attribute type
                #
                #   @return [Symbol, :prompt_cache_hit_rate]
                required :type, const: :prompt_cache_hit_rate

                # @!method initialize(threshold:, type: :prompt_cache_hit_rate)
                #   @param threshold [Float]
                #   @param type [Symbol, :prompt_cache_hit_rate]
              end

              class RateLimitUtilization < OpenAI::Internal::Type::BaseModel
                # @!attribute consecutive_minutes
                #
                #   @return [Integer]
                required :consecutive_minutes, Integer

                # @!attribute metric
                #
                #   @return [Symbol, OpenAI::Models::Admin::Organization::Health::HealthAlertRule::Condition::RateLimitUtilization::Metric]
                required(
                  :metric,
                  enum: -> {
                    OpenAI::Admin::Organization::Health::HealthAlertRule::Condition::RateLimitUtilization::Metric
                  }
                )

                # @!attribute threshold
                #
                #   @return [Float]
                required :threshold, Float

                # @!attribute type
                #
                #   @return [Symbol, :rate_limit_utilization]
                required :type, const: :rate_limit_utilization

                # @!method initialize(consecutive_minutes:, metric:, threshold:, type: :rate_limit_utilization)
                #   @param consecutive_minutes [Integer]
                #   @param metric [Symbol, OpenAI::Models::Admin::Organization::Health::HealthAlertRule::Condition::RateLimitUtilization::Metric]
                #   @param threshold [Float]
                #   @param type [Symbol, :rate_limit_utilization]

                # @see OpenAI::Models::Admin::Organization::Health::HealthAlertRule::Condition::RateLimitUtilization#metric
                module Metric
                  extend OpenAI::Internal::Type::Enum

                  RPM = :rpm
                  TPM = :tpm

                  # @!method self.values
                  #   @return [Array<Symbol>]
                end
              end

              class ServiceTierFallbackRate < OpenAI::Internal::Type::BaseModel
                # @!attribute source_tier
                #
                #   @return [Symbol, OpenAI::Models::Admin::Organization::Health::HealthAlertRule::Condition::ServiceTierFallbackRate::SourceTier]
                required(
                  :source_tier,
                  enum: -> {
                    OpenAI::Admin::Organization::Health::HealthAlertRule::Condition::ServiceTierFallbackRate::SourceTier
                  }
                )

                # @!attribute threshold
                #
                #   @return [Float]
                required :threshold, Float

                # @!attribute type
                #
                #   @return [Symbol, :service_tier_fallback_rate]
                required :type, const: :service_tier_fallback_rate

                # @!method initialize(source_tier:, threshold:, type: :service_tier_fallback_rate)
                #   @param source_tier [Symbol, OpenAI::Models::Admin::Organization::Health::HealthAlertRule::Condition::ServiceTierFallbackRate::SourceTier]
                #   @param threshold [Float]
                #   @param type [Symbol, :service_tier_fallback_rate]

                # @see OpenAI::Models::Admin::Organization::Health::HealthAlertRule::Condition::ServiceTierFallbackRate#source_tier
                module SourceTier
                  extend OpenAI::Internal::Type::Enum

                  FAST = :fast

                  # @!method self.values
                  #   @return [Array<Symbol>]
                end
              end

              # @!method self.variants
              #   @return [Array(OpenAI::Models::Admin::Organization::Health::HealthAlertRule::Condition::ErrorRate, OpenAI::Models::Admin::Organization::Health::HealthAlertRule::Condition::PromptCacheHitRate, OpenAI::Models::Admin::Organization::Health::HealthAlertRule::Condition::RateLimitUtilization, OpenAI::Models::Admin::Organization::Health::HealthAlertRule::Condition::ServiceTierFallbackRate)]
            end

            # @see OpenAI::Models::Admin::Organization::Health::HealthAlertRule#filters
            class Filters < OpenAI::Internal::Type::BaseModel
              # @!attribute models
              #
              #   @return [Array<String>]
              required :models, OpenAI::Internal::Type::ArrayOf[String]

              # @!attribute observability_tags
              #
              #   @return [Array<String>]
              required :observability_tags, OpenAI::Internal::Type::ArrayOf[String]

              # @!attribute project_ids
              #
              #   @return [Array<String>]
              required :project_ids, OpenAI::Internal::Type::ArrayOf[String]

              # @!attribute service_tiers
              #
              #   @return [Array<Symbol, OpenAI::Models::Admin::Organization::Health::HealthAlertRule::Filters::ServiceTier>]
              required(
                :service_tiers,
                -> {
                  OpenAI::Internal::Type::ArrayOf[
                    enum: OpenAI::Admin::Organization::Health::HealthAlertRule::Filters::ServiceTier
                  ]
                }
              )

              # @!method initialize(models:, observability_tags:, project_ids:, service_tiers:)
              #   @param models [Array<String>]
              #   @param observability_tags [Array<String>]
              #   @param project_ids [Array<String>]
              #   @param service_tiers [Array<Symbol, OpenAI::Models::Admin::Organization::Health::HealthAlertRule::Filters::ServiceTier>]

              module ServiceTier
                extend OpenAI::Internal::Type::Enum

                DEFAULT = :default
                PRIORITY = :priority
                FLEX = :flex
                SCALE = :scale

                # @!method self.values
                #   @return [Array<Symbol>]
              end
            end

            # @see OpenAI::Models::Admin::Organization::Health::HealthAlertRule#notifications
            class Notifications < OpenAI::Internal::Type::BaseModel
              # @!attribute email
              #
              #   @return [OpenAI::Models::Admin::Organization::Health::HealthAlertRule::Notifications::Email]
              required :email, -> { OpenAI::Admin::Organization::Health::HealthAlertRule::Notifications::Email }

              # @!attribute webhook
              #
              #   @return [OpenAI::Models::Admin::Organization::Health::HealthAlertRule::Notifications::Webhook]
              required :webhook, -> { OpenAI::Admin::Organization::Health::HealthAlertRule::Notifications::Webhook }

              # @!method initialize(email:, webhook:)
              #   @param email [OpenAI::Models::Admin::Organization::Health::HealthAlertRule::Notifications::Email]
              #   @param webhook [OpenAI::Models::Admin::Organization::Health::HealthAlertRule::Notifications::Webhook]

              # @see OpenAI::Models::Admin::Organization::Health::HealthAlertRule::Notifications#email
              class Email < OpenAI::Internal::Type::BaseModel
                # @!attribute addresses
                #
                #   @return [Array<String>]
                required :addresses, OpenAI::Internal::Type::ArrayOf[String]

                # @!attribute enabled
                #
                #   @return [Boolean]
                required :enabled, OpenAI::Internal::Type::Boolean

                # @!attribute org_owners
                #
                #   @return [Boolean]
                required :org_owners, OpenAI::Internal::Type::Boolean

                # @!attribute project_owners
                #
                #   @return [Boolean]
                required :project_owners, OpenAI::Internal::Type::Boolean

                # @!method initialize(addresses:, enabled:, org_owners:, project_owners:)
                #   @param addresses [Array<String>]
                #   @param enabled [Boolean]
                #   @param org_owners [Boolean]
                #   @param project_owners [Boolean]
              end

              # @see OpenAI::Models::Admin::Organization::Health::HealthAlertRule::Notifications#webhook
              class Webhook < OpenAI::Internal::Type::BaseModel
                # @!attribute enabled
                #
                #   @return [Boolean]
                required :enabled, OpenAI::Internal::Type::Boolean

                # @!method initialize(enabled:)
                #   @param enabled [Boolean]
              end
            end
          end
        end

        HealthAlertRule = Health::HealthAlertRule
      end
    end
  end
end
