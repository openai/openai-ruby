# frozen_string_literal: true

module OpenAI
  module Models
    module Beta
      # Input submitted to an existing session.
      module AgentSessionInputParam
        extend OpenAI::Internal::Type::Union

        discriminator :type

        # Install an outcome for the current and subsequent turns, replacing any previous outcome.
        variant(
          :"agent.session.input.set_outcome",
          -> { OpenAI::Beta::AgentSessionInputParam::AgentSessionInputSetOutcome }
        )

        # Stop pending evaluations and leave the writer running.
        variant(
          :"agent.session.input.clear_outcome",
          -> { OpenAI::Beta::AgentSessionInputParam::AgentSessionInputClearOutcome }
        )

        # Responds to a pending MCP tool-call approval request.
        variant(
          :"agent.session.input.mcp_approval_request_result",
          -> { OpenAI::Beta::AgentSessionInputParam::AgentSessionInputMcpApprovalRequestResult }
        )

        # Responds to a pending Computer Use approval request.
        variant(
          :"agent.session.input.computer_use_approval_request_result",
          -> { OpenAI::Beta::AgentSessionInputParam::AgentSessionInputComputerUseApprovalRequestResult }
        )

        # Adds one or more user messages and starts a turn.
        variant(
          :"agent.session.input.message",
          -> { OpenAI::Beta::AgentSessionInputParam::AgentSessionInputMessage }
        )

        # Cancels the session's active turn.
        variant(
          :"agent.session.input.cancel",
          -> { OpenAI::Beta::AgentSessionInputParam::AgentSessionInputCancel }
        )

        # Submits the result of a function call.
        variant(
          :"agent.session.input.tool_result",
          -> { OpenAI::Beta::AgentSessionInputParam::AgentSessionInputToolResult }
        )

        class AgentSessionInputSetOutcome < OpenAI::Internal::Type::BaseModel
          # @!attribute outcome
          #   An outcome is evaluated after successful root turns until its iteration limit is
          #   reached.
          #
          #   @return [OpenAI::Models::Beta::AgentSessionInputParam::AgentSessionInputSetOutcome::Outcome]
          required :outcome, -> { OpenAI::Beta::AgentSessionInputParam::AgentSessionInputSetOutcome::Outcome }

          # @!attribute type
          #   The type of the object. Always `agent.session.input.set_outcome`.
          #
          #   @return [Symbol, :"agent.session.input.set_outcome"]
          required :type, const: :"agent.session.input.set_outcome"

          # @!method initialize(outcome:, type: :"agent.session.input.set_outcome")
          #   Install an outcome for the current and subsequent turns, replacing any previous
          #   outcome.
          #
          #   @param outcome [OpenAI::Models::Beta::AgentSessionInputParam::AgentSessionInputSetOutcome::Outcome]
          #     An outcome is evaluated after successful root turns until its iteration limit is
          #     reached.
          #
          #   @param type [Symbol, :"agent.session.input.set_outcome"]
          #     The type of the object. Always `agent.session.input.set_outcome`.

          # @see OpenAI::Models::Beta::AgentSessionInputParam::AgentSessionInputSetOutcome#outcome
          class Outcome < OpenAI::Internal::Type::BaseModel
            # @!attribute input
            #   The evaluation criteria, optionally accompanied by reference images.
            #
            #   @return [String, Array<OpenAI::Models::Beta::InputContentParam::InputText, OpenAI::Models::Beta::InputContentParam::InputImage>]
            required(
              :input,
              union: -> { OpenAI::Beta::AgentSessionInputParam::AgentSessionInputSetOutcome::Outcome::Input }
            )

            # @!attribute max_iterations
            #   Maximum number of evaluations, from 1 to 10.
            #
            #   @return [Integer]
            required :max_iterations, Integer

            # @!attribute model
            #
            #   @return [String]
            required :model, String

            # @!method initialize(input:, max_iterations:, model:)
            #   An outcome is evaluated after successful root turns until its iteration limit is
            #   reached.
            #
            #   @param input [String, Array<OpenAI::Models::Beta::InputContentParam::InputText, OpenAI::Models::Beta::InputContentParam::InputImage>]
            #     The evaluation criteria, optionally accompanied by reference images.
            #
            #   @param max_iterations [Integer]
            #     Maximum number of evaluations, from 1 to 10.
            #
            #   @param model [String]

            # The evaluation criteria, optionally accompanied by reference images.
            #
            # @see OpenAI::Models::Beta::AgentSessionInputParam::AgentSessionInputSetOutcome::Outcome#input
            module Input
              extend OpenAI::Internal::Type::Union

              variant String

              variant(
                -> {
                  OpenAI::Models::Beta::AgentSessionInputParam::AgentSessionInputSetOutcome::Outcome::Input::InputContentParamArray
                }
              )

              # @!method self.variants
              #   @return [Array(String, Array<OpenAI::Models::Beta::InputContentParam::InputText, OpenAI::Models::Beta::InputContentParam::InputImage>)]

              # @type [OpenAI::Internal::Type::Converter]
              InputContentParamArray = OpenAI::Internal::Type::ArrayOf[union: -> { OpenAI::Beta::InputContentParam }]
            end
          end
        end

        class AgentSessionInputClearOutcome < OpenAI::Internal::Type::BaseModel
          # @!attribute type
          #   The type of the object. Always `agent.session.input.clear_outcome`.
          #
          #   @return [Symbol, :"agent.session.input.clear_outcome"]
          required :type, const: :"agent.session.input.clear_outcome"

          # @!method initialize(type: :"agent.session.input.clear_outcome")
          #   Stop pending evaluations and leave the writer running.
          #
          #   @param type [Symbol, :"agent.session.input.clear_outcome"]
          #     The type of the object. Always `agent.session.input.clear_outcome`.
        end

        class AgentSessionInputMcpApprovalRequestResult < OpenAI::Internal::Type::BaseModel
          # @!attribute request_id
          #   The opaque approval ID from the required action.
          #
          #   @return [String]
          required :request_id, String

          # @!attribute response
          #   The user's decision for a pending MCP tool call.
          #
          #   @return [OpenAI::Models::Beta::AgentSessionInputParam::AgentSessionInputMcpApprovalRequestResult::Response]
          required(
            :response,
            -> { OpenAI::Beta::AgentSessionInputParam::AgentSessionInputMcpApprovalRequestResult::Response }
          )

          # @!attribute type
          #   The type of the object. Always
          #   `agent.session.input.mcp_approval_request_result`.
          #
          #   @return [Symbol, :"agent.session.input.mcp_approval_request_result"]
          required :type, const: :"agent.session.input.mcp_approval_request_result"

          # @!method initialize(request_id:, response:, type: :"agent.session.input.mcp_approval_request_result")
          #   Responds to a pending MCP tool-call approval request.
          #
          #   @param request_id [String]
          #     The opaque approval ID from the required action.
          #
          #   @param response [OpenAI::Models::Beta::AgentSessionInputParam::AgentSessionInputMcpApprovalRequestResult::Response]
          #     The user's decision for a pending MCP tool call.
          #
          #   @param type [Symbol, :"agent.session.input.mcp_approval_request_result"]
          #     The type of the object. Always
          #     `agent.session.input.mcp_approval_request_result`.

          # @see OpenAI::Models::Beta::AgentSessionInputParam::AgentSessionInputMcpApprovalRequestResult#response
          class Response < OpenAI::Internal::Type::BaseModel
            # @!attribute decision
            #   Cancel dismisses this request without cancelling the session or turn.
            #
            #   @return [Symbol, OpenAI::Models::Beta::AgentSessionInputParam::AgentSessionInputMcpApprovalRequestResult::Response::Decision]
            required(
              :decision,
              enum: -> {
                OpenAI::Beta::AgentSessionInputParam::AgentSessionInputMcpApprovalRequestResult::Response::Decision
              }
            )

            # @!attribute type
            #   The type of the object. Always `mcp_tool_call`.
            #
            #   @return [Symbol, :mcp_tool_call]
            required :type, const: :mcp_tool_call

            # @!method initialize(decision:, type: :mcp_tool_call)
            #   The user's decision for a pending MCP tool call.
            #
            #   @param decision [Symbol, OpenAI::Models::Beta::AgentSessionInputParam::AgentSessionInputMcpApprovalRequestResult::Response::Decision]
            #     Cancel dismisses this request without cancelling the session or turn.
            #
            #   @param type [Symbol, :mcp_tool_call]
            #     The type of the object. Always `mcp_tool_call`.

            # Cancel dismisses this request without cancelling the session or turn.
            #
            # @see OpenAI::Models::Beta::AgentSessionInputParam::AgentSessionInputMcpApprovalRequestResult::Response#decision
            module Decision
              extend OpenAI::Internal::Type::Enum

              APPROVE = :approve
              DENY = :deny
              CANCEL = :cancel

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end
        end

        class AgentSessionInputComputerUseApprovalRequestResult < OpenAI::Internal::Type::BaseModel
          # @!attribute request_id
          #   The registered request ID from the required action.
          #
          #   @return [String]
          required :request_id, String

          # @!attribute response
          #   The response for this request type.
          #
          #   @return [OpenAI::Models::Beta::AgentBrowserAuthenticationSubmitParam, OpenAI::Models::Beta::AgentBrowserAuthenticationCancelParam, OpenAI::Models::Beta::AgentBrowserOriginAccessParam]
          required(
            :response,
            union: -> {
              OpenAI::Beta::AgentSessionInputParam::AgentSessionInputComputerUseApprovalRequestResult::Response
            }
          )

          # @!attribute type
          #   The type of the object. Always
          #   `agent.session.input.computer_use_approval_request_result`.
          #
          #   @return [Symbol, :"agent.session.input.computer_use_approval_request_result"]
          required :type, const: :"agent.session.input.computer_use_approval_request_result"

          # @!method initialize(request_id:, response:, type: :"agent.session.input.computer_use_approval_request_result")
          #   Responds to a pending Computer Use approval request.
          #
          #   @param request_id [String]
          #     The registered request ID from the required action.
          #
          #   @param response [OpenAI::Models::Beta::AgentBrowserAuthenticationSubmitParam, OpenAI::Models::Beta::AgentBrowserAuthenticationCancelParam, OpenAI::Models::Beta::AgentBrowserOriginAccessParam]
          #     The response for this request type.
          #
          #   @param type [Symbol, :"agent.session.input.computer_use_approval_request_result"]
          #     The type of the object. Always
          #     `agent.session.input.computer_use_approval_request_result`.

          # The response for this request type.
          #
          # @see OpenAI::Models::Beta::AgentSessionInputParam::AgentSessionInputComputerUseApprovalRequestResult#response
          module Response
            extend OpenAI::Internal::Type::Union

            discriminator :type

            variant :browser_authentication, -> { OpenAI::Beta::AgentBrowserAuthenticationSubmitParam }

            variant :browser_authentication, -> { OpenAI::Beta::AgentBrowserAuthenticationCancelParam }

            variant :browser_origin_access, -> { OpenAI::Beta::AgentBrowserOriginAccessParam }

            # @!method self.variants
            #   @return [Array(OpenAI::Models::Beta::AgentBrowserAuthenticationSubmitParam, OpenAI::Models::Beta::AgentBrowserAuthenticationCancelParam, OpenAI::Models::Beta::AgentBrowserOriginAccessParam)]
          end
        end

        class AgentSessionInputMessage < OpenAI::Internal::Type::BaseModel
          # @!attribute input
          #   The user messages to add to the session.
          #
          #   @return [Array<OpenAI::Models::Beta::AgentSessionInputMessageParam>]
          required :input, -> { OpenAI::Internal::Type::ArrayOf[OpenAI::Beta::AgentSessionInputMessageParam] }

          # @!attribute type
          #   The type of the object. Always `agent.session.input.message`.
          #
          #   @return [Symbol, :"agent.session.input.message"]
          required :type, const: :"agent.session.input.message"

          # @!method initialize(input:, type: :"agent.session.input.message")
          #   Adds one or more user messages and starts a turn.
          #
          #   @param input [Array<OpenAI::Models::Beta::AgentSessionInputMessageParam>]
          #     The user messages to add to the session.
          #
          #   @param type [Symbol, :"agent.session.input.message"]
          #     The type of the object. Always `agent.session.input.message`.
        end

        class AgentSessionInputCancel < OpenAI::Internal::Type::BaseModel
          # @!attribute type
          #   The type of the object. Always `agent.session.input.cancel`.
          #
          #   @return [Symbol, :"agent.session.input.cancel"]
          required :type, const: :"agent.session.input.cancel"

          # @!method initialize(type: :"agent.session.input.cancel")
          #   Cancels the session's active turn.
          #
          #   @param type [Symbol, :"agent.session.input.cancel"]
          #     The type of the object. Always `agent.session.input.cancel`.
        end

        class AgentSessionInputToolResult < OpenAI::Internal::Type::BaseModel
          # @!attribute call_id
          #   The ID of the function call.
          #
          #   @return [String]
          required :call_id, String

          # @!attribute success
          #   Whether the function call succeeded.
          #
          #   @return [Boolean]
          required :success, OpenAI::Internal::Type::Boolean

          # @!attribute turn_id
          #   The ID of the turn that requested the function call.
          #
          #   @return [String]
          required :turn_id, String

          # @!attribute type
          #   The type of the object. Always `agent.session.input.tool_result`.
          #
          #   @return [Symbol, :"agent.session.input.tool_result"]
          required :type, const: :"agent.session.input.tool_result"

          # @!attribute error
          #   The error message when the call failed.
          #
          #   @return [String, nil]
          optional :error, String, nil?: true

          # @!attribute output
          #   The function result when the call succeeded.
          #
          #   @return [String, Array<OpenAI::Models::Beta::InputContentParam::InputText, OpenAI::Models::Beta::InputContentParam::InputImage>, nil]
          optional :output, union: -> { OpenAI::Beta::AgentFunctionCallOutputParam }, nil?: true

          # @!method initialize(call_id:, success:, turn_id:, error: nil, output: nil, type: :"agent.session.input.tool_result")
          #   Submits the result of a function call.
          #
          #   @param call_id [String]
          #     The ID of the function call.
          #
          #   @param success [Boolean]
          #     Whether the function call succeeded.
          #
          #   @param turn_id [String]
          #     The ID of the turn that requested the function call.
          #
          #   @param error [String, nil]
          #     The error message when the call failed.
          #
          #   @param output [String, Array<OpenAI::Models::Beta::InputContentParam::InputText, OpenAI::Models::Beta::InputContentParam::InputImage>, nil]
          #     The function result when the call succeeded.
          #
          #   @param type [Symbol, :"agent.session.input.tool_result"]
          #     The type of the object. Always `agent.session.input.tool_result`.
        end

        # @!method self.variants
        #   @return [Array(OpenAI::Models::Beta::AgentSessionInputParam::AgentSessionInputSetOutcome, OpenAI::Models::Beta::AgentSessionInputParam::AgentSessionInputClearOutcome, OpenAI::Models::Beta::AgentSessionInputParam::AgentSessionInputMcpApprovalRequestResult, OpenAI::Models::Beta::AgentSessionInputParam::AgentSessionInputComputerUseApprovalRequestResult, OpenAI::Models::Beta::AgentSessionInputParam::AgentSessionInputMessage, OpenAI::Models::Beta::AgentSessionInputParam::AgentSessionInputCancel, OpenAI::Models::Beta::AgentSessionInputParam::AgentSessionInputToolResult)]
      end
    end
  end
end
