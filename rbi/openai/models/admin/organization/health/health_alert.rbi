# typed: strong

module OpenAI
  module Models

    module Admin

      module Organization

        HealthAlert = Health::HealthAlert

        module Health

          class HealthAlert < OpenAI::Internal::Type::BaseModel

            OrHash = T.type_alias do
              T.any(
                OpenAI::Admin::Organization::Health::HealthAlert,
                OpenAI::Internal::AnyHash
              )
            end

            sig { returns(String) }
            attr_accessor :id

            sig { returns(String) }
            attr_accessor :alert_rule_id

            # Initial notification persistence, in Unix seconds.
            sig { returns(Integer) }
            attr_accessor :created_at

            sig { returns(OpenAI::Admin::Organization::Health::HealthAlert::Dimensions) }
            attr_reader :dimensions

            sig { params(dimensions: OpenAI::Admin::Organization::Health::HealthAlert::Dimensions::OrHash).void }
            attr_writer :dimensions

            sig { returns(OpenAI::Admin::Organization::Health::HealthAlert::Measurement::Variants) }
            attr_accessor :measurement

            sig { returns(OpenAI::Admin::Organization::Health::HealthAlert::Object::TaggedSymbol) }
            attr_accessor :object

            # Evaluated transition time, in Unix seconds.
            sig { returns(Integer) }
            attr_accessor :occurred_at

            sig { returns(OpenAI::Admin::Organization::Health::HealthAlert::Type::TaggedSymbol) }
            attr_accessor :type

            sig { returns(OpenAI::Admin::Organization::Health::HealthAlert::Window) }
            attr_reader :window

            sig { params(window: OpenAI::Admin::Organization::Health::HealthAlert::Window::OrHash).void }
            attr_writer :window

            # Present only on legacy notifications.
            sig { returns(T.nilable(T::Array[String])) }
            attr_reader :group_by

            sig { params(group_by: T::Array[String]).void }
            attr_writer :group_by

            sig do
              params(

                id: String,

                alert_rule_id: String,

                created_at: Integer,

                dimensions: OpenAI::Admin::Organization::Health::HealthAlert::Dimensions::OrHash,

                measurement: T.any(
                  OpenAI::Admin::Organization::Health::HealthAlert::Measurement::ErrorRate::OrHash,
                  OpenAI::Admin::Organization::Health::HealthAlert::Measurement::PromptCacheHitRate::OrHash,
                  OpenAI::Admin::Organization::Health::HealthAlert::Measurement::RateLimitUtilization::OrHash,
                  OpenAI::Admin::Organization::Health::HealthAlert::Measurement::ServiceTierFallbackRate::OrHash
                ),

                object: OpenAI::Admin::Organization::Health::HealthAlert::Object::OrSymbol,

                occurred_at: Integer,

                type: OpenAI::Admin::Organization::Health::HealthAlert::Type::OrSymbol,

                window: OpenAI::Admin::Organization::Health::HealthAlert::Window::OrHash,

                group_by: T::Array[String]
              )
                .returns(T.attached_class)
            end
            def self.new(

              id:,

              alert_rule_id:,

              # Initial notification persistence, in Unix seconds.
              created_at:,

              dimensions:,

              measurement:,

              object:,

              # Evaluated transition time, in Unix seconds.
              occurred_at:,

              type:,

              window:,

              # Present only on legacy notifications.

              group_by: nil
            )
            end

            sig do
              override.returns(
                {
                  id: String,
                  alert_rule_id: String,
                  created_at: Integer,
                  dimensions: OpenAI::Admin::Organization::Health::HealthAlert::Dimensions,
                  measurement: OpenAI::Admin::Organization::Health::HealthAlert::Measurement::Variants,
                  object: OpenAI::Admin::Organization::Health::HealthAlert::Object::TaggedSymbol,
                  occurred_at: Integer,
                  type: OpenAI::Admin::Organization::Health::HealthAlert::Type::TaggedSymbol,
                  window: OpenAI::Admin::Organization::Health::HealthAlert::Window,
                  group_by: T::Array[String]
                }
              )
            end
            def to_hash
            end

            class Dimensions < OpenAI::Internal::Type::BaseModel
              OrHash = T.type_alias do
                T.any(
                  OpenAI::Admin::Organization::Health::HealthAlert::Dimensions,
                  OpenAI::Internal::AnyHash
                )
              end

              sig { returns(T.nilable(String)) }
              attr_accessor :model

              sig { returns(T.nilable(String)) }
              attr_accessor :project_id

              sig { returns(T.nilable(String)) }
              attr_accessor :service_tier

              # Independently evaluated 4xx or 5xx code. Omitted for legacy aggregate snapshots
              # and other alert types.
              sig { returns(T.nilable(Integer)) }
              attr_reader :http_status

              sig { params(http_status: Integer).void }
              attr_writer :http_status

              sig { returns(T.nilable(String)) }
              attr_reader :observability_tag

              sig { params(observability_tag: String).void }
              attr_writer :observability_tag

              sig do
                params(

                  model: T.nilable(String),

                  project_id: T.nilable(String),

                  service_tier: T.nilable(String),

                  http_status: Integer,

                  observability_tag: String
                )
                  .returns(T.attached_class)
              end
              def self.new(

                model:,

                project_id:,

                service_tier:,

                # Independently evaluated 4xx or 5xx code. Omitted for legacy aggregate snapshots
                # and other alert types.
                http_status: nil,

                observability_tag: nil
              )
              end

              sig do
                override.returns(
                  {
                    model: T.nilable(String),
                    project_id: T.nilable(String),
                    service_tier: T.nilable(String),
                    http_status: Integer,
                    observability_tag: String
                  }
                )
              end
              def to_hash
              end

            end

            module Measurement
              extend OpenAI::Internal::Type::Union

              Variants = T.type_alias {
                T.any(
                  OpenAI::Admin::Organization::Health::HealthAlert::Measurement::ErrorRate,
                  OpenAI::Admin::Organization::Health::HealthAlert::Measurement::PromptCacheHitRate,
                  OpenAI::Admin::Organization::Health::HealthAlert::Measurement::RateLimitUtilization,
                  OpenAI::Admin::Organization::Health::HealthAlert::Measurement::ServiceTierFallbackRate
                )
              }

              class ErrorRate < OpenAI::Internal::Type::BaseModel
                OrHash = T.type_alias do
                  T.any(
                    OpenAI::Admin::Organization::Health::HealthAlert::Measurement::ErrorRate,
                    OpenAI::Internal::AnyHash
                  )
                end

                # Requests with dimensions.http_status for per-status rules; all 5xx errors for
                # legacy aggregate snapshots.
                sig { returns(Integer) }
                attr_accessor :error_count

                # All matching requests, including successes and other HTTP statuses.
                sig { returns(Integer) }
                attr_accessor :request_count

                sig { returns(Float) }
                attr_accessor :threshold

                sig { returns(Symbol) }
                attr_accessor :type

                sig { returns(Float) }
                attr_accessor :value

                sig do
                  params(

                    error_count: Integer,

                    request_count: Integer,

                    threshold: Float,

                    value: Float,

                    type: Symbol
                  )
                    .returns(T.attached_class)
                end
                def self.new(

                  # Requests with dimensions.http_status for per-status rules; all 5xx errors for
                  # legacy aggregate snapshots.
                  error_count:,

                  # All matching requests, including successes and other HTTP statuses.
                  request_count:,

                  threshold:,

                  value:,

                  type: :error_rate
                )
                end

                sig do
                  override.returns(
                    {error_count: Integer, request_count: Integer, threshold: Float, type: Symbol, value: Float}
                  )
                end
                def to_hash
                end

              end

              class PromptCacheHitRate < OpenAI::Internal::Type::BaseModel
                OrHash = T.type_alias do
                  T.any(
                    OpenAI::Admin::Organization::Health::HealthAlert::Measurement::PromptCacheHitRate,
                    OpenAI::Internal::AnyHash
                  )
                end

                sig { returns(Integer) }
                attr_accessor :cached_input_token_count

                sig { returns(Integer) }
                attr_accessor :input_token_count

                sig { returns(Float) }
                attr_accessor :threshold

                sig { returns(Symbol) }
                attr_accessor :type

                sig { returns(Float) }
                attr_accessor :value

                sig do
                  params(

                    cached_input_token_count: Integer,

                    input_token_count: Integer,

                    threshold: Float,

                    value: Float,

                    type: Symbol
                  )
                    .returns(T.attached_class)
                end
                def self.new(

                  cached_input_token_count:,

                  input_token_count:,

                  threshold:,

                  value:,

                  type: :prompt_cache_hit_rate
                )
                end

                sig do
                  override.returns(
                    {
                      cached_input_token_count: Integer,
                      input_token_count: Integer,
                      threshold: Float,
                      type: Symbol,
                      value: Float
                    }
                  )
                end
                def to_hash
                end

              end

              class RateLimitUtilization < OpenAI::Internal::Type::BaseModel
                OrHash = T.type_alias do
                  T.any(
                    OpenAI::Admin::Organization::Health::HealthAlert::Measurement::RateLimitUtilization,
                    OpenAI::Internal::AnyHash
                  )
                end

                # Configured consecutive breaching minutes required to trigger.
                sig { returns(Integer) }
                attr_accessor :consecutive_minutes

                sig {
                  returns(
                    OpenAI::Admin::Organization::Health::HealthAlert::Measurement::RateLimitUtilization::Metric::TaggedSymbol
                  )
                }
                attr_accessor :metric

                # Enforced quota scope, which can be shared by multiple models.
                sig { returns(String) }
                attr_accessor :rate_limit_scope

                sig { returns(Float) }
                attr_accessor :threshold

                sig { returns(Symbol) }
                attr_accessor :type

                # Peak utilization of the enforced bucket in the evaluated minute.
                sig { returns(Float) }
                attr_accessor :value

                sig do
                  params(

                    consecutive_minutes: Integer,

                    metric: OpenAI::Admin::Organization::Health::HealthAlert::Measurement::RateLimitUtilization::Metric::OrSymbol,

                    rate_limit_scope: String,

                    threshold: Float,

                    value: Float,

                    type: Symbol
                  )
                    .returns(T.attached_class)
                end
                def self.new(

                  # Configured consecutive breaching minutes required to trigger.
                  consecutive_minutes:,

                  metric:,

                  # Enforced quota scope, which can be shared by multiple models.
                  rate_limit_scope:,

                  threshold:,

                  # Peak utilization of the enforced bucket in the evaluated minute.
                  value:,

                  type: :rate_limit_utilization
                )
                end

                sig do
                  override.returns(
                    {
                      consecutive_minutes: Integer,
                      metric: OpenAI::Admin::Organization::Health::HealthAlert::Measurement::RateLimitUtilization::Metric::TaggedSymbol,
                      rate_limit_scope: String,
                      threshold: Float,
                      type: Symbol,
                      value: Float
                    }
                  )
                end
                def to_hash
                end

                module Metric
                  extend OpenAI::Internal::Type::Enum

                  TaggedSymbol = T.type_alias {
                    T.all(
                      Symbol,
                      OpenAI::Admin::Organization::Health::HealthAlert::Measurement::RateLimitUtilization::Metric
                    )
                  }
                  OrSymbol = T.type_alias { T.any(Symbol, String) }

                  RPM = T.let(
                    :rpm,
                    OpenAI::Admin::Organization::Health::HealthAlert::Measurement::RateLimitUtilization::Metric::TaggedSymbol
                  )
                  TPM = T.let(
                    :tpm,
                    OpenAI::Admin::Organization::Health::HealthAlert::Measurement::RateLimitUtilization::Metric::TaggedSymbol
                  )

                  sig {
                    override.returns(
                      T::Array[
                        OpenAI::Admin::Organization::Health::HealthAlert::Measurement::RateLimitUtilization::Metric::TaggedSymbol
                      ]
                    )
                  }
                  def self.values
                  end
                end
              end

              class ServiceTierFallbackRate < OpenAI::Internal::Type::BaseModel
                OrHash = T.type_alias do
                  T.any(
                    OpenAI::Admin::Organization::Health::HealthAlert::Measurement::ServiceTierFallbackRate,
                    OpenAI::Internal::AnyHash
                  )
                end

                # Eligible routing attempts in the evaluated window.
                sig { returns(Integer) }
                attr_accessor :eligible_attempt_count

                # Eligible attempts downgraded to standard due to capacity.
                sig { returns(Integer) }
                attr_accessor :fallback_count

                # Effective requested service tier.
                sig {
                  returns(
                    OpenAI::Admin::Organization::Health::HealthAlert::Measurement::ServiceTierFallbackRate::SourceTier::TaggedSymbol
                  )
                }
                attr_accessor :source_tier

                sig { returns(Float) }
                attr_accessor :threshold

                sig { returns(Symbol) }
                attr_accessor :type

                # Fallback count divided by eligible attempt count.
                sig { returns(Float) }
                attr_accessor :value

                sig do
                  params(

                    eligible_attempt_count: Integer,

                    fallback_count: Integer,

                    source_tier: OpenAI::Admin::Organization::Health::HealthAlert::Measurement::ServiceTierFallbackRate::SourceTier::OrSymbol,

                    threshold: Float,

                    value: Float,

                    type: Symbol
                  )
                    .returns(T.attached_class)
                end
                def self.new(

                  # Eligible routing attempts in the evaluated window.
                  eligible_attempt_count:,

                  # Eligible attempts downgraded to standard due to capacity.
                  fallback_count:,

                  # Effective requested service tier.
                  source_tier:,

                  threshold:,

                  # Fallback count divided by eligible attempt count.
                  value:,

                  type: :service_tier_fallback_rate
                )
                end

                sig do
                  override.returns(
                    {
                      eligible_attempt_count: Integer,
                      fallback_count: Integer,
                      source_tier: OpenAI::Admin::Organization::Health::HealthAlert::Measurement::ServiceTierFallbackRate::SourceTier::TaggedSymbol,
                      threshold: Float,
                      type: Symbol,
                      value: Float
                    }
                  )
                end
                def to_hash
                end

                # Effective requested service tier.
                module SourceTier
                  extend OpenAI::Internal::Type::Enum

                  TaggedSymbol = T.type_alias {
                    T.all(
                      Symbol,
                      OpenAI::Admin::Organization::Health::HealthAlert::Measurement::ServiceTierFallbackRate::SourceTier
                    )
                  }
                  OrSymbol = T.type_alias { T.any(Symbol, String) }

                  FAST = T.let(
                    :fast,
                    OpenAI::Admin::Organization::Health::HealthAlert::Measurement::ServiceTierFallbackRate::SourceTier::TaggedSymbol
                  )

                  sig {
                    override.returns(
                      T::Array[
                        OpenAI::Admin::Organization::Health::HealthAlert::Measurement::ServiceTierFallbackRate::SourceTier::TaggedSymbol
                      ]
                    )
                  }
                  def self.values
                  end
                end
              end

              sig {
                override.returns(T::Array[OpenAI::Admin::Organization::Health::HealthAlert::Measurement::Variants])
              }
              def self.variants
              end

            end

            module Object
              extend OpenAI::Internal::Type::Enum

              TaggedSymbol = T.type_alias { T.all(Symbol, OpenAI::Admin::Organization::Health::HealthAlert::Object) }
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              HEALTH_ALERT = T.let(
                :"health.alert",
                OpenAI::Admin::Organization::Health::HealthAlert::Object::TaggedSymbol
              )
              SERVICE_HEALTH_ALERT = T.let(
                :"service_health.alert",
                OpenAI::Admin::Organization::Health::HealthAlert::Object::TaggedSymbol
              )

              sig {
                override.returns(T::Array[OpenAI::Admin::Organization::Health::HealthAlert::Object::TaggedSymbol])
              }
              def self.values
              end
            end

            module Type
              extend OpenAI::Internal::Type::Enum

              TaggedSymbol = T.type_alias { T.all(Symbol, OpenAI::Admin::Organization::Health::HealthAlert::Type) }
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              TRIGGERED = T.let(:triggered, OpenAI::Admin::Organization::Health::HealthAlert::Type::TaggedSymbol)
              RESOLVED = T.let(:resolved, OpenAI::Admin::Organization::Health::HealthAlert::Type::TaggedSymbol)

              sig { override.returns(T::Array[OpenAI::Admin::Organization::Health::HealthAlert::Type::TaggedSymbol]) }
              def self.values
              end
            end

            class Window < OpenAI::Internal::Type::BaseModel
              OrHash = T.type_alias do
                T.any(
                  OpenAI::Admin::Organization::Health::HealthAlert::Window,
                  OpenAI::Internal::AnyHash
                )
              end

              # Exclusive window end, in Unix seconds.
              sig { returns(Integer) }
              attr_accessor :ended_at

              # Inclusive window start, in Unix seconds.
              sig { returns(Integer) }
              attr_accessor :started_at

              sig do
                params(

                  ended_at: Integer,

                  started_at: Integer
                )
                  .returns(T.attached_class)
              end
              def self.new(

                # Exclusive window end, in Unix seconds.
                ended_at:,

                # Inclusive window start, in Unix seconds.

                started_at:
              )
              end

              sig do
                override.returns(
                  {ended_at: Integer, started_at: Integer}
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
end
