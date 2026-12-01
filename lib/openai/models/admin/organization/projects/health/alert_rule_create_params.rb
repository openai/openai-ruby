# frozen_string_literal: true

module OpenAI
  module Models
    module Admin
      module Organization
        module Projects
          module Health
            # @see OpenAI::Resources::Admin::Organization::Projects::Health::AlertRules#create
            class AlertRuleCreateParams < OpenAI::Internal::Type::BaseModel
              extend OpenAI::Internal::Type::RequestParameters::Converter
              include OpenAI::Internal::Type::RequestParameters

              # @!attribute project_id
              #
              #   @return [String]
              required :project_id, String

              # @!attribute condition
              #
              #   @return [OpenAI::Models::Admin::Organization::Projects::Health::AlertRuleCreateParams::Condition::ErrorRate, OpenAI::Models::Admin::Organization::Projects::Health::AlertRuleCreateParams::Condition::PromptCacheHitRate, OpenAI::Models::Admin::Organization::Projects::Health::AlertRuleCreateParams::Condition::RateLimitUtilization, OpenAI::Models::Admin::Organization::Projects::Health::AlertRuleCreateParams::Condition::ServiceTierFallbackRate]
              required(
                :condition,
                union: -> { OpenAI::Admin::Organization::Projects::Health::AlertRuleCreateParams::Condition }
              )

              # @!attribute name
              #
              #   @return [String]
              required :name, String

              # @!attribute enabled
              #
              #   @return [Boolean, nil]
              optional :enabled, OpenAI::Internal::Type::Boolean, nil?: true

              # @!attribute filters
              #
              #   @return [OpenAI::Models::Admin::Organization::Projects::Health::AlertRuleCreateParams::Filters, nil]
              optional(
                :filters,
                -> { OpenAI::Admin::Organization::Projects::Health::AlertRuleCreateParams::Filters },
                nil?: true
              )

              # @!attribute notifications
              #
              #   @return [OpenAI::Models::Admin::Organization::Projects::Health::AlertRuleCreateParams::Notifications, nil]
              optional(
                :notifications,
                -> {
                  OpenAI::Admin::Organization::Projects::Health::AlertRuleCreateParams::Notifications
                },
                nil?: true
              )

              # @!method initialize(project_id:, condition:, name:, enabled: nil, filters: nil, notifications: nil, request_options: {})
              #   @param project_id [String]
              #   @param condition [OpenAI::Models::Admin::Organization::Projects::Health::AlertRuleCreateParams::Condition::ErrorRate, OpenAI::Models::Admin::Organization::Projects::Health::AlertRuleCreateParams::Condition::PromptCacheHitRate, OpenAI::Models::Admin::Organization::Projects::Health::AlertRuleCreateParams::Condition::RateLimitUtilization, OpenAI::Models::Admin::Organization::Projects::Health::AlertRuleCreateParams::Condition::ServiceTierFallbackRate]
              #   @param name [String]
              #   @param enabled [Boolean, nil]
              #   @param filters [OpenAI::Models::Admin::Organization::Projects::Health::AlertRuleCreateParams::Filters, nil]
              #   @param notifications [OpenAI::Models::Admin::Organization::Projects::Health::AlertRuleCreateParams::Notifications, nil]
              #   @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}]

              module Condition
                extend OpenAI::Internal::Type::Union

                discriminator :type

                variant(
                  :error_rate,
                  -> { OpenAI::Admin::Organization::Projects::Health::AlertRuleCreateParams::Condition::ErrorRate }
                )

                variant(
                  :prompt_cache_hit_rate,
                  -> {
                    OpenAI::Admin::Organization::Projects::Health::AlertRuleCreateParams::Condition::PromptCacheHitRate
                  }
                )

                variant(
                  :rate_limit_utilization,
                  -> {
                    OpenAI::Admin::Organization::Projects::Health::AlertRuleCreateParams::Condition::RateLimitUtilization
                  }
                )

                variant(
                  :service_tier_fallback_rate,
                  -> {
                    OpenAI::Admin::Organization::Projects::Health::AlertRuleCreateParams::Condition::ServiceTierFallbackRate
                  }
                )

                class ErrorRate < OpenAI::Internal::Type::BaseModel
                  # @!attribute threshold
                  #
                  #   @return [Float]
                  required :threshold, Float

                  # @!attribute type
                  #
                  #   @return [Symbol, :error_rate]
                  required :type, const: :error_rate

                  # @!attribute window_seconds
                  #   Evaluation window in seconds. Must be 300, 900, or 1800 (5, 15, or 30 minutes).
                  #
                  #   @return [Integer]
                  required :window_seconds, Integer

                  # @!attribute status_class
                  #
                  #   @return [Symbol, OpenAI::Models::Admin::Organization::Projects::Health::AlertRuleCreateParams::Condition::ErrorRate::StatusClass, nil]
                  optional(
                    :status_class,
                    enum: -> {
                      OpenAI::Admin::Organization::Projects::Health::AlertRuleCreateParams::Condition::ErrorRate::StatusClass
                    }
                  )

                  # @!attribute status_codes
                  #
                  #   @return [Array<Integer>, nil]
                  optional :status_codes, OpenAI::Internal::Type::ArrayOf[Integer], nil?: true

                  # @!method initialize(threshold:, window_seconds:, status_class: nil, status_codes: nil, type: :error_rate)
                  #   @param threshold [Float]
                  #
                  #   @param window_seconds [Integer]
                  #     Evaluation window in seconds. Must be 300, 900, or 1800 (5, 15, or 30 minutes).
                  #
                  #   @param status_class [Symbol, OpenAI::Models::Admin::Organization::Projects::Health::AlertRuleCreateParams::Condition::ErrorRate::StatusClass]
                  #
                  #   @param status_codes [Array<Integer>, nil]
                  #
                  #   @param type [Symbol, :error_rate]

                  # @see OpenAI::Models::Admin::Organization::Projects::Health::AlertRuleCreateParams::Condition::ErrorRate#status_class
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
                  # @!attribute metric
                  #
                  #   @return [Symbol, OpenAI::Models::Admin::Organization::Projects::Health::AlertRuleCreateParams::Condition::RateLimitUtilization::Metric]
                  required(
                    :metric,
                    enum: -> {
                      OpenAI::Admin::Organization::Projects::Health::AlertRuleCreateParams::Condition::RateLimitUtilization::Metric
                    }
                  )

                  # @!attribute type
                  #
                  #   @return [Symbol, :rate_limit_utilization]
                  required :type, const: :rate_limit_utilization

                  # @!attribute consecutive_minutes
                  #
                  #   @return [Integer, nil]
                  optional :consecutive_minutes, Integer, nil?: true

                  # @!attribute threshold
                  #
                  #   @return [Float, nil]
                  optional :threshold, Float, nil?: true

                  # @!method initialize(metric:, consecutive_minutes: nil, threshold: nil, type: :rate_limit_utilization)
                  #   @param metric [Symbol, OpenAI::Models::Admin::Organization::Projects::Health::AlertRuleCreateParams::Condition::RateLimitUtilization::Metric]
                  #   @param consecutive_minutes [Integer, nil]
                  #   @param threshold [Float, nil]
                  #   @param type [Symbol, :rate_limit_utilization]

                  # @see OpenAI::Models::Admin::Organization::Projects::Health::AlertRuleCreateParams::Condition::RateLimitUtilization#metric
                  module Metric
                    extend OpenAI::Internal::Type::Enum

                    RPM = :rpm
                    TPM = :tpm

                    # @!method self.values
                    #   @return [Array<Symbol>]
                  end
                end

                class ServiceTierFallbackRate < OpenAI::Internal::Type::BaseModel
                  # @!attribute threshold
                  #
                  #   @return [Float]
                  required :threshold, Float

                  # @!attribute type
                  #
                  #   @return [Symbol, :service_tier_fallback_rate]
                  required :type, const: :service_tier_fallback_rate

                  # @!attribute source_tier
                  #
                  #   @return [Symbol, OpenAI::Models::Admin::Organization::Projects::Health::AlertRuleCreateParams::Condition::ServiceTierFallbackRate::SourceTier, nil]
                  optional(
                    :source_tier,
                    enum: -> {
                      OpenAI::Admin::Organization::Projects::Health::AlertRuleCreateParams::Condition::ServiceTierFallbackRate::SourceTier
                    },
                    nil?: true
                  )

                  # @!method initialize(threshold:, source_tier: nil, type: :service_tier_fallback_rate)
                  #   @param threshold [Float]
                  #   @param source_tier [Symbol, OpenAI::Models::Admin::Organization::Projects::Health::AlertRuleCreateParams::Condition::ServiceTierFallbackRate::SourceTier, nil]
                  #   @param type [Symbol, :service_tier_fallback_rate]

                  # @see OpenAI::Models::Admin::Organization::Projects::Health::AlertRuleCreateParams::Condition::ServiceTierFallbackRate#source_tier
                  module SourceTier
                    extend OpenAI::Internal::Type::Enum

                    FAST = :fast

                    # @!method self.values
                    #   @return [Array<Symbol>]
                  end
                end

                # @!method self.variants
                #   @return [Array(OpenAI::Models::Admin::Organization::Projects::Health::AlertRuleCreateParams::Condition::ErrorRate, OpenAI::Models::Admin::Organization::Projects::Health::AlertRuleCreateParams::Condition::PromptCacheHitRate, OpenAI::Models::Admin::Organization::Projects::Health::AlertRuleCreateParams::Condition::RateLimitUtilization, OpenAI::Models::Admin::Organization::Projects::Health::AlertRuleCreateParams::Condition::ServiceTierFallbackRate)]
              end

              class Filters < OpenAI::Internal::Type::BaseModel
                # @!attribute models
                #
                #   @return [Array<String>, nil]
                optional :models, OpenAI::Internal::Type::ArrayOf[String], nil?: true

                # @!attribute observability_tags
                #
                #   @return [Array<String>, nil]
                optional :observability_tags, OpenAI::Internal::Type::ArrayOf[String]

                # @!attribute project_ids
                #
                #   @return [Array<String>, nil]
                optional :project_ids, OpenAI::Internal::Type::ArrayOf[String], nil?: true

                # @!attribute service_tiers
                #
                #   @return [Array<Symbol, OpenAI::Models::Admin::Organization::Projects::Health::AlertRuleCreateParams::Filters::ServiceTier>, nil]
                optional(
                  :service_tiers,
                  -> {
                    OpenAI::Internal::Type::ArrayOf[
                      enum: OpenAI::Admin::Organization::Projects::Health::AlertRuleCreateParams::Filters::ServiceTier
                    ]
                  },
                  nil?: true
                )

                # @!method initialize(models: nil, observability_tags: nil, project_ids: nil, service_tiers: nil)
                #   @param models [Array<String>, nil]
                #   @param observability_tags [Array<String>]
                #   @param project_ids [Array<String>, nil]
                #   @param service_tiers [Array<Symbol, OpenAI::Models::Admin::Organization::Projects::Health::AlertRuleCreateParams::Filters::ServiceTier>, nil]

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

              class Notifications < OpenAI::Internal::Type::BaseModel
                # @!attribute email
                #
                #   @return [OpenAI::Models::Admin::Organization::Projects::Health::AlertRuleCreateParams::Notifications::Email, nil]
                optional(
                  :email,
                  -> { OpenAI::Admin::Organization::Projects::Health::AlertRuleCreateParams::Notifications::Email }
                )

                # @!attribute webhook
                #
                #   @return [OpenAI::Models::Admin::Organization::Projects::Health::AlertRuleCreateParams::Notifications::Webhook, nil]
                optional(
                  :webhook,
                  -> { OpenAI::Admin::Organization::Projects::Health::AlertRuleCreateParams::Notifications::Webhook }
                )

                # @!method initialize(email: nil, webhook: nil)
                #   @param email [OpenAI::Models::Admin::Organization::Projects::Health::AlertRuleCreateParams::Notifications::Email]
                #   @param webhook [OpenAI::Models::Admin::Organization::Projects::Health::AlertRuleCreateParams::Notifications::Webhook]

                # @see OpenAI::Models::Admin::Organization::Projects::Health::AlertRuleCreateParams::Notifications#email
                class Email < OpenAI::Internal::Type::BaseModel
                  # @!attribute addresses
                  #
                  #   @return [Array<String>, nil]
                  optional :addresses, OpenAI::Internal::Type::ArrayOf[String]

                  # @!attribute enabled
                  #
                  #   @return [Boolean, nil]
                  optional :enabled, OpenAI::Internal::Type::Boolean

                  # @!attribute org_owners
                  #
                  #   @return [Boolean, nil]
                  optional :org_owners, OpenAI::Internal::Type::Boolean

                  # @!attribute project_owners
                  #
                  #   @return [Boolean, nil]
                  optional :project_owners, OpenAI::Internal::Type::Boolean

                  # @!method initialize(addresses: nil, enabled: nil, org_owners: nil, project_owners: nil)
                  #   @param addresses [Array<String>]
                  #   @param enabled [Boolean]
                  #   @param org_owners [Boolean]
                  #   @param project_owners [Boolean]
                end

                # @see OpenAI::Models::Admin::Organization::Projects::Health::AlertRuleCreateParams::Notifications#webhook
                class Webhook < OpenAI::Internal::Type::BaseModel
                  # @!attribute enabled
                  #
                  #   @return [Boolean, nil]
                  optional :enabled, OpenAI::Internal::Type::Boolean

                  # @!method initialize(enabled: nil)
                  #   @param enabled [Boolean]
                end
              end
            end
          end
        end
      end
    end
  end
end
