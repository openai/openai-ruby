# typed: strong

module OpenAI
  module Models

    module Beta

      module Agents

        module Sessions

          class OutcomeEvaluation < OpenAI::Internal::Type::BaseModel

            OrHash = T.type_alias do
              T.any(
                OpenAI::Beta::Agents::Sessions::OutcomeEvaluation,
                OpenAI::Internal::AnyHash
              )
            end

            sig { returns(String) }
            attr_accessor :id

            sig { returns(T.nilable(OpenAI::Beta::Agents::Sessions::OutcomeEvaluation::Error)) }
            attr_reader :error

            sig { params(error: T.nilable(OpenAI::Beta::Agents::Sessions::OutcomeEvaluation::Error::OrHash)).void }
            attr_writer :error

            sig { returns(T.nilable(String)) }
            attr_accessor :feedback

            sig { returns(Integer) }
            attr_accessor :iteration

            sig { returns(String) }
            attr_accessor :outcome_id

            sig { returns(String) }
            attr_accessor :session_id

            sig { returns(OpenAI::Beta::Agents::Sessions::OutcomeEvaluation::Status::TaggedSymbol) }
            attr_accessor :status

            sig { returns(String) }
            attr_accessor :turn_id

            # Tokens used by this evaluation alone, or null when unavailable.
            sig { returns(T.nilable(OpenAI::Beta::TokenUsage)) }
            attr_reader :usage

            sig { params(usage: T.nilable(OpenAI::Beta::TokenUsage::OrHash)).void }
            attr_writer :usage

            sig { returns(T.nilable(OpenAI::Beta::Agents::Sessions::OutcomeEvaluation::Verdict::TaggedSymbol)) }
            attr_accessor :verdict

            sig do
              params(

                id: String,

                error: T.nilable(OpenAI::Beta::Agents::Sessions::OutcomeEvaluation::Error::OrHash),

                feedback: T.nilable(String),

                iteration: Integer,

                outcome_id: String,

                session_id: String,

                status: OpenAI::Beta::Agents::Sessions::OutcomeEvaluation::Status::OrSymbol,

                turn_id: String,

                usage: T.nilable(OpenAI::Beta::TokenUsage::OrHash),

                verdict: T.nilable(OpenAI::Beta::Agents::Sessions::OutcomeEvaluation::Verdict::OrSymbol)
              )
                .returns(T.attached_class)
            end
            def self.new(

              id:,

              error:,

              feedback:,

              iteration:,

              outcome_id:,

              session_id:,

              status:,

              turn_id:,

              # Tokens used by this evaluation alone, or null when unavailable.
              usage:,

              verdict:
            )
            end

            sig do
              override.returns(
                {
                  id: String,
                  error: T.nilable(OpenAI::Beta::Agents::Sessions::OutcomeEvaluation::Error),
                  feedback: T.nilable(String),
                  iteration: Integer,
                  outcome_id: String,
                  session_id: String,
                  status: OpenAI::Beta::Agents::Sessions::OutcomeEvaluation::Status::TaggedSymbol,
                  turn_id: String,
                  usage: T.nilable(OpenAI::Beta::TokenUsage),
                  verdict: T.nilable(OpenAI::Beta::Agents::Sessions::OutcomeEvaluation::Verdict::TaggedSymbol)
                }
              )
            end
            def to_hash
            end

            class Error < OpenAI::Internal::Type::BaseModel
              OrHash = T.type_alias do
                T.any(
                  OpenAI::Beta::Agents::Sessions::OutcomeEvaluation::Error,
                  OpenAI::Internal::AnyHash
                )
              end

              sig { returns(String) }
              attr_accessor :code

              sig { returns(String) }
              attr_accessor :message

              sig do
                params(

                  code: String,

                  message: String
                )
                  .returns(T.attached_class)
              end
              def self.new(

                code:,

                message:
              )
              end

              sig do
                override.returns(
                  {code: String, message: String}
                )
              end
              def to_hash
              end

            end

            module Status
              extend OpenAI::Internal::Type::Enum

              TaggedSymbol = T.type_alias { T.all(Symbol, OpenAI::Beta::Agents::Sessions::OutcomeEvaluation::Status) }
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              QUEUED = T.let(:queued, OpenAI::Beta::Agents::Sessions::OutcomeEvaluation::Status::TaggedSymbol)
              IN_PROGRESS = T.let(:in_progress, OpenAI::Beta::Agents::Sessions::OutcomeEvaluation::Status::TaggedSymbol)
              COMPLETED = T.let(:completed, OpenAI::Beta::Agents::Sessions::OutcomeEvaluation::Status::TaggedSymbol)
              INTERRUPTED = T.let(:interrupted, OpenAI::Beta::Agents::Sessions::OutcomeEvaluation::Status::TaggedSymbol)
              FAILED = T.let(:failed, OpenAI::Beta::Agents::Sessions::OutcomeEvaluation::Status::TaggedSymbol)

              sig {
                override.returns(T::Array[OpenAI::Beta::Agents::Sessions::OutcomeEvaluation::Status::TaggedSymbol])
              }
              def self.values
              end
            end

            module Verdict
              extend OpenAI::Internal::Type::Enum

              TaggedSymbol = T.type_alias { T.all(Symbol, OpenAI::Beta::Agents::Sessions::OutcomeEvaluation::Verdict) }
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              PASS = T.let(:pass, OpenAI::Beta::Agents::Sessions::OutcomeEvaluation::Verdict::TaggedSymbol)
              NEEDS_REVISION = T.let(
                :needs_revision,
                OpenAI::Beta::Agents::Sessions::OutcomeEvaluation::Verdict::TaggedSymbol
              )

              sig {
                override.returns(T::Array[OpenAI::Beta::Agents::Sessions::OutcomeEvaluation::Verdict::TaggedSymbol])
              }
              def self.values
              end
            end

          end

        end

      end

    end

  end
end
