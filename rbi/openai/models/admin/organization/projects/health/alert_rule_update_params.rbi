# typed: strong

module OpenAI
  module Models

    module Admin

      module Organization

        module Projects

          module Health

            class AlertRuleUpdateParams < OpenAI::Internal::Type::BaseModel

              extend OpenAI::Internal::Type::RequestParameters::Converter
              include OpenAI::Internal::Type::RequestParameters

              OrHash = T.type_alias do
                T.any(
                  OpenAI::Admin::Organization::Projects::Health::AlertRuleUpdateParams,
                  OpenAI::Internal::AnyHash
                )
              end

              sig { returns(String) }
              attr_accessor :project_id

              sig { returns(String) }
              attr_accessor :alert_rule_id

              sig { returns(Integer) }
              attr_accessor :expected_version

              # Update settings for the current condition type. To change the type, create a new
              # alert rule.
              sig {
                returns(
                  T.nilable(
                    T.any(
                      OpenAI::Admin::Organization::Projects::Health::AlertRuleUpdateParams::Condition::ErrorRate::OrHash,
                      OpenAI::Admin::Organization::Projects::Health::AlertRuleUpdateParams::Condition::PromptCacheHitRate::OrHash,
                      OpenAI::Admin::Organization::Projects::Health::AlertRuleUpdateParams::Condition::RateLimitUtilization::OrHash,
                      OpenAI::Admin::Organization::Projects::Health::AlertRuleUpdateParams::Condition::ServiceTierFallbackRate::OrHash
                    )
                  )
                )
              }
              attr_reader :condition

              sig {
                params(
                  condition: T.any(
                    OpenAI::Admin::Organization::Projects::Health::AlertRuleUpdateParams::Condition::ErrorRate::OrHash,
                    OpenAI::Admin::Organization::Projects::Health::AlertRuleUpdateParams::Condition::PromptCacheHitRate::OrHash,
                    OpenAI::Admin::Organization::Projects::Health::AlertRuleUpdateParams::Condition::RateLimitUtilization::OrHash,
                    OpenAI::Admin::Organization::Projects::Health::AlertRuleUpdateParams::Condition::ServiceTierFallbackRate::OrHash
                  )
                )
                  .void
              }
              attr_writer :condition

              sig { returns(T.nilable(T::Boolean)) }
              attr_reader :enabled

              sig { params(enabled: T::Boolean).void }
              attr_writer :enabled

              sig {
                returns(
                  T.nilable(OpenAI::Admin::Organization::Projects::Health::AlertRuleUpdateParams::Filters::OrHash)
                )
              }
              attr_reader :filters

              sig {
                params(filters: OpenAI::Admin::Organization::Projects::Health::AlertRuleUpdateParams::Filters::OrHash)
                  .void
              }
              attr_writer :filters

              sig { returns(T.nilable(String)) }
              attr_reader :name

              sig { params(name: String).void }
              attr_writer :name

              # Partially update notification settings. Omitted channels and fields retain their
              # current values. An empty object resets both channels to disabled.
              sig {
                returns(
                  T.nilable(OpenAI::Admin::Organization::Projects::Health::AlertRuleUpdateParams::Notifications::OrHash)
                )
              }
              attr_reader :notifications

              sig {
                params(
                  notifications: OpenAI::Admin::Organization::Projects::Health::AlertRuleUpdateParams::Notifications::OrHash
                )
                  .void
              }
              attr_writer :notifications

              sig do
                params(

                  project_id: String,

                  alert_rule_id: String,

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
                  .returns(T.attached_class)
              end
              def self.new(

                project_id:,

                alert_rule_id:,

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

              sig do
                override.returns(
                  {
                    project_id: String,
                    alert_rule_id: String,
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
                    request_options: OpenAI::RequestOptions
                  }
                )
              end
              def to_hash
              end

              # Update settings for the current condition type. To change the type, create a new
              # alert rule.
              module Condition
                extend OpenAI::Internal::Type::Union

                Variants = T.type_alias {
                  T.any(
                    OpenAI::Admin::Organization::Projects::Health::AlertRuleUpdateParams::Condition::ErrorRate,
                    OpenAI::Admin::Organization::Projects::Health::AlertRuleUpdateParams::Condition::PromptCacheHitRate,
                    OpenAI::Admin::Organization::Projects::Health::AlertRuleUpdateParams::Condition::RateLimitUtilization,
                    OpenAI::Admin::Organization::Projects::Health::AlertRuleUpdateParams::Condition::ServiceTierFallbackRate
                  )
                }

                class ErrorRate < OpenAI::Internal::Type::BaseModel
                  OrHash = T.type_alias do
                    T.any(
                      OpenAI::Admin::Organization::Projects::Health::AlertRuleUpdateParams::Condition::ErrorRate,
                      OpenAI::Internal::AnyHash
                    )
                  end

                  sig { returns(Float) }
                  attr_accessor :threshold

                  sig { returns(Symbol) }
                  attr_accessor :type

                  # Evaluation window in seconds. Must be 300, 900, or 1800 (5, 15, or 30 minutes).
                  sig { returns(Integer) }
                  attr_accessor :window_seconds

                  sig {
                    returns(
                      T.nilable(
                        OpenAI::Admin::Organization::Projects::Health::AlertRuleUpdateParams::Condition::ErrorRate::StatusClass::OrSymbol
                      )
                    )
                  }
                  attr_reader :status_class

                  sig {
                    params(
                      status_class: OpenAI::Admin::Organization::Projects::Health::AlertRuleUpdateParams::Condition::ErrorRate::StatusClass::OrSymbol
                    )
                      .void
                  }
                  attr_writer :status_class

                  sig { returns(T.nilable(T::Array[Integer])) }
                  attr_accessor :status_codes

                  sig do
                    params(

                      threshold: Float,

                      window_seconds: Integer,

                      status_class: OpenAI::Admin::Organization::Projects::Health::AlertRuleUpdateParams::Condition::ErrorRate::StatusClass::OrSymbol,

                      status_codes: T.nilable(T::Array[Integer]),

                      type: Symbol
                    )
                      .returns(T.attached_class)
                  end
                  def self.new(

                    threshold:,

                    # Evaluation window in seconds. Must be 300, 900, or 1800 (5, 15, or 30 minutes).
                    window_seconds:,

                    status_class: nil,

                    status_codes: nil,

                    type: :error_rate
                  )
                  end

                  sig do
                    override.returns(
                      {
                        threshold: Float,
                        type: Symbol,
                        window_seconds: Integer,
                        status_class: OpenAI::Admin::Organization::Projects::Health::AlertRuleUpdateParams::Condition::ErrorRate::StatusClass::OrSymbol,
                        status_codes: T.nilable(T::Array[Integer])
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
                        OpenAI::Admin::Organization::Projects::Health::AlertRuleUpdateParams::Condition::ErrorRate::StatusClass
                      )
                    }
                    OrSymbol = T.type_alias { T.any(Symbol, String) }

                    ALL = T.let(
                      :all,
                      OpenAI::Admin::Organization::Projects::Health::AlertRuleUpdateParams::Condition::ErrorRate::StatusClass::TaggedSymbol
                    )
                    STATUS_CLASS_4XX = T.let(
                      :"4xx",
                      OpenAI::Admin::Organization::Projects::Health::AlertRuleUpdateParams::Condition::ErrorRate::StatusClass::TaggedSymbol
                    )
                    STATUS_CLASS_5XX = T.let(
                      :"5xx",
                      OpenAI::Admin::Organization::Projects::Health::AlertRuleUpdateParams::Condition::ErrorRate::StatusClass::TaggedSymbol
                    )

                    sig {
                      override.returns(
                        T::Array[
                          OpenAI::Admin::Organization::Projects::Health::AlertRuleUpdateParams::Condition::ErrorRate::StatusClass::TaggedSymbol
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
                      OpenAI::Admin::Organization::Projects::Health::AlertRuleUpdateParams::Condition::PromptCacheHitRate,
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
                      OpenAI::Admin::Organization::Projects::Health::AlertRuleUpdateParams::Condition::RateLimitUtilization,
                      OpenAI::Internal::AnyHash
                    )
                  end

                  sig {
                    returns(
                      OpenAI::Admin::Organization::Projects::Health::AlertRuleUpdateParams::Condition::RateLimitUtilization::Metric::OrSymbol
                    )
                  }
                  attr_accessor :metric

                  sig { returns(Symbol) }
                  attr_accessor :type

                  sig { returns(T.nilable(Integer)) }
                  attr_accessor :consecutive_minutes

                  sig { returns(T.nilable(Float)) }
                  attr_accessor :threshold

                  sig do
                    params(

                      metric: OpenAI::Admin::Organization::Projects::Health::AlertRuleUpdateParams::Condition::RateLimitUtilization::Metric::OrSymbol,

                      consecutive_minutes: T.nilable(Integer),

                      threshold: T.nilable(Float),

                      type: Symbol
                    )
                      .returns(T.attached_class)
                  end
                  def self.new(

                    metric:,

                    consecutive_minutes: nil,

                    threshold: nil,

                    type: :rate_limit_utilization
                  )
                  end

                  sig do
                    override.returns(
                      {
                        metric: OpenAI::Admin::Organization::Projects::Health::AlertRuleUpdateParams::Condition::RateLimitUtilization::Metric::OrSymbol,
                        type: Symbol,
                        consecutive_minutes: T.nilable(Integer),
                        threshold: T.nilable(Float)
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
                        OpenAI::Admin::Organization::Projects::Health::AlertRuleUpdateParams::Condition::RateLimitUtilization::Metric
                      )
                    }
                    OrSymbol = T.type_alias { T.any(Symbol, String) }

                    RPM = T.let(
                      :rpm,
                      OpenAI::Admin::Organization::Projects::Health::AlertRuleUpdateParams::Condition::RateLimitUtilization::Metric::TaggedSymbol
                    )
                    TPM = T.let(
                      :tpm,
                      OpenAI::Admin::Organization::Projects::Health::AlertRuleUpdateParams::Condition::RateLimitUtilization::Metric::TaggedSymbol
                    )

                    sig {
                      override.returns(
                        T::Array[
                          OpenAI::Admin::Organization::Projects::Health::AlertRuleUpdateParams::Condition::RateLimitUtilization::Metric::TaggedSymbol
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
                      OpenAI::Admin::Organization::Projects::Health::AlertRuleUpdateParams::Condition::ServiceTierFallbackRate,
                      OpenAI::Internal::AnyHash
                    )
                  end

                  sig { returns(Float) }
                  attr_accessor :threshold

                  sig { returns(Symbol) }
                  attr_accessor :type

                  sig {
                    returns(
                      T.nilable(
                        OpenAI::Admin::Organization::Projects::Health::AlertRuleUpdateParams::Condition::ServiceTierFallbackRate::SourceTier::OrSymbol
                      )
                    )
                  }
                  attr_accessor :source_tier

                  sig do
                    params(

                      threshold: Float,

                      source_tier: T.nilable(
                        OpenAI::Admin::Organization::Projects::Health::AlertRuleUpdateParams::Condition::ServiceTierFallbackRate::SourceTier::OrSymbol
                      ),

                      type: Symbol
                    )
                      .returns(T.attached_class)
                  end
                  def self.new(

                    threshold:,

                    source_tier: nil,

                    type: :service_tier_fallback_rate
                  )
                  end

                  sig do
                    override.returns(
                      {
                        threshold: Float,
                        type: Symbol,
                        source_tier: T.nilable(
                          OpenAI::Admin::Organization::Projects::Health::AlertRuleUpdateParams::Condition::ServiceTierFallbackRate::SourceTier::OrSymbol
                        )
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
                        OpenAI::Admin::Organization::Projects::Health::AlertRuleUpdateParams::Condition::ServiceTierFallbackRate::SourceTier
                      )
                    }
                    OrSymbol = T.type_alias { T.any(Symbol, String) }

                    FAST = T.let(
                      :fast,
                      OpenAI::Admin::Organization::Projects::Health::AlertRuleUpdateParams::Condition::ServiceTierFallbackRate::SourceTier::TaggedSymbol
                    )

                    sig {
                      override.returns(
                        T::Array[
                          OpenAI::Admin::Organization::Projects::Health::AlertRuleUpdateParams::Condition::ServiceTierFallbackRate::SourceTier::TaggedSymbol
                        ]
                      )
                    }
                    def self.values
                    end
                  end
                end

                sig {
                  override.returns(
                    T::Array[OpenAI::Admin::Organization::Projects::Health::AlertRuleUpdateParams::Condition::Variants]
                  )
                }
                def self.variants
                end

              end

              class Filters < OpenAI::Internal::Type::BaseModel
                OrHash = T.type_alias do
                  T.any(
                    OpenAI::Admin::Organization::Projects::Health::AlertRuleUpdateParams::Filters,
                    OpenAI::Internal::AnyHash
                  )
                end

                sig { returns(T.nilable(T::Array[String])) }
                attr_accessor :models

                sig { returns(T.nilable(T::Array[String])) }
                attr_reader :observability_tags

                sig { params(observability_tags: T::Array[String]).void }
                attr_writer :observability_tags

                sig { returns(T.nilable(T::Array[String])) }
                attr_accessor :project_ids

                sig {
                  returns(
                    T.nilable(
                      T::Array[
                        OpenAI::Admin::Organization::Projects::Health::AlertRuleUpdateParams::Filters::ServiceTier::OrSymbol
                      ]
                    )
                  )
                }
                attr_accessor :service_tiers

                sig do
                  params(

                    models: T.nilable(T::Array[String]),

                    observability_tags: T::Array[String],

                    project_ids: T.nilable(T::Array[String]),

                    service_tiers: T.nilable(
                      T::Array[
                        OpenAI::Admin::Organization::Projects::Health::AlertRuleUpdateParams::Filters::ServiceTier::OrSymbol
                      ]
                    )
                  )
                    .returns(T.attached_class)
                end
                def self.new(

                  models: nil,

                  observability_tags: nil,

                  project_ids: nil,

                  service_tiers: nil
                )
                end

                sig do
                  override.returns(
                    {
                      models: T.nilable(T::Array[String]),
                      observability_tags: T::Array[String],
                      project_ids: T.nilable(T::Array[String]),
                      service_tiers: T.nilable(
                        T::Array[
                          OpenAI::Admin::Organization::Projects::Health::AlertRuleUpdateParams::Filters::ServiceTier::OrSymbol
                        ]
                      )
                    }
                  )
                end
                def to_hash
                end

                module ServiceTier
                  extend OpenAI::Internal::Type::Enum

                  TaggedSymbol = T.type_alias {
                    T.all(
                      Symbol,
                      OpenAI::Admin::Organization::Projects::Health::AlertRuleUpdateParams::Filters::ServiceTier
                    )
                  }
                  OrSymbol = T.type_alias { T.any(Symbol, String) }

                  DEFAULT = T.let(
                    :default,
                    OpenAI::Admin::Organization::Projects::Health::AlertRuleUpdateParams::Filters::ServiceTier::TaggedSymbol
                  )
                  PRIORITY = T.let(
                    :priority,
                    OpenAI::Admin::Organization::Projects::Health::AlertRuleUpdateParams::Filters::ServiceTier::TaggedSymbol
                  )
                  FLEX = T.let(
                    :flex,
                    OpenAI::Admin::Organization::Projects::Health::AlertRuleUpdateParams::Filters::ServiceTier::TaggedSymbol
                  )
                  SCALE = T.let(
                    :scale,
                    OpenAI::Admin::Organization::Projects::Health::AlertRuleUpdateParams::Filters::ServiceTier::TaggedSymbol
                  )

                  sig {
                    override.returns(
                      T::Array[
                        OpenAI::Admin::Organization::Projects::Health::AlertRuleUpdateParams::Filters::ServiceTier::TaggedSymbol
                      ]
                    )
                  }
                  def self.values
                  end
                end
              end

              class Notifications < OpenAI::Internal::Type::BaseModel
                OrHash = T.type_alias do
                  T.any(
                    OpenAI::Admin::Organization::Projects::Health::AlertRuleUpdateParams::Notifications,
                    OpenAI::Internal::AnyHash
                  )
                end

                sig {
                  returns(
                    T.nilable(
                      OpenAI::Admin::Organization::Projects::Health::AlertRuleUpdateParams::Notifications::Email::OrHash
                    )
                  )
                }
                attr_reader :email

                sig {
                  params(
                    email: OpenAI::Admin::Organization::Projects::Health::AlertRuleUpdateParams::Notifications::Email::OrHash
                  )
                    .void
                }
                attr_writer :email

                sig {
                  returns(
                    T.nilable(
                      OpenAI::Admin::Organization::Projects::Health::AlertRuleUpdateParams::Notifications::Webhook::OrHash
                    )
                  )
                }
                attr_reader :webhook

                sig {
                  params(
                    webhook: OpenAI::Admin::Organization::Projects::Health::AlertRuleUpdateParams::Notifications::Webhook::OrHash
                  )
                    .void
                }
                attr_writer :webhook

                # Partially update notification settings. Omitted channels and fields retain their
                # current values. An empty object resets both channels to disabled.
                sig do
                  params(

                    email: OpenAI::Admin::Organization::Projects::Health::AlertRuleUpdateParams::Notifications::Email::OrHash,

                    webhook: OpenAI::Admin::Organization::Projects::Health::AlertRuleUpdateParams::Notifications::Webhook::OrHash
                  )
                    .returns(T.attached_class)
                end
                def self.new(

                  email: nil,

                  webhook: nil
                )
                end

                sig do
                  override.returns(
                    {
                      email: OpenAI::Admin::Organization::Projects::Health::AlertRuleUpdateParams::Notifications::Email::OrHash,
                      webhook: OpenAI::Admin::Organization::Projects::Health::AlertRuleUpdateParams::Notifications::Webhook::OrHash
                    }
                  )
                end
                def to_hash
                end

                class Email < OpenAI::Internal::Type::BaseModel
                  OrHash = T.type_alias do
                    T.any(
                      OpenAI::Admin::Organization::Projects::Health::AlertRuleUpdateParams::Notifications::Email,
                      OpenAI::Internal::AnyHash
                    )
                  end

                  sig { returns(T.nilable(T::Array[String])) }
                  attr_reader :addresses

                  sig { params(addresses: T::Array[String]).void }
                  attr_writer :addresses

                  sig { returns(T.nilable(T::Boolean)) }
                  attr_reader :enabled

                  sig { params(enabled: T::Boolean).void }
                  attr_writer :enabled

                  sig { returns(T.nilable(T::Boolean)) }
                  attr_reader :org_owners

                  sig { params(org_owners: T::Boolean).void }
                  attr_writer :org_owners

                  sig { returns(T.nilable(T::Boolean)) }
                  attr_reader :project_owners

                  sig { params(project_owners: T::Boolean).void }
                  attr_writer :project_owners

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

                    addresses: nil,

                    enabled: nil,

                    org_owners: nil,

                    project_owners: nil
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
                      OpenAI::Admin::Organization::Projects::Health::AlertRuleUpdateParams::Notifications::Webhook,
                      OpenAI::Internal::AnyHash
                    )
                  end

                  sig { returns(T.nilable(T::Boolean)) }
                  attr_reader :enabled

                  sig { params(enabled: T::Boolean).void }
                  attr_writer :enabled

                  sig do
                    params(

                      enabled: T::Boolean
                    )
                      .returns(T.attached_class)
                  end
                  def self.new(

                    enabled: nil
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
end
