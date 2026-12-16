# typed: strong

module OpenAI
  module Models

    module Beta

      # Input submitted to an existing session.
      module AgentSessionInputParam
        extend OpenAI::Internal::Type::Union

        Variants = T.type_alias do
          T.any(
            OpenAI::Beta::AgentSessionInputParam::AgentSessionInputSetOutcome,
            OpenAI::Beta::AgentSessionInputParam::AgentSessionInputClearOutcome,
            OpenAI::Beta::AgentSessionInputParam::AgentSessionInputMcpApprovalRequestResult,
            OpenAI::Beta::AgentSessionInputParam::AgentSessionInputComputerUseApprovalRequestResult,
            OpenAI::Beta::AgentSessionInputParam::AgentSessionInputMessage,
            OpenAI::Beta::AgentSessionInputParam::AgentSessionInputCancel,
            OpenAI::Beta::AgentSessionInputParam::AgentSessionInputToolResult
          )
        end

        class AgentSessionInputSetOutcome < OpenAI::Internal::Type::BaseModel
          OrHash = T.type_alias do
            T.any(
              OpenAI::Beta::AgentSessionInputParam::AgentSessionInputSetOutcome,
              OpenAI::Internal::AnyHash
            )
          end

          # An outcome is evaluated after successful root turns until its iteration limit is
          # reached.
          sig { returns(OpenAI::Beta::AgentSessionInputParam::AgentSessionInputSetOutcome::Outcome) }
          attr_reader :outcome

          sig {
            params(outcome: OpenAI::Beta::AgentSessionInputParam::AgentSessionInputSetOutcome::Outcome::OrHash).void
          }
          attr_writer :outcome

          # The type of the object. Always `agent.session.input.set_outcome`.
          sig { returns(Symbol) }
          attr_accessor :type

          # Install an outcome for the current and subsequent turns, replacing any previous
          # outcome.
          sig do
            params(

              outcome: OpenAI::Beta::AgentSessionInputParam::AgentSessionInputSetOutcome::Outcome::OrHash,

              type: Symbol
            )
              .returns(T.attached_class)
          end
          def self.new(

            # An outcome is evaluated after successful root turns until its iteration limit is
            # reached.
            outcome:,

            # The type of the object. Always `agent.session.input.set_outcome`.

            type: :"agent.session.input.set_outcome"
          )
          end

          sig do
            override.returns(
              {outcome: OpenAI::Beta::AgentSessionInputParam::AgentSessionInputSetOutcome::Outcome, type: Symbol}
            )
          end
          def to_hash
          end

          class Outcome < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Beta::AgentSessionInputParam::AgentSessionInputSetOutcome::Outcome,
                OpenAI::Internal::AnyHash
              )
            end

            # The evaluation criteria, optionally accompanied by reference images.
            sig {
              returns(OpenAI::Beta::AgentSessionInputParam::AgentSessionInputSetOutcome::Outcome::Input::Variants)
            }
            attr_accessor :input

            # Maximum number of evaluations, from 1 to 10.
            sig { returns(Integer) }
            attr_accessor :max_iterations

            sig { returns(String) }
            attr_accessor :model

            # An outcome is evaluated after successful root turns until its iteration limit is
            # reached.
            sig do
              params(

                input: OpenAI::Beta::AgentSessionInputParam::AgentSessionInputSetOutcome::Outcome::Input::Variants,

                max_iterations: Integer,

                model: String
              )
                .returns(T.attached_class)
            end
            def self.new(

              # The evaluation criteria, optionally accompanied by reference images.
              input:,

              # Maximum number of evaluations, from 1 to 10.
              max_iterations:,

              model:
            )
            end

            sig do
              override.returns(
                {
                  input: OpenAI::Beta::AgentSessionInputParam::AgentSessionInputSetOutcome::Outcome::Input::Variants,
                  max_iterations: Integer,
                  model: String
                }
              )
            end
            def to_hash
            end

            # The evaluation criteria, optionally accompanied by reference images.
            module Input
              extend OpenAI::Internal::Type::Union

              Variants = T.type_alias { T.any(String, T::Array[OpenAI::Beta::InputContentParam::Variants]) }

              sig {
                override.returns(
                  T::Array[OpenAI::Beta::AgentSessionInputParam::AgentSessionInputSetOutcome::Outcome::Input::Variants]
                )
              }
              def self.variants
              end

              InputContentParamArray = T.let(
                OpenAI::Internal::Type::ArrayOf[union: OpenAI::Beta::InputContentParam],
                OpenAI::Internal::Type::Converter
              )

            end
          end
        end

        class AgentSessionInputClearOutcome < OpenAI::Internal::Type::BaseModel
          OrHash = T.type_alias do
            T.any(
              OpenAI::Beta::AgentSessionInputParam::AgentSessionInputClearOutcome,
              OpenAI::Internal::AnyHash
            )
          end

          # The type of the object. Always `agent.session.input.clear_outcome`.
          sig { returns(Symbol) }
          attr_accessor :type

          # Stop pending evaluations and leave the writer running.
          sig do
            params(

              type: Symbol
            )
              .returns(T.attached_class)
          end
          def self.new(

            # The type of the object. Always `agent.session.input.clear_outcome`.

            type: :"agent.session.input.clear_outcome"
          )
          end

          sig do
            override.returns(
              {type: Symbol}
            )
          end
          def to_hash
          end

        end

        class AgentSessionInputMcpApprovalRequestResult < OpenAI::Internal::Type::BaseModel
          OrHash = T.type_alias do
            T.any(
              OpenAI::Beta::AgentSessionInputParam::AgentSessionInputMcpApprovalRequestResult,
              OpenAI::Internal::AnyHash
            )
          end

          # The opaque approval ID from the required action.
          sig { returns(String) }
          attr_accessor :request_id

          # The user's decision for a pending MCP tool call.
          sig { returns(OpenAI::Beta::AgentSessionInputParam::AgentSessionInputMcpApprovalRequestResult::Response) }
          attr_reader :response

          sig {
            params(
              response: OpenAI::Beta::AgentSessionInputParam::AgentSessionInputMcpApprovalRequestResult::Response::OrHash
            )
              .void
          }
          attr_writer :response

          # The type of the object. Always
          # `agent.session.input.mcp_approval_request_result`.
          sig { returns(Symbol) }
          attr_accessor :type

          # Responds to a pending MCP tool-call approval request.
          sig do
            params(

              request_id: String,

              response: OpenAI::Beta::AgentSessionInputParam::AgentSessionInputMcpApprovalRequestResult::Response::OrHash,

              type: Symbol
            )
              .returns(T.attached_class)
          end
          def self.new(

            # The opaque approval ID from the required action.
            request_id:,

            # The user's decision for a pending MCP tool call.
            response:,

            # The type of the object. Always
            # `agent.session.input.mcp_approval_request_result`.

            type: :"agent.session.input.mcp_approval_request_result"
          )
          end

          sig do
            override.returns(
              {
                request_id: String,
                response: OpenAI::Beta::AgentSessionInputParam::AgentSessionInputMcpApprovalRequestResult::Response,
                type: Symbol
              }
            )
          end
          def to_hash
          end

          class Response < OpenAI::Internal::Type::BaseModel
            OrHash = T.type_alias do
              T.any(
                OpenAI::Beta::AgentSessionInputParam::AgentSessionInputMcpApprovalRequestResult::Response,
                OpenAI::Internal::AnyHash
              )
            end

            # Cancel dismisses this request without cancelling the session or turn.
            sig {
              returns(
                OpenAI::Beta::AgentSessionInputParam::AgentSessionInputMcpApprovalRequestResult::Response::Decision::OrSymbol
              )
            }
            attr_accessor :decision

            # The type of the object. Always `mcp_tool_call`.
            sig { returns(Symbol) }
            attr_accessor :type

            # The user's decision for a pending MCP tool call.
            sig do
              params(

                decision: OpenAI::Beta::AgentSessionInputParam::AgentSessionInputMcpApprovalRequestResult::Response::Decision::OrSymbol,

                type: Symbol
              )
                .returns(T.attached_class)
            end
            def self.new(

              # Cancel dismisses this request without cancelling the session or turn.
              decision:,

              # The type of the object. Always `mcp_tool_call`.

              type: :mcp_tool_call
            )
            end

            sig do
              override.returns(
                {
                  decision: OpenAI::Beta::AgentSessionInputParam::AgentSessionInputMcpApprovalRequestResult::Response::Decision::OrSymbol,
                  type: Symbol
                }
              )
            end
            def to_hash
            end

            # Cancel dismisses this request without cancelling the session or turn.
            module Decision
              extend OpenAI::Internal::Type::Enum

              TaggedSymbol = T.type_alias {
                T.all(
                  Symbol,
                  OpenAI::Beta::AgentSessionInputParam::AgentSessionInputMcpApprovalRequestResult::Response::Decision
                )
              }
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              APPROVE = T.let(
                :approve,
                OpenAI::Beta::AgentSessionInputParam::AgentSessionInputMcpApprovalRequestResult::Response::Decision::TaggedSymbol
              )
              DENY = T.let(
                :deny,
                OpenAI::Beta::AgentSessionInputParam::AgentSessionInputMcpApprovalRequestResult::Response::Decision::TaggedSymbol
              )
              CANCEL = T.let(
                :cancel,
                OpenAI::Beta::AgentSessionInputParam::AgentSessionInputMcpApprovalRequestResult::Response::Decision::TaggedSymbol
              )

              sig {
                override.returns(
                  T::Array[
                    OpenAI::Beta::AgentSessionInputParam::AgentSessionInputMcpApprovalRequestResult::Response::Decision::TaggedSymbol
                  ]
                )
              }
              def self.values
              end
            end
          end
        end

        class AgentSessionInputComputerUseApprovalRequestResult < OpenAI::Internal::Type::BaseModel
          OrHash = T.type_alias do
            T.any(
              OpenAI::Beta::AgentSessionInputParam::AgentSessionInputComputerUseApprovalRequestResult,
              OpenAI::Internal::AnyHash
            )
          end

          # The registered request ID from the required action.
          sig { returns(String) }
          attr_accessor :request_id

          # The response for this request type.
          sig {
            returns(
              T.any(
                OpenAI::Beta::AgentBrowserAuthenticationSubmitParam,
                OpenAI::Beta::AgentBrowserAuthenticationCancelParam,
                OpenAI::Beta::AgentBrowserOriginAccessParam
              )
            )
          }
          attr_accessor :response

          # The type of the object. Always
          # `agent.session.input.computer_use_approval_request_result`.
          sig { returns(Symbol) }
          attr_accessor :type

          # Responds to a pending Computer Use approval request.
          sig do
            params(

              request_id: String,

              response: T.any(
                OpenAI::Beta::AgentBrowserAuthenticationSubmitParam::OrHash,
                OpenAI::Beta::AgentBrowserAuthenticationCancelParam::OrHash,
                OpenAI::Beta::AgentBrowserOriginAccessParam::OrHash
              ),

              type: Symbol
            )
              .returns(T.attached_class)
          end
          def self.new(

            # The registered request ID from the required action.
            request_id:,

            # The response for this request type.
            response:,

            # The type of the object. Always
            # `agent.session.input.computer_use_approval_request_result`.

            type: :"agent.session.input.computer_use_approval_request_result"
          )
          end

          sig do
            override.returns(
              {
                request_id: String,
                response: T.any(
                  OpenAI::Beta::AgentBrowserAuthenticationSubmitParam,
                  OpenAI::Beta::AgentBrowserAuthenticationCancelParam,
                  OpenAI::Beta::AgentBrowserOriginAccessParam
                ),
                type: Symbol
              }
            )
          end
          def to_hash
          end

          # The response for this request type.
          module Response
            extend OpenAI::Internal::Type::Union

            Variants = T.type_alias {
              T.any(
                OpenAI::Beta::AgentBrowserAuthenticationSubmitParam,
                OpenAI::Beta::AgentBrowserAuthenticationCancelParam,
                OpenAI::Beta::AgentBrowserOriginAccessParam
              )
            }

            sig {
              override.returns(
                T::Array[
                  OpenAI::Beta::AgentSessionInputParam::AgentSessionInputComputerUseApprovalRequestResult::Response::Variants
                ]
              )
            }
            def self.variants
            end

          end
        end

        class AgentSessionInputMessage < OpenAI::Internal::Type::BaseModel
          OrHash = T.type_alias do
            T.any(
              OpenAI::Beta::AgentSessionInputParam::AgentSessionInputMessage,
              OpenAI::Internal::AnyHash
            )
          end

          # The user messages to add to the session.
          sig { returns(T::Array[OpenAI::Beta::AgentSessionInputMessageParam]) }
          attr_accessor :input

          # The type of the object. Always `agent.session.input.message`.
          sig { returns(Symbol) }
          attr_accessor :type

          # Adds one or more user messages and starts a turn.
          sig do
            params(

              input: T::Array[OpenAI::Beta::AgentSessionInputMessageParam::OrHash],

              type: Symbol
            )
              .returns(T.attached_class)
          end
          def self.new(

            # The user messages to add to the session.
            input:,

            # The type of the object. Always `agent.session.input.message`.

            type: :"agent.session.input.message"
          )
          end

          sig do
            override.returns(
              {input: T::Array[OpenAI::Beta::AgentSessionInputMessageParam], type: Symbol}
            )
          end
          def to_hash
          end

        end

        class AgentSessionInputCancel < OpenAI::Internal::Type::BaseModel
          OrHash = T.type_alias do
            T.any(
              OpenAI::Beta::AgentSessionInputParam::AgentSessionInputCancel,
              OpenAI::Internal::AnyHash
            )
          end

          # The type of the object. Always `agent.session.input.cancel`.
          sig { returns(Symbol) }
          attr_accessor :type

          # Cancels the session's active turn.
          sig do
            params(

              type: Symbol
            )
              .returns(T.attached_class)
          end
          def self.new(

            # The type of the object. Always `agent.session.input.cancel`.

            type: :"agent.session.input.cancel"
          )
          end

          sig do
            override.returns(
              {type: Symbol}
            )
          end
          def to_hash
          end

        end

        class AgentSessionInputToolResult < OpenAI::Internal::Type::BaseModel
          OrHash = T.type_alias do
            T.any(
              OpenAI::Beta::AgentSessionInputParam::AgentSessionInputToolResult,
              OpenAI::Internal::AnyHash
            )
          end

          # The ID of the function call.
          sig { returns(String) }
          attr_accessor :call_id

          # Whether the function call succeeded.
          sig { returns(T::Boolean) }
          attr_accessor :success

          # The ID of the turn that requested the function call.
          sig { returns(String) }
          attr_accessor :turn_id

          # The type of the object. Always `agent.session.input.tool_result`.
          sig { returns(Symbol) }
          attr_accessor :type

          # The error message when the call failed.
          sig { returns(T.nilable(String)) }
          attr_accessor :error

          # The function result when the call succeeded.
          sig {
            returns(
              T.nilable(
                T.any(
                  String,
                  T::Array[
                    T.any(OpenAI::Beta::InputContentParam::InputText, OpenAI::Beta::InputContentParam::InputImage)
                  ]
                )
              )
            )
          }
          attr_accessor :output

          # Submits the result of a function call.
          sig do
            params(

              call_id: String,

              success: T::Boolean,

              turn_id: String,

              error: T.nilable(String),

              output: T.nilable(
                T.any(
                  String,
                  T::Array[
                    T.any(
                      OpenAI::Beta::InputContentParam::InputText::OrHash,
                      OpenAI::Beta::InputContentParam::InputImage::OrHash
                    )
                  ]
                )
              ),

              type: Symbol
            )
              .returns(T.attached_class)
          end
          def self.new(

            # The ID of the function call.
            call_id:,

            # Whether the function call succeeded.
            success:,

            # The ID of the turn that requested the function call.
            turn_id:,

            # The error message when the call failed.
            error: nil,

            # The function result when the call succeeded.
            output: nil,

            # The type of the object. Always `agent.session.input.tool_result`.

            type: :"agent.session.input.tool_result"
          )
          end

          sig do
            override.returns(
              {
                call_id: String,
                success: T::Boolean,
                turn_id: String,
                type: Symbol,
                error: T.nilable(String),
                output: T.nilable(
                  T.any(
                    String,
                    T::Array[
                      T.any(OpenAI::Beta::InputContentParam::InputText, OpenAI::Beta::InputContentParam::InputImage)
                    ]
                  )
                )
              }
            )
          end
          def to_hash
          end

        end

        sig { override.returns(T::Array[OpenAI::Beta::AgentSessionInputParam::Variants]) }
        def self.variants
        end

      end

    end

  end
end
