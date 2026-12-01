# typed: strong

module OpenAI
  module Models

    module Admin

      module Organization

        HealthAlertRule = Health::HealthAlertRule

        module Health

          class HealthAlertRule < OpenAI::Internal::Type::BaseModel

            OrHash = T.type_alias do
              T.any(
                OpenAI::Admin::Organization::Health::HealthAlertRule,
                OpenAI::Internal::AnyHash
              )
            end

            sig { returns(String) }
            attr_accessor :id

            sig { returns(OpenAI::Admin::Organization::Health::HealthAlertRule::Condition::Variants) }
            attr_accessor :condition

            sig { returns(Integer) }
            attr_accessor :created_at

            sig { returns(T::Boolean) }
            attr_accessor :enabled

            sig { returns(OpenAI::Admin::Organization::Health::HealthAlertRule::Filters) }
            attr_reader :filters

            sig { params(filters: OpenAI::Admin::Organization::Health::HealthAlertRule::Filters::OrHash).void }
            attr_writer :filters

            sig { returns(String) }
            attr_accessor :name

            sig { returns(OpenAI::Admin::Organization::Health::HealthAlertRule::Notifications) }
            attr_reader :notifications

            sig {
              params(notifications: OpenAI::Admin::Organization::Health::HealthAlertRule::Notifications::OrHash).void
            }
            attr_writer :notifications

            sig { returns(Symbol) }
            attr_accessor :object

            sig { returns(String) }
            attr_accessor :organization_id

            sig { returns(Integer) }
            attr_accessor :updated_at

            sig { returns(Integer) }
            attr_accessor :version

            sig do
              params(

                id: String,

                condition: T.any(
                  OpenAI::Admin::Organization::Health::HealthAlertRule::Condition::ErrorRate::OrHash,
                  OpenAI::Admin::Organization::Health::HealthAlertRule::Condition::PromptCacheHitRate::OrHash,
                  OpenAI::Admin::Organization::Health::HealthAlertRule::Condition::RateLimitUtilization::OrHash,
                  OpenAI::Admin::Organization::Health::HealthAlertRule::Condition::ServiceTierFallbackRate::OrHash
                ),

                created_at: Integer,

                enabled: T::Boolean,

                filters: OpenAI::Admin::Organization::Health::HealthAlertRule::Filters::OrHash,

                name: String,

                notifications: OpenAI::Admin::Organization::Health::HealthAlertRule::Notifications::OrHash,

                organization_id: String,

                updated_at: Integer,

                version: Integer,

                object: Symbol
              )
                .returns(T.attached_class)
            end
            def self.new(

              id:,

              condition:,

              created_at:,

              enabled:,

              filters:,

              name:,

              notifications:,

              organization_id:,

              updated_at:,

              version:,

              object: :"health.alert_rule"
            )
            end

            sig do
              override.returns(
                {
                  id: String,
                  condition: OpenAI::Admin::Organization::Health::HealthAlertRule::Condition::Variants,
                  created_at: Integer,
                  enabled: T::Boolean,
                  filters: OpenAI::Admin::Organization::Health::HealthAlertRule::Filters,
                  name: String,
                  notifications: OpenAI::Admin::Organization::Health::HealthAlertRule::Notifications,
                  object: Symbol,
                  organization_id: String,
                  updated_at: Integer,
                  version: Integer
                }
              )
            end
            def to_hash
            end

            module Condition
              extend OpenAI::Internal::Type::Union

              Variants = T.type_alias {
                T.any(
                  OpenAI::Admin::Organization::Health::HealthAlertRule::Condition::ErrorRate,
                  OpenAI::Admin::Organization::Health::HealthAlertRule::Condition::PromptCacheHitRate,
                  OpenAI::Admin::Organization::Health::HealthAlertRule::Condition::RateLimitUtilization,
                  OpenAI::Admin::Organization::Health::HealthAlertRule::Condition::ServiceTierFallbackRate
                )
              }

              class ErrorRate < OpenAI::Internal::Type::BaseModel
                OrHash = T.type_alias do
                  T.any(
                    OpenAI::Admin::Organization::Health::HealthAlertRule::Condition::ErrorRate,
                    OpenAI::Internal::AnyHash
                  )
                end

                sig {
                  returns(
                    OpenAI::Admin::Organization::Health::HealthAlertRule::Condition::ErrorRate::StatusClass::TaggedSymbol
                  )
                }
                attr_accessor :status_class

                sig { returns(T.nilable(T::Array[Integer])) }
                attr_accessor :status_codes

                sig { returns(Float) }
                attr_accessor :threshold

                sig { returns(Symbol) }
                attr_accessor :type

                sig { returns(Integer) }
                attr_accessor :window_seconds

                sig do
                  params(

                    status_class: OpenAI::Admin::Organization::Health::HealthAlertRule::Condition::ErrorRate::StatusClass::OrSymbol,

                    status_codes: T.nilable(T::Array[Integer]),

                    threshold: Float,

                    window_seconds: Integer,

                    type: Symbol
                  )
                    .returns(T.attached_class)
                end
                def self.new(

                  status_class:,

                  status_codes:,

                  threshold:,

                  window_seconds:,

                  type: :error_rate
                )
                end

                sig do
                  override.returns(
                    {
                      status_class: OpenAI::Admin::Organization::Health::HealthAlertRule::Condition::ErrorRate::StatusClass::TaggedSymbol,
                      status_codes: T.nilable(T::Array[Integer]),
                      threshold: Float,
                      type: Symbol,
                      window_seconds: Integer
                    }
                  )
                end
                def to_hash
                end

                module StatusClass
                  extend OpenAI::Internal::Type::Enum

                  TaggedSymbol = T.type_alias {
                    T.all(
                      Symbol,
                      OpenAI::Admin::Organization::Health::HealthAlertRule::Condition::ErrorRate::StatusClass
                    )
                  }
                  OrSymbol = T.type_alias { T.any(Symbol, String) }

                  ALL = T.let(
                    :all,
                    OpenAI::Admin::Organization::Health::HealthAlertRule::Condition::ErrorRate::StatusClass::TaggedSymbol
                  )
                  STATUS_CLASS_4XX = T.let(
                    :"4xx",
                    OpenAI::Admin::Organization::Health::HealthAlertRule::Condition::ErrorRate::StatusClass::TaggedSymbol
                  )
                  STATUS_CLASS_5XX = T.let(
                    :"5xx",
                    OpenAI::Admin::Organization::Health::HealthAlertRule::Condition::ErrorRate::StatusClass::TaggedSymbol
                  )

                  sig {
                    override.returns(
                      T::Array[
                        OpenAI::Admin::Organization::Health::HealthAlertRule::Condition::ErrorRate::StatusClass::TaggedSymbol
                      ]
                    )
                  }
                  def self.values
                  end
                end
              end

              class PromptCacheHitRate < OpenAI::Internal::Type::BaseModel
                OrHash = T.type_alias do
                  T.any(
                    OpenAI::Admin::Organization::Health::HealthAlertRule::Condition::PromptCacheHitRate,
                    OpenAI::Internal::AnyHash
                  )
                end

                sig { returns(Float) }
                attr_accessor :threshold

                sig { returns(Symbol) }
                attr_accessor :type

                sig do
                  params(

                    threshold: Float,

                    type: Symbol
                  )
                    .returns(T.attached_class)
                end
                def self.new(

                  threshold:,

                  type: :prompt_cache_hit_rate
                )
                end

                sig do
                  override.returns(
                    {threshold: Float, type: Symbol}
                  )
                end
                def to_hash
                end

              end

              class RateLimitUtilization < OpenAI::Internal::Type::BaseModel
                OrHash = T.type_alias do
                  T.any(
                    OpenAI::Admin::Organization::Health::HealthAlertRule::Condition::RateLimitUtilization,
                    OpenAI::Internal::AnyHash
                  )
                end

                sig { returns(Integer) }
                attr_accessor :consecutive_minutes

                sig {
                  returns(
                    OpenAI::Admin::Organization::Health::HealthAlertRule::Condition::RateLimitUtilization::Metric::TaggedSymbol
                  )
                }
                attr_accessor :metric

                sig { returns(Float) }
                attr_accessor :threshold

                sig { returns(Symbol) }
                attr_accessor :type

                sig do
                  params(

                    consecutive_minutes: Integer,

                    metric: OpenAI::Admin::Organization::Health::HealthAlertRule::Condition::RateLimitUtilization::Metric::OrSymbol,

                    threshold: Float,

                    type: Symbol
                  )
                    .returns(T.attached_class)
                end
                def self.new(

                  consecutive_minutes:,

                  metric:,

                  threshold:,

                  type: :rate_limit_utilization
                )
                end

                sig do
                  override.returns(
                    {
                      consecutive_minutes: Integer,
                      metric: OpenAI::Admin::Organization::Health::HealthAlertRule::Condition::RateLimitUtilization::Metric::TaggedSymbol,
                      threshold: Float,
                      type: Symbol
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
                      OpenAI::Admin::Organization::Health::HealthAlertRule::Condition::RateLimitUtilization::Metric
                    )
                  }
                  OrSymbol = T.type_alias { T.any(Symbol, String) }

                  RPM = T.let(
                    :rpm,
                    OpenAI::Admin::Organization::Health::HealthAlertRule::Condition::RateLimitUtilization::Metric::TaggedSymbol
                  )
                  TPM = T.let(
                    :tpm,
                    OpenAI::Admin::Organization::Health::HealthAlertRule::Condition::RateLimitUtilization::Metric::TaggedSymbol
                  )

                  sig {
                    override.returns(
                      T::Array[
                        OpenAI::Admin::Organization::Health::HealthAlertRule::Condition::RateLimitUtilization::Metric::TaggedSymbol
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
                    OpenAI::Admin::Organization::Health::HealthAlertRule::Condition::ServiceTierFallbackRate,
                    OpenAI::Internal::AnyHash
                  )
                end

                sig {
                  returns(
                    OpenAI::Admin::Organization::Health::HealthAlertRule::Condition::ServiceTierFallbackRate::SourceTier::TaggedSymbol
                  )
                }
                attr_accessor :source_tier

                sig { returns(Float) }
                attr_accessor :threshold

                sig { returns(Symbol) }
                attr_accessor :type

                sig do
                  params(

                    source_tier: OpenAI::Admin::Organization::Health::HealthAlertRule::Condition::ServiceTierFallbackRate::SourceTier::OrSymbol,

                    threshold: Float,

                    type: Symbol
                  )
                    .returns(T.attached_class)
                end
                def self.new(

                  source_tier:,

                  threshold:,

                  type: :service_tier_fallback_rate
                )
                end

                sig do
                  override.returns(
                    {
                      source_tier: OpenAI::Admin::Organization::Health::HealthAlertRule::Condition::ServiceTierFallbackRate::SourceTier::TaggedSymbol,
                      threshold: Float,
                      type: Symbol
                    }
                  )
                end
                def to_hash
                end

                module SourceTier
                  extend OpenAI::Internal::Type::Enum

                  TaggedSymbol = T.type_alias {
                    T.all(
                      Symbol,
                      OpenAI::Admin::Organization::Health::HealthAlertRule::Condition::ServiceTierFallbackRate::SourceTier
                    )
                  }
                  OrSymbol = T.type_alias { T.any(Symbol, String) }

                  FAST = T.let(
                    :fast,
                    OpenAI::Admin::Organization::Health::HealthAlertRule::Condition::ServiceTierFallbackRate::SourceTier::TaggedSymbol
                  )

                  sig {
                    override.returns(
                      T::Array[
                        OpenAI::Admin::Organization::Health::HealthAlertRule::Condition::ServiceTierFallbackRate::SourceTier::TaggedSymbol
                      ]
                    )
                  }
                  def self.values
                  end
                end
              end

              sig {
                override.returns(T::Array[OpenAI::Admin::Organization::Health::HealthAlertRule::Condition::Variants])
              }
              def self.variants
              end

            end

            class Filters < OpenAI::Internal::Type::BaseModel
              OrHash = T.type_alias do
                T.any(
                  OpenAI::Admin::Organization::Health::HealthAlertRule::Filters,
                  OpenAI::Internal::AnyHash
                )
              end

              sig { returns(T::Array[String]) }
              attr_accessor :models

              sig { returns(T::Array[String]) }
              attr_accessor :observability_tags

              sig { returns(T::Array[String]) }
              attr_accessor :project_ids

              sig {
                returns(
                  T::Array[OpenAI::Admin::Organization::Health::HealthAlertRule::Filters::ServiceTier::TaggedSymbol]
                )
              }
              attr_accessor :service_tiers

              sig do
                params(

                  models: T::Array[String],

                  observability_tags: T::Array[String],

                  project_ids: T::Array[String],

                  service_tiers: T::Array[
                    OpenAI::Admin::Organization::Health::HealthAlertRule::Filters::ServiceTier::OrSymbol
                  ]
                )
                  .returns(T.attached_class)
              end
              def self.new(

                models:,

                observability_tags:,

                project_ids:,

                service_tiers:
              )
              end

              sig do
                override.returns(
                  {
                    models: T::Array[String],
                    observability_tags: T::Array[String],
                    project_ids: T::Array[String],
                    service_tiers: T::Array[
                      OpenAI::Admin::Organization::Health::HealthAlertRule::Filters::ServiceTier::TaggedSymbol
                    ]
                  }
                )
              end
              def to_hash
              end

              module ServiceTier
                extend OpenAI::Internal::Type::Enum

                TaggedSymbol = T.type_alias {
                  T.all(Symbol, OpenAI::Admin::Organization::Health::HealthAlertRule::Filters::ServiceTier)
                }
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                DEFAULT = T.let(
                  :default,
                  OpenAI::Admin::Organization::Health::HealthAlertRule::Filters::ServiceTier::TaggedSymbol
                )
                PRIORITY = T.let(
                  :priority,
                  OpenAI::Admin::Organization::Health::HealthAlertRule::Filters::ServiceTier::TaggedSymbol
                )
                FLEX = T.let(
                  :flex,
                  OpenAI::Admin::Organization::Health::HealthAlertRule::Filters::ServiceTier::TaggedSymbol
                )
                SCALE = T.let(
                  :scale,
                  OpenAI::Admin::Organization::Health::HealthAlertRule::Filters::ServiceTier::TaggedSymbol
                )

                sig {
                  override.returns(
                    T::Array[OpenAI::Admin::Organization::Health::HealthAlertRule::Filters::ServiceTier::TaggedSymbol]
                  )
                }
                def self.values
                end
              end
            end

            class Notifications < OpenAI::Internal::Type::BaseModel
              OrHash = T.type_alias do
                T.any(
                  OpenAI::Admin::Organization::Health::HealthAlertRule::Notifications,
                  OpenAI::Internal::AnyHash
                )
              end

              sig { returns(OpenAI::Admin::Organization::Health::HealthAlertRule::Notifications::Email) }
              attr_reader :email

              sig {
                params(email: OpenAI::Admin::Organization::Health::HealthAlertRule::Notifications::Email::OrHash).void
              }
              attr_writer :email

              sig { returns(OpenAI::Admin::Organization::Health::HealthAlertRule::Notifications::Webhook) }
              attr_reader :webhook

              sig {
                params(webhook: OpenAI::Admin::Organization::Health::HealthAlertRule::Notifications::Webhook::OrHash)
                  .void
              }
              attr_writer :webhook

              sig do
                params(

                  email: OpenAI::Admin::Organization::Health::HealthAlertRule::Notifications::Email::OrHash,

                  webhook: OpenAI::Admin::Organization::Health::HealthAlertRule::Notifications::Webhook::OrHash
                )
                  .returns(T.attached_class)
              end
              def self.new(

                email:,

                webhook:
              )
              end

              sig do
                override.returns(
                  {
                    email: OpenAI::Admin::Organization::Health::HealthAlertRule::Notifications::Email,
                    webhook: OpenAI::Admin::Organization::Health::HealthAlertRule::Notifications::Webhook
                  }
                )
              end
              def to_hash
              end

              class Email < OpenAI::Internal::Type::BaseModel
                OrHash = T.type_alias do
                  T.any(
                    OpenAI::Admin::Organization::Health::HealthAlertRule::Notifications::Email,
                    OpenAI::Internal::AnyHash
                  )
                end

                sig { returns(T::Array[String]) }
                attr_accessor :addresses

                sig { returns(T::Boolean) }
                attr_accessor :enabled

                sig { returns(T::Boolean) }
                attr_accessor :org_owners

                sig { returns(T::Boolean) }
                attr_accessor :project_owners

                sig do
                  params(

                    addresses: T::Array[String],

                    enabled: T::Boolean,

                    org_owners: T::Boolean,

                    project_owners: T::Boolean
                  )
                    .returns(T.attached_class)
                end
                def self.new(

                  addresses:,

                  enabled:,

                  org_owners:,

                  project_owners:
                )
                end

                sig do
                  override.returns(
                    {
                      addresses: T::Array[String],
                      enabled: T::Boolean,
                      org_owners: T::Boolean,
                      project_owners: T::Boolean
                    }
                  )
                end
                def to_hash
                end

              end

              class Webhook < OpenAI::Internal::Type::BaseModel
                OrHash = T.type_alias do
                  T.any(
                    OpenAI::Admin::Organization::Health::HealthAlertRule::Notifications::Webhook,
                    OpenAI::Internal::AnyHash
                  )
                end

                sig { returns(T::Boolean) }
                attr_accessor :enabled

                sig do
                  params(

                    enabled: T::Boolean
                  )
                    .returns(T.attached_class)
                end
                def self.new(

                  enabled:
                )
                end

                sig do
                  override.returns(
                    {enabled: T::Boolean}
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
end
