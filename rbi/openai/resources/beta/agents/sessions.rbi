# typed: strong

module OpenAI
  module Resources

    class Beta

      class Agents

        class Sessions

          sig { returns(OpenAI::Resources::Beta::Agents::Sessions::Subagents) }
          attr_reader :subagents

          sig { returns(OpenAI::Resources::Beta::Agents::Sessions::Artifacts) }
          attr_reader :artifacts

          sig { returns(OpenAI::Resources::Beta::Agents::Sessions::Items) }
          attr_reader :items

          sig { returns(OpenAI::Resources::Beta::Agents::Sessions::OutcomeEvaluations) }
          attr_reader :outcome_evaluations

          sig { returns(OpenAI::Resources::Beta::Agents::Sessions::Events) }
          attr_reader :events

          sig { returns(OpenAI::Resources::Beta::Agents::Sessions::Traces) }
          attr_reader :traces

          sig { returns(OpenAI::Resources::Beta::Agents::Sessions::Turns) }
          attr_reader :turns

          # See {OpenAI::Resources::Beta::Agents::Sessions#create_streaming} for streaming
          # counterpart.
          #
          # Creates a managed agent session, optionally submits initial input, and returns
          # the session or streams its events when stream is true. See
          # [running sessions](https://developers.openai.com/api/docs/guides/agents-api/sessions).
          sig {
            params(
              access_programs: OpenAI::Beta::Agents::SessionCreateParams::AccessPrograms::OrHash,
              agent: OpenAI::Beta::Agents::SessionCreateParams::Agent::OrHash,
              agent_id: String,
              environment: T.any(
                OpenAI::Beta::EnvironmentParam::None::OrHash,
                OpenAI::Beta::EnvironmentParam::OpenAIHosted::OrHash,
                OpenAI::Beta::EnvironmentParam::SelfHosted::OrHash
              ),
              events: T.nilable(
                T::Array[
                  T.any(
                    OpenAI::Beta::AgentSessionInputParam::AgentSessionInputSetOutcome::OrHash,
                    OpenAI::Beta::AgentSessionInputParam::AgentSessionInputClearOutcome::OrHash,
                    OpenAI::Beta::AgentSessionInputParam::AgentSessionInputMcpApprovalRequestResult::OrHash,
                    OpenAI::Beta::AgentSessionInputParam::AgentSessionInputComputerUseApprovalRequestResult::OrHash,
                    OpenAI::Beta::AgentSessionInputParam::AgentSessionInputMessage::OrHash,
                    OpenAI::Beta::AgentSessionInputParam::AgentSessionInputCancel::OrHash,
                    OpenAI::Beta::AgentSessionInputParam::AgentSessionInputToolResult::OrHash
                  )
                ]
              ),
              expires_after: T.nilable(OpenAI::Beta::AgentSessionExpirationParam::OrHash),
              input: T.nilable(OpenAI::Beta::Agents::SessionCreateParams::Input::Variants),
              metadata: T.nilable(T::Hash[Symbol, String]),
              prompt_cache_options: T.nilable(OpenAI::Beta::Agents::SessionCreateParams::PromptCacheOptions::OrHash),
              review: OpenAI::Beta::Agents::SessionCreateParams::Review::OrSymbol,
              spend_control: T.nilable(OpenAI::Beta::Agents::SessionCreateParams::SpendControl::OrHash),
              stream_options: OpenAI::Beta::Agents::SessionCreateParams::StreamOptions::OrHash,
              vault_ids: T.nilable(T::Array[String]),
              stream: T.noreturn,
              request_options: OpenAI::RequestOptions::OrHash
            )
              .returns(OpenAI::Beta::AgentSession)
          }
          def create(
            # Cyber access program for all turns in this session. Omit to use the model
            # default.
            access_programs: nil,
            # Pass an inline agent with a model, overrides alongside `agent_id`, or an edited
            # agent returned by GET. Changes apply only to this session.
            agent: nil,
            # The ID of an agent saved in your project or published by OpenAI. Omit `agent` to
            # use its settings unchanged.
            agent_id: nil,
            # An execution environment or template for this session. Omit to use the agent's
            # default environment. When overriding that default inline with the same type,
            # omitted or null fields keep their saved values. Each supplied value replaces the
            # whole field. Supply at most one of `environment` and
            # `agent.default_environment`.
            environment: nil,
            # Initial events may contain a set_outcome command, a message, or both in that
            # order. Supply a message in either input or events, never both.
            events: nil,
            # Inactivity timeout. Send null to disable expiration. If session expiration is
            # unavailable, omit this field. Even null is rejected.
            expires_after: nil,
            # Initial input to submit when the session is created. A string is shorthand for a
            # single user message. Required when `environment.type` is `none`, or when
            # `stream` is `true` for an environment that is not `self_hosted`; optional for
            # self-hosted and non-streaming execution environments.
            input: nil,
            # Up to 16 string key-value pairs, with keys up to 64 and values up to 512
            # characters. Omission or null defaults to an empty map.
            metadata: nil,
            # Default prompt cache lifetime for turns in this session. Omit to use the model
            # default.
            prompt_cache_options: nil,
            # Action review mode. Omit to use none.
            review: nil,
            # Optional spending limit in USD cents. Omission or null creates an unlimited
            # session.
            spend_control: nil,
            # Options for the event stream. Only allowed when `stream` is `true`.
            stream_options: nil,
            # The IDs of vaults made available to the session.
            vault_ids: nil,
            # There is no need to provide `stream:`. Instead, use `#create_streaming` or
            # `#create` for streaming and non-streaming use cases, respectively.
            stream: false,
            request_options: {}
          )
          end

          # See {OpenAI::Resources::Beta::Agents::Sessions#create} for non-streaming
          # counterpart.
          #
          # Creates a managed agent session, optionally submits initial input, and returns
          # the session or streams its events when stream is true. See
          # [running sessions](https://developers.openai.com/api/docs/guides/agents-api/sessions).
          sig {
            params(
              access_programs: OpenAI::Beta::Agents::SessionCreateParams::AccessPrograms::OrHash,
              agent: OpenAI::Beta::Agents::SessionCreateParams::Agent::OrHash,
              agent_id: String,
              environment: T.any(
                OpenAI::Beta::EnvironmentParam::None::OrHash,
                OpenAI::Beta::EnvironmentParam::OpenAIHosted::OrHash,
                OpenAI::Beta::EnvironmentParam::SelfHosted::OrHash
              ),
              events: T.nilable(
                T::Array[
                  T.any(
                    OpenAI::Beta::AgentSessionInputParam::AgentSessionInputSetOutcome::OrHash,
                    OpenAI::Beta::AgentSessionInputParam::AgentSessionInputClearOutcome::OrHash,
                    OpenAI::Beta::AgentSessionInputParam::AgentSessionInputMcpApprovalRequestResult::OrHash,
                    OpenAI::Beta::AgentSessionInputParam::AgentSessionInputComputerUseApprovalRequestResult::OrHash,
                    OpenAI::Beta::AgentSessionInputParam::AgentSessionInputMessage::OrHash,
                    OpenAI::Beta::AgentSessionInputParam::AgentSessionInputCancel::OrHash,
                    OpenAI::Beta::AgentSessionInputParam::AgentSessionInputToolResult::OrHash
                  )
                ]
              ),
              expires_after: T.nilable(OpenAI::Beta::AgentSessionExpirationParam::OrHash),
              tool_handlers: T::Hash[String, OpenAI::Helpers::Agents::ToolHandler],
              output_type: T.nilable(T.class_of(OpenAI::Helpers::StructuredOutput::BaseModel)),
              input: T.nilable(OpenAI::Beta::Agents::SessionCreateParams::Input::Variants),
              metadata: T.nilable(T::Hash[Symbol, String]),
              prompt_cache_options: T.nilable(OpenAI::Beta::Agents::SessionCreateParams::PromptCacheOptions::OrHash),
              review: OpenAI::Beta::Agents::SessionCreateParams::Review::OrSymbol,
              spend_control: T.nilable(OpenAI::Beta::Agents::SessionCreateParams::SpendControl::OrHash),
              stream_options: OpenAI::Beta::Agents::SessionCreateParams::StreamOptions::OrHash,
              vault_ids: T.nilable(T::Array[String]),
              stream: T.noreturn,
              request_options: OpenAI::RequestOptions::OrHash
            )
              .returns(OpenAI::Helpers::Beta::Agents::CreationStream)
          }
          def create_streaming(
            # Cyber access program for all turns in this session. Omit to use the model
            # default.
            access_programs: nil,
            # Pass an inline agent with a model, overrides alongside `agent_id`, or an edited
            # agent returned by GET. Changes apply only to this session.
            agent: nil,
            # The ID of an agent saved in your project or published by OpenAI. Omit `agent` to
            # use its settings unchanged.
            agent_id: nil,
            # An execution environment or template for this session. Omit to use the agent's
            # default environment. When overriding that default inline with the same type,
            # omitted or null fields keep their saved values. Each supplied value replaces the
            # whole field. Supply at most one of `environment` and
            # `agent.default_environment`.
            environment: nil,
            # Initial events may contain a set_outcome command, a message, or both in that
            # order. Supply a message in either input or events, never both.
            events: nil,
            # Inactivity timeout. Send null to disable expiration. If session expiration is
            # unavailable, omit this field. Even null is rejected.
            expires_after: nil,
            tool_handlers: {},
            output_type: nil,
            # Initial input to submit when the session is created. A string is shorthand for a
            # single user message. Required when `environment.type` is `none`, or when
            # `stream` is `true` for an environment that is not `self_hosted`; optional for
            # self-hosted and non-streaming execution environments.
            input: nil,
            # Up to 16 string key-value pairs, with keys up to 64 and values up to 512
            # characters. Omission or null defaults to an empty map.
            metadata: nil,
            # Default prompt cache lifetime for turns in this session. Omit to use the model
            # default.
            prompt_cache_options: nil,
            # Action review mode. Omit to use none.
            review: nil,
            # Optional spending limit in USD cents. Omission or null creates an unlimited
            # session.
            spend_control: nil,
            # Options for the event stream. Only allowed when `stream` is `true`.
            stream_options: nil,
            # The IDs of vaults made available to the session.
            vault_ids: nil,
            # There is no need to provide `stream:`. Instead, use `#create_streaming` or
            # `#create` for streaming and non-streaming use cases, respectively.
            stream: true,
            request_options: {}
          )
          end

          # Retrieves the current state of a managed agent session. See
          # [managing sessions](https://developers.openai.com/api/docs/guides/agents-api/sessions/manage).
          sig {
            params(session_id: String, request_options: OpenAI::RequestOptions::OrHash).returns(
              OpenAI::Beta::AgentSession
            )
          }
          def retrieve(
            # The ID of the session.
            session_id,
            request_options: {}
          )
          end

          # Updates session tools, vaults, metadata, model, reasoning effort, service tier,
          # or the default prompt cache lifetime. Model settings apply to subsequent turns.
          # Omitted fields are unchanged. See
          # [managing sessions](https://developers.openai.com/api/docs/guides/agents-api/sessions/manage).
          sig {
            params(
              session_id: String,
              access_programs: T.nilable(OpenAI::Beta::Agents::SessionUpdateParams::AccessPrograms::OrHash),
              agent: OpenAI::Beta::Agents::SessionUpdateParams::Agent::OrHash,
              expires_after: T.nilable(OpenAI::Beta::AgentSessionExpirationParam::OrHash),
              metadata: T.nilable(T::Hash[Symbol, String]),
              prompt_cache_options: T.nilable(OpenAI::Beta::Agents::SessionUpdateParams::PromptCacheOptions::OrHash),
              review: OpenAI::Beta::Agents::SessionUpdateParams::Review::OrSymbol,
              spend_control: T.nilable(OpenAI::Beta::Agents::SessionUpdateParams::SpendControl::OrHash),
              vault_ids: T.nilable(T::Array[String]),
              request_options: OpenAI::RequestOptions::OrHash
            )
              .returns(OpenAI::Beta::AgentSession)
          }
          def update(
            # The ID of the session.
            session_id,
            # Cyber program for subsequent turns. Send null to restore the model default.
            access_programs: nil,
            # Agent settings to update on this session. Omitted fields stay unchanged.
            agent: nil,
            # Inactivity timeout. Send null to disable expiration. If session expiration is
            # unavailable, omit this field. Even null is rejected.
            expires_after: nil,
            # Replaces all metadata. Omit to leave unchanged, or pass null or {} to clear it.
            # Up to 16 string key-value pairs, with keys up to 64 and values up to 512
            # characters.
            metadata: nil,
            # Default prompt cache lifetime for future turns. Send null to clear the session
            # default.
            prompt_cache_options: nil,
            # Default action review for new root turns. Existing turns and their subagents
            # keep their review mode.
            review: nil,
            # Omit to retain the limit; null or a null limit removes it without resetting
            # spend.
            spend_control: nil,
            # Replaces the session's referenced vaults. Omit to retain them; null or [] clears
            # them.
            vault_ids: nil,
            request_options: {}
          )
          end

          # Lists managed agent sessions using ID-based pagination and the requested sort
          # order. See
          # [managing sessions](https://developers.openai.com/api/docs/guides/agents-api/sessions/manage).
          sig {
            params(
              after: String,
              agent_id: String,
              fleet_id: String,
              limit: Integer,
              metadata: T::Hash[Symbol, String],
              order: OpenAI::Beta::Agents::SessionListParams::Order::OrSymbol,
              request_options: OpenAI::RequestOptions::OrHash
            )
              .returns(OpenAI::Internal::CursorPage[OpenAI::Beta::AgentSession])
          }
          def list(
            # Return resources after this resource ID in the selected order.
            after: nil,
            # Only return sessions whose root agent has this ID. Omit to return sessions for
            # all agents.
            agent_id: nil,
            # Filter by authenticated fleet membership, including finalizers.
            fleet_id: nil,
            # The maximum number of resources to return, between 1 and 100. Defaults to 20.
            limit: nil,
            # Exact string matches supplied as `metadata[key]=value`. All supplied pairs must
            # match. Up to 16 pairs, with keys from 1 to 64 characters and values up to 512
            # characters. New sessions and metadata updates may take time to appear in
            # filtered results.
            metadata: nil,
            # The order in which resources are returned. Defaults to `desc`.
            order: nil,
            request_options: {}
          )
          end

          # Removes a managed agent session from the public API and returns a deletion
          # confirmation. If backend execution has ended, deletion can cancel a still-open
          # public turn and abandon unpublished outputs. Deletion may stop an active turn.
          # If an active turn prevents deletion, cancel it or wait for it to finish, then
          # retry. Physical cleanup may continue asynchronously. See
          # [managing sessions](https://developers.openai.com/api/docs/guides/agents-api/sessions/manage).
          sig {
            params(session_id: String, request_options: OpenAI::RequestOptions::OrHash).returns(
              OpenAI::Beta::AgentSessionDeleted
            )
          }
          def delete(
            # The ID of the session.
            session_id,
            request_options: {}
          )
          end

          # @api private
          sig { params(client: OpenAI::Client).returns(T.attached_class) }
          def self.new(client:)
          end
        end

      end

    end

  end
end
