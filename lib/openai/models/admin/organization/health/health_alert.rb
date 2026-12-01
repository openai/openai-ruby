# frozen_string_literal: true

module OpenAI
  module Models
    module Admin
      module Organization
        module Health
          # @see OpenAI::Resources::Admin::Organization::Health::Alerts#retrieve
          class HealthAlert < OpenAI::Internal::Type::BaseModel
            # @!attribute id
            #
            #   @return [String]
            required :id, String

            # @!attribute alert_rule_id
            #
            #   @return [String]
            required :alert_rule_id, String

            # @!attribute created_at
            #   Initial notification persistence, in Unix seconds.
            #
            #   @return [Integer]
            required :created_at, Integer

            # @!attribute dimensions
            #
            #   @return [OpenAI::Models::Admin::Organization::Health::HealthAlert::Dimensions]
            required :dimensions, -> { OpenAI::Admin::Organization::Health::HealthAlert::Dimensions }

            # @!attribute measurement
            #
            #   @return [OpenAI::Models::Admin::Organization::Health::HealthAlert::Measurement::ErrorRate, OpenAI::Models::Admin::Organization::Health::HealthAlert::Measurement::PromptCacheHitRate, OpenAI::Models::Admin::Organization::Health::HealthAlert::Measurement::RateLimitUtilization, OpenAI::Models::Admin::Organization::Health::HealthAlert::Measurement::ServiceTierFallbackRate]
            required :measurement, union: -> { OpenAI::Admin::Organization::Health::HealthAlert::Measurement }

            # @!attribute object
            #
            #   @return [Symbol, OpenAI::Models::Admin::Organization::Health::HealthAlert::Object]
            required :object, enum: -> { OpenAI::Admin::Organization::Health::HealthAlert::Object }

            # @!attribute occurred_at
            #   Evaluated transition time, in Unix seconds.
            #
            #   @return [Integer]
            required :occurred_at, Integer

            # @!attribute type
            #
            #   @return [Symbol, OpenAI::Models::Admin::Organization::Health::HealthAlert::Type]
            required :type, enum: -> { OpenAI::Admin::Organization::Health::HealthAlert::Type }

            # @!attribute window
            #
            #   @return [OpenAI::Models::Admin::Organization::Health::HealthAlert::Window]
            required :window, -> { OpenAI::Admin::Organization::Health::HealthAlert::Window }

            # @!attribute group_by
            #   Present only on legacy notifications.
            #
            #   @return [Array<String>, nil]
            optional :group_by, OpenAI::Internal::Type::ArrayOf[String]

            # @!method initialize(id:, alert_rule_id:, created_at:, dimensions:, measurement:, object:, occurred_at:, type:, window:, group_by: nil)
            #   @param id [String]
            #
            #   @param alert_rule_id [String]
            #
            #   @param created_at [Integer]
            #     Initial notification persistence, in Unix seconds.
            #
            #   @param dimensions [OpenAI::Models::Admin::Organization::Health::HealthAlert::Dimensions]
            #
            #   @param measurement [OpenAI::Models::Admin::Organization::Health::HealthAlert::Measurement::ErrorRate, OpenAI::Models::Admin::Organization::Health::HealthAlert::Measurement::PromptCacheHitRate, OpenAI::Models::Admin::Organization::Health::HealthAlert::Measurement::RateLimitUtilization, OpenAI::Models::Admin::Organization::Health::HealthAlert::Measurement::ServiceTierFallbackRate]
            #
            #   @param object [Symbol, OpenAI::Models::Admin::Organization::Health::HealthAlert::Object]
            #
            #   @param occurred_at [Integer]
            #     Evaluated transition time, in Unix seconds.
            #
            #   @param type [Symbol, OpenAI::Models::Admin::Organization::Health::HealthAlert::Type]
            #
            #   @param window [OpenAI::Models::Admin::Organization::Health::HealthAlert::Window]
            #
            #   @param group_by [Array<String>]
            #     Present only on legacy notifications.

            # @see OpenAI::Models::Admin::Organization::Health::HealthAlert#dimensions
            class Dimensions < OpenAI::Internal::Type::BaseModel
              # @!attribute model
              #
              #   @return [String, nil]
              required :model, String, nil?: true

              # @!attribute project_id
              #
              #   @return [String, nil]
              required :project_id, String, nil?: true

              # @!attribute service_tier
              #
              #   @return [String, nil]
              required :service_tier, String, nil?: true

              # @!attribute http_status
              #   Independently evaluated 4xx or 5xx code. Omitted for legacy aggregate snapshots
              #   and other alert types.
              #
              #   @return [Integer, nil]
              optional :http_status, Integer

              # @!attribute observability_tag
              #
              #   @return [String, nil]
              optional :observability_tag, String

              # @!method initialize(model:, project_id:, service_tier:, http_status: nil, observability_tag: nil)
              #   @param model [String, nil]
              #
              #   @param project_id [String, nil]
              #
              #   @param service_tier [String, nil]
              #
              #   @param http_status [Integer]
              #     Independently evaluated 4xx or 5xx code. Omitted for legacy aggregate snapshots
              #     and other alert types.
              #
              #   @param observability_tag [String]
            end

            # @see OpenAI::Models::Admin::Organization::Health::HealthAlert#measurement
            module Measurement
              extend OpenAI::Internal::Type::Union

              discriminator :type

              variant :error_rate, -> { OpenAI::Admin::Organization::Health::HealthAlert::Measurement::ErrorRate }

              variant(
                :prompt_cache_hit_rate,
                -> { OpenAI::Admin::Organization::Health::HealthAlert::Measurement::PromptCacheHitRate }
              )

              variant(
                :rate_limit_utilization,
                -> { OpenAI::Admin::Organization::Health::HealthAlert::Measurement::RateLimitUtilization }
              )

              variant(
                :service_tier_fallback_rate,
                -> { OpenAI::Admin::Organization::Health::HealthAlert::Measurement::ServiceTierFallbackRate }
              )

              class ErrorRate < OpenAI::Internal::Type::BaseModel
                # @!attribute error_count
                #   Requests with dimensions.http_status for per-status rules; all 5xx errors for
                #   legacy aggregate snapshots.
                #
                #   @return [Integer]
                required :error_count, Integer

                # @!attribute request_count
                #   All matching requests, including successes and other HTTP statuses.
                #
                #   @return [Integer]
                required :request_count, Integer

                # @!attribute threshold
                #
                #   @return [Float]
                required :threshold, Float

                # @!attribute type
                #
                #   @return [Symbol, :error_rate]
                required :type, const: :error_rate

                # @!attribute value
                #
                #   @return [Float]
                required :value, Float

                # @!method initialize(error_count:, request_count:, threshold:, value:, type: :error_rate)
                #   @param error_count [Integer]
                #     Requests with dimensions.http_status for per-status rules; all 5xx errors for
                #     legacy aggregate snapshots.
                #
                #   @param request_count [Integer]
                #     All matching requests, including successes and other HTTP statuses.
                #
                #   @param threshold [Float]
                #
                #   @param value [Float]
                #
                #   @param type [Symbol, :error_rate]
              end

              class PromptCacheHitRate < OpenAI::Internal::Type::BaseModel
                # @!attribute cached_input_token_count
                #
                #   @return [Integer]
                required :cached_input_token_count, Integer

                # @!attribute input_token_count
                #
                #   @return [Integer]
                required :input_token_count, Integer

                # @!attribute threshold
                #
                #   @return [Float]
                required :threshold, Float

                # @!attribute type
                #
                #   @return [Symbol, :prompt_cache_hit_rate]
                required :type, const: :prompt_cache_hit_rate

                # @!attribute value
                #
                #   @return [Float]
                required :value, Float

                # @!method initialize(cached_input_token_count:, input_token_count:, threshold:, value:, type: :prompt_cache_hit_rate)
                #   @param cached_input_token_count [Integer]
                #   @param input_token_count [Integer]
                #   @param threshold [Float]
                #   @param value [Float]
                #   @param type [Symbol, :prompt_cache_hit_rate]
              end

              class RateLimitUtilization < OpenAI::Internal::Type::BaseModel
                # @!attribute consecutive_minutes
                #   Configured consecutive breaching minutes required to trigger.
                #
                #   @return [Integer]
                required :consecutive_minutes, Integer

                # @!attribute metric
                #
                #   @return [Symbol, OpenAI::Models::Admin::Organization::Health::HealthAlert::Measurement::RateLimitUtilization::Metric]
                required(
                  :metric,
                  enum: -> {
                    OpenAI::Admin::Organization::Health::HealthAlert::Measurement::RateLimitUtilization::Metric
                  }
                )

                # @!attribute rate_limit_scope
                #   Enforced quota scope, which can be shared by multiple models.
                #
                #   @return [String]
                required :rate_limit_scope, String

                # @!attribute threshold
                #
                #   @return [Float]
                required :threshold, Float

                # @!attribute type
                #
                #   @return [Symbol, :rate_limit_utilization]
                required :type, const: :rate_limit_utilization

                # @!attribute value
                #   Peak utilization of the enforced bucket in the evaluated minute.
                #
                #   @return [Float]
                required :value, Float

                # @!method initialize(consecutive_minutes:, metric:, rate_limit_scope:, threshold:, value:, type: :rate_limit_utilization)
                #   @param consecutive_minutes [Integer]
                #     Configured consecutive breaching minutes required to trigger.
                #
                #   @param metric [Symbol, OpenAI::Models::Admin::Organization::Health::HealthAlert::Measurement::RateLimitUtilization::Metric]
                #
                #   @param rate_limit_scope [String]
                #     Enforced quota scope, which can be shared by multiple models.
                #
                #   @param threshold [Float]
                #
                #   @param value [Float]
                #     Peak utilization of the enforced bucket in the evaluated minute.
                #
                #   @param type [Symbol, :rate_limit_utilization]

                # @see OpenAI::Models::Admin::Organization::Health::HealthAlert::Measurement::RateLimitUtilization#metric
                module Metric
                  extend OpenAI::Internal::Type::Enum

                  RPM = :rpm
                  TPM = :tpm

                  # @!method self.values
                  #   @return [Array<Symbol>]
                end
              end

              class ServiceTierFallbackRate < OpenAI::Internal::Type::BaseModel
                # @!attribute eligible_attempt_count
                #   Eligible routing attempts in the evaluated window.
                #
                #   @return [Integer]
                required :eligible_attempt_count, Integer

                # @!attribute fallback_count
                #   Eligible attempts downgraded to standard due to capacity.
                #
                #   @return [Integer]
                required :fallback_count, Integer

                # @!attribute source_tier
                #   Effective requested service tier.
                #
                #   @return [Symbol, OpenAI::Models::Admin::Organization::Health::HealthAlert::Measurement::ServiceTierFallbackRate::SourceTier]
                required(
                  :source_tier,
                  enum: -> {
                    OpenAI::Admin::Organization::Health::HealthAlert::Measurement::ServiceTierFallbackRate::SourceTier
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

                # @!attribute value
                #   Fallback count divided by eligible attempt count.
                #
                #   @return [Float]
                required :value, Float

                # @!method initialize(eligible_attempt_count:, fallback_count:, source_tier:, threshold:, value:, type: :service_tier_fallback_rate)
                #   @param eligible_attempt_count [Integer]
                #     Eligible routing attempts in the evaluated window.
                #
                #   @param fallback_count [Integer]
                #     Eligible attempts downgraded to standard due to capacity.
                #
                #   @param source_tier [Symbol, OpenAI::Models::Admin::Organization::Health::HealthAlert::Measurement::ServiceTierFallbackRate::SourceTier]
                #     Effective requested service tier.
                #
                #   @param threshold [Float]
                #
                #   @param value [Float]
                #     Fallback count divided by eligible attempt count.
                #
                #   @param type [Symbol, :service_tier_fallback_rate]

                # Effective requested service tier.
                #
                # @see OpenAI::Models::Admin::Organization::Health::HealthAlert::Measurement::ServiceTierFallbackRate#source_tier
                module SourceTier
                  extend OpenAI::Internal::Type::Enum

                  FAST = :fast

                  # @!method self.values
                  #   @return [Array<Symbol>]
                end
              end

              # @!method self.variants
              #   @return [Array(OpenAI::Models::Admin::Organization::Health::HealthAlert::Measurement::ErrorRate, OpenAI::Models::Admin::Organization::Health::HealthAlert::Measurement::PromptCacheHitRate, OpenAI::Models::Admin::Organization::Health::HealthAlert::Measurement::RateLimitUtilization, OpenAI::Models::Admin::Organization::Health::HealthAlert::Measurement::ServiceTierFallbackRate)]
            end

            # @see OpenAI::Models::Admin::Organization::Health::HealthAlert#object
            module Object
              extend OpenAI::Internal::Type::Enum

              HEALTH_ALERT = :"health.alert"
              SERVICE_HEALTH_ALERT = :"service_health.alert"

              # @!method self.values
              #   @return [Array<Symbol>]
            end

            # @see OpenAI::Models::Admin::Organization::Health::HealthAlert#type
            module Type
              extend OpenAI::Internal::Type::Enum

              TRIGGERED = :triggered
              RESOLVED = :resolved

              # @!method self.values
              #   @return [Array<Symbol>]
            end

            # @see OpenAI::Models::Admin::Organization::Health::HealthAlert#window
            class Window < OpenAI::Internal::Type::BaseModel
              # @!attribute ended_at
              #   Exclusive window end, in Unix seconds.
              #
              #   @return [Integer]
              required :ended_at, Integer

              # @!attribute started_at
              #   Inclusive window start, in Unix seconds.
              #
              #   @return [Integer]
              required :started_at, Integer

              # @!method initialize(ended_at:, started_at:)
              #   @param ended_at [Integer]
              #     Exclusive window end, in Unix seconds.
              #
              #   @param started_at [Integer]
              #     Inclusive window start, in Unix seconds.
            end
          end
        end

        HealthAlert = Health::HealthAlert
      end
    end
  end
end
