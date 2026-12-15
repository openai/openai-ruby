# frozen_string_literal: true

module OpenAI
  module Models
    module Beta
      module Agents
        # @see OpenAI::Resources::Beta::Agents::Sessions#update
        class SessionUpdateParams < OpenAI::Internal::Type::BaseModel
          extend OpenAI::Internal::Type::RequestParameters::Converter
          include OpenAI::Internal::Type::RequestParameters

          # @!attribute session_id
          #
          #   @return [String]
          required :session_id, String

          # @!attribute access_programs
          #   Cyber program for subsequent turns. Send null to restore the model default.
          #
          #   @return [OpenAI::Models::Beta::Agents::SessionUpdateParams::AccessPrograms, nil]
          optional(
            :access_programs,
            -> {
              OpenAI::Beta::Agents::SessionUpdateParams::AccessPrograms
            },
            nil?: true
          )

          # @!attribute agent
          #   Agent settings to update on this session. Omitted fields stay unchanged.
          #
          #   @return [OpenAI::Models::Beta::Agents::SessionUpdateParams::Agent, nil]
          optional :agent, -> { OpenAI::Beta::Agents::SessionUpdateParams::Agent }

          # @!attribute expires_after
          #   Inactivity timeout. Send null to disable expiration. If session expiration is
          #   unavailable, omit this field. Even null is rejected.
          #
          #   @return [OpenAI::Models::Beta::AgentSessionExpirationParam, nil]
          optional :expires_after, -> { OpenAI::Beta::AgentSessionExpirationParam }, nil?: true

          # @!attribute metadata
          #   Replaces all metadata. Omit to leave unchanged, or pass null or {} to clear it.
          #   Up to 16 string key-value pairs, with keys up to 64 and values up to 512
          #   characters.
          #
          #   @return [Hash{Symbol=>String}, nil]
          optional :metadata, OpenAI::Internal::Type::HashOf[String], nil?: true

          # @!attribute prompt_cache_options
          #   Default prompt cache lifetime for future turns. Send null to clear the session
          #   default.
          #
          #   @return [OpenAI::Models::Beta::Agents::SessionUpdateParams::PromptCacheOptions, nil]
          optional(
            :prompt_cache_options,
            -> { OpenAI::Beta::Agents::SessionUpdateParams::PromptCacheOptions },
            nil?: true
          )

          # @!attribute review
          #   Default action review for new root turns. Existing turns and their subagents
          #   keep their review mode.
          #
          #   @return [Symbol, OpenAI::Models::Beta::Agents::SessionUpdateParams::Review, nil]
          optional :review, enum: -> { OpenAI::Beta::Agents::SessionUpdateParams::Review }

          # @!attribute spend_control
          #   Omit to retain the limit; null or a null limit removes it without resetting
          #   spend.
          #
          #   @return [OpenAI::Models::Beta::Agents::SessionUpdateParams::SpendControl, nil]
          optional(
            :spend_control,
            -> {
              OpenAI::Beta::Agents::SessionUpdateParams::SpendControl
            },
            nil?: true
          )

          # @!attribute vault_ids
          #   Replaces the session's referenced vaults. Omit to retain them; null or [] clears
          #   them.
          #
          #   @return [Array<String>, nil]
          optional :vault_ids, OpenAI::Internal::Type::ArrayOf[String], nil?: true

          # @!method initialize(session_id:, access_programs: nil, agent: nil, expires_after: nil, metadata: nil, prompt_cache_options: nil, review: nil, spend_control: nil, vault_ids: nil, request_options: {})
          #   @param session_id [String]
          #
          #   @param access_programs [OpenAI::Models::Beta::Agents::SessionUpdateParams::AccessPrograms, nil]
          #     Cyber program for subsequent turns. Send null to restore the model default.
          #
          #   @param agent [OpenAI::Models::Beta::Agents::SessionUpdateParams::Agent]
          #     Agent settings to update on this session. Omitted fields stay unchanged.
          #
          #   @param expires_after [OpenAI::Models::Beta::AgentSessionExpirationParam, nil]
          #     Inactivity timeout. Send null to disable expiration. If session expiration is
          #     unavailable, omit this field. Even null is rejected.
          #
          #   @param metadata [Hash{Symbol=>String}, nil]
          #     Replaces all metadata. Omit to leave unchanged, or pass null or {} to clear it.
          #     Up to 16 string key-value pairs, with keys up to 64 and values up to 512
          #     characters.
          #
          #   @param prompt_cache_options [OpenAI::Models::Beta::Agents::SessionUpdateParams::PromptCacheOptions, nil]
          #     Default prompt cache lifetime for future turns. Send null to clear the session
          #     default.
          #
          #   @param review [Symbol, OpenAI::Models::Beta::Agents::SessionUpdateParams::Review]
          #     Default action review for new root turns. Existing turns and their subagents
          #     keep their review mode.
          #
          #   @param spend_control [OpenAI::Models::Beta::Agents::SessionUpdateParams::SpendControl, nil]
          #     Omit to retain the limit; null or a null limit removes it without resetting
          #     spend.
          #
          #   @param vault_ids [Array<String>, nil]
          #     Replaces the session's referenced vaults. Omit to retain them; null or [] clears
          #     them.
          #
          #   @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}]

          class AccessPrograms < OpenAI::Internal::Type::BaseModel
            # @!attribute cyber
            #   Cyber access program for subsequent turns. Omit to keep the current selection or
            #   send null to restore the model default.
            #
            #   @return [Symbol, OpenAI::Models::Beta::Agents::SessionUpdateParams::AccessPrograms::Cyber, nil]
            optional(
              :cyber,
              enum: -> {
                OpenAI::Beta::Agents::SessionUpdateParams::AccessPrograms::Cyber
              },
              nil?: true
            )

            # @!method initialize(cyber: nil)
            #   Cyber program for subsequent turns. Send null to restore the model default.
            #
            #   @param cyber [Symbol, OpenAI::Models::Beta::Agents::SessionUpdateParams::AccessPrograms::Cyber, nil]
            #     Cyber access program for subsequent turns. Omit to keep the current selection or
            #     send null to restore the model default.

            # Cyber access program for subsequent turns. Omit to keep the current selection or
            # send null to restore the model default.
            #
            # @see OpenAI::Models::Beta::Agents::SessionUpdateParams::AccessPrograms#cyber
            module Cyber
              extend OpenAI::Internal::Type::Enum

              STANDARD = :standard
              DAYBREAK_BLUE = :daybreak_blue
              DAYBREAK_RED = :daybreak_red

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          class Agent < OpenAI::Internal::Type::BaseModel
            # @!attribute model
            #   The model for subsequent turns. Omit to keep the current model.
            #
            #   @return [String, nil]
            optional :model, String

            # @!attribute reasoning
            #   Reasoning settings to update. Omit to keep the current effort.
            #
            #   @return [OpenAI::Models::Beta::Agents::SessionUpdateParams::Agent::Reasoning, nil]
            optional :reasoning, -> { OpenAI::Beta::Agents::SessionUpdateParams::Agent::Reasoning }

            # @!attribute service_tier
            #   Omit to keep the current tier. Null resets it to auto.
            #
            #   @return [Symbol, OpenAI::Models::Beta::Agents::SessionUpdateParams::Agent::ServiceTier, nil]
            optional(
              :service_tier,
              enum: -> { OpenAI::Beta::Agents::SessionUpdateParams::Agent::ServiceTier },
              nil?: true
            )

            # @!attribute tools
            #   Replaces the session tools. Functions and MCP servers change on the next model
            #   call. Built-in tools change by the next turn. Omit to keep the current tools, or
            #   pass null or an empty array to clear them.
            #
            #   @return [Array<OpenAI::Models::Beta::AgentToolParam::Function, OpenAI::Models::Beta::AgentToolParam::ToolSearch, OpenAI::Models::Beta::AgentToolParam::ProgrammaticToolCalling, OpenAI::Models::Beta::AgentToolParam::Mcp, OpenAI::Models::Beta::AgentToolParam::WebSearch, OpenAI::Models::Beta::AgentToolParam::ComputerUse, OpenAI::Models::Beta::AgentToolParam::Automations, OpenAI::Models::Beta::AgentToolParam::Memory, OpenAI::Models::Beta::AgentToolParam::History>, nil]
            optional(
              :tools,
              -> {
                OpenAI::Internal::Type::ArrayOf[union: OpenAI::Beta::AgentToolParam]
              },
              nil?: true
            )

            # @!method initialize(model: nil, reasoning: nil, service_tier: nil, tools: nil)
            #   Agent settings to update on this session. Omitted fields stay unchanged.
            #
            #   @param model [String]
            #     The model for subsequent turns. Omit to keep the current model.
            #
            #   @param reasoning [OpenAI::Models::Beta::Agents::SessionUpdateParams::Agent::Reasoning]
            #     Reasoning settings to update. Omit to keep the current effort.
            #
            #   @param service_tier [Symbol, OpenAI::Models::Beta::Agents::SessionUpdateParams::Agent::ServiceTier, nil]
            #     Omit to keep the current tier. Null resets it to auto.
            #
            #   @param tools [Array<OpenAI::Models::Beta::AgentToolParam::Function, OpenAI::Models::Beta::AgentToolParam::ToolSearch, OpenAI::Models::Beta::AgentToolParam::ProgrammaticToolCalling, OpenAI::Models::Beta::AgentToolParam::Mcp, OpenAI::Models::Beta::AgentToolParam::WebSearch, OpenAI::Models::Beta::AgentToolParam::ComputerUse, OpenAI::Models::Beta::AgentToolParam::Automations, OpenAI::Models::Beta::AgentToolParam::Memory, OpenAI::Models::Beta::AgentToolParam::History>, nil]
            #     Replaces the session tools. Functions and MCP servers change on the next model
            #     call. Built-in tools change by the next turn. Omit to keep the current tools, or
            #     pass null or an empty array to clear them.

            # @see OpenAI::Models::Beta::Agents::SessionUpdateParams::Agent#reasoning
            class Reasoning < OpenAI::Internal::Type::BaseModel
              # @!attribute effort
              #   Omit to keep the current effort. Null selects the model's default effort.
              #
              #   @return [Symbol, OpenAI::Models::Beta::Agents::SessionUpdateParams::Agent::Reasoning::Effort, nil]
              optional(
                :effort,
                enum: -> { OpenAI::Beta::Agents::SessionUpdateParams::Agent::Reasoning::Effort },
                nil?: true
              )

              # @!method initialize(effort: nil)
              #   Reasoning settings to update. Omit to keep the current effort.
              #
              #   @param effort [Symbol, OpenAI::Models::Beta::Agents::SessionUpdateParams::Agent::Reasoning::Effort, nil]
              #     Omit to keep the current effort. Null selects the model's default effort.

              # Omit to keep the current effort. Null selects the model's default effort.
              #
              # @see OpenAI::Models::Beta::Agents::SessionUpdateParams::Agent::Reasoning#effort
              module Effort
                extend OpenAI::Internal::Type::Enum

                NONE = :none
                MINIMAL = :minimal
                LOW = :low
                MEDIUM = :medium
                HIGH = :high
                XHIGH = :xhigh
                MAX = :max
                PERSISTENT = :persistent

                # @!method self.values
                #   @return [Array<Symbol>]
              end
            end

            # Omit to keep the current tier. Null resets it to auto.
            #
            # @see OpenAI::Models::Beta::Agents::SessionUpdateParams::Agent#service_tier
            module ServiceTier
              extend OpenAI::Internal::Type::Enum

              # Selects the service tier automatically.
              AUTO = :auto

              # Uses the default service tier.
              DEFAULT = :default

              # Uses the flex service tier.
              FLEX = :flex

              # Uses the priority service tier.
              PRIORITY = :priority

              # Uses the fast service tier.
              FAST = :fast

              # Uses the ultrafast service tier.
              ULTRAFAST = :ultrafast

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          class PromptCacheOptions < OpenAI::Internal::Type::BaseModel
            # @!attribute ttl
            #   Minimum lifetime for new prompt cache entries. Defaults to 30 minutes.
            #
            #   @return [Symbol, OpenAI::Models::Beta::Agents::SessionUpdateParams::PromptCacheOptions::Ttl, nil]
            optional :ttl, enum: -> { OpenAI::Beta::Agents::SessionUpdateParams::PromptCacheOptions::Ttl }

            # @!method initialize(ttl: nil)
            #   Default prompt cache lifetime for future turns. Send null to clear the session
            #   default.
            #
            #   @param ttl [Symbol, OpenAI::Models::Beta::Agents::SessionUpdateParams::PromptCacheOptions::Ttl]
            #     Minimum lifetime for new prompt cache entries. Defaults to 30 minutes.

            # Minimum lifetime for new prompt cache entries. Defaults to 30 minutes.
            #
            # @see OpenAI::Models::Beta::Agents::SessionUpdateParams::PromptCacheOptions#ttl
            module Ttl
              extend OpenAI::Internal::Type::Enum

              TTL_30M = :"30m"
              TTL_12H = :"12h"

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          # Default action review for new root turns. Existing turns and their subagents
          # keep their review mode.
          module Review
            extend OpenAI::Internal::Type::Enum

            # Keep the existing execution behavior without automatic action review.
            NONE = :none

            # Review eligible actions automatically. Deny manual approval fallbacks.
            AUTO_REVIEW = :auto_review

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          class SpendControl < OpenAI::Internal::Type::BaseModel
            # @!attribute limit
            #   Positive USD cents, or null to remove the limit.
            #
            #   @return [Integer, nil]
            required :limit, Integer, nil?: true

            # @!method initialize(limit:)
            #   Omit to retain the limit; null or a null limit removes it without resetting
            #   spend.
            #
            #   @param limit [Integer, nil]
            #     Positive USD cents, or null to remove the limit.
          end
        end
      end
    end
  end
end
