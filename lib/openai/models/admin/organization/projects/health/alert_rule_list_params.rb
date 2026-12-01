# frozen_string_literal: true

module OpenAI
  module Models
    module Admin
      module Organization
        module Projects
          module Health
            # @see OpenAI::Resources::Admin::Organization::Projects::Health::AlertRules#list
            class AlertRuleListParams < OpenAI::Internal::Type::BaseModel
              extend OpenAI::Internal::Type::RequestParameters::Converter
              include OpenAI::Internal::Type::RequestParameters

              # @!attribute project_id
              #
              #   @return [String]
              required :project_id, String

              # @!attribute enabled
              #
              #   @return [Boolean, nil]
              optional :enabled, OpenAI::Internal::Type::Boolean

              # @!attribute limit
              #
              #   @return [Integer, nil]
              optional :limit, Integer

              # @!attribute page
              #
              #   @return [String, nil]
              optional :page, String

              # @!attribute type
              #
              #   @return [Symbol, OpenAI::Models::Admin::Organization::Projects::Health::AlertRuleListParams::Type, nil]
              optional :type, enum: -> { OpenAI::Admin::Organization::Projects::Health::AlertRuleListParams::Type }

              # @!method initialize(project_id:, enabled: nil, limit: nil, page: nil, type: nil, request_options: {})
              #   @param project_id [String]
              #   @param enabled [Boolean]
              #   @param limit [Integer]
              #   @param page [String]
              #   @param type [Symbol, OpenAI::Models::Admin::Organization::Projects::Health::AlertRuleListParams::Type]
              #   @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}]

              module Type
                extend OpenAI::Internal::Type::Enum

                ERROR_RATE = :error_rate
                PROMPT_CACHE_HIT_RATE = :prompt_cache_hit_rate
                RATE_LIMIT_UTILIZATION = :rate_limit_utilization
                SERVICE_TIER_FALLBACK_RATE = :service_tier_fallback_rate

                # @!method self.values
                #   @return [Array<Symbol>]
              end
            end
          end
        end
      end
    end
  end
end
