# typed: strong

module OpenAI
  module Models

    module Responses

      class ResponseVideoReadCallOutputInput < OpenAI::Internal::Type::BaseModel

        OrHash = T.type_alias do
          T.any(
            OpenAI::Responses::ResponseVideoReadCallOutputInput,
            OpenAI::Internal::AnyHash
          )
        end

        sig { returns(String) }
        attr_accessor :call_id

        sig { returns(OpenAI::Responses::ResponseVideoReadCallOutputInput::Execution::OrSymbol) }
        attr_accessor :execution

        # Return a diagnostic string if the requested media could not be read.
        sig { returns(T.any(OpenAI::Responses::ResponseVideoMediaInput, String)) }
        attr_accessor :output

        # The tool finished processing the call and returned media or a diagnostic.
        sig { returns(Symbol) }
        attr_accessor :status

        sig { returns(Symbol) }
        attr_accessor :type

        sig { returns(T.nilable(String)) }
        attr_accessor :id

        # Media or a diagnostic supplied in response to a video read call.
        sig do
          params(

            call_id: String,

            execution: OpenAI::Responses::ResponseVideoReadCallOutputInput::Execution::OrSymbol,

            output: T.any(OpenAI::Responses::ResponseVideoMediaInput::OrHash, String),

            id: T.nilable(String),

            status: Symbol,

            type: Symbol
          )
            .returns(T.attached_class)
        end
        def self.new(

          call_id:,

          execution:,

          # Return a diagnostic string if the requested media could not be read.
          output:,

          id: nil,

          # The tool finished processing the call and returned media or a diagnostic.
          status: :completed,

          type: :video_read_call_output
        )
        end

        sig do
          override.returns(
            {
              call_id: String,
              execution: OpenAI::Responses::ResponseVideoReadCallOutputInput::Execution::OrSymbol,
              output: T.any(OpenAI::Responses::ResponseVideoMediaInput, String),
              status: Symbol,
              type: Symbol,
              id: T.nilable(String)
            }
          )
        end
        def to_hash
        end

        module Execution
          extend OpenAI::Internal::Type::Enum

          TaggedSymbol = T.type_alias { T.all(Symbol, OpenAI::Responses::ResponseVideoReadCallOutputInput::Execution) }
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          CLIENT = T.let(:client, OpenAI::Responses::ResponseVideoReadCallOutputInput::Execution::TaggedSymbol)
          SERVER = T.let(:server, OpenAI::Responses::ResponseVideoReadCallOutputInput::Execution::TaggedSymbol)

          sig {
            override.returns(T::Array[OpenAI::Responses::ResponseVideoReadCallOutputInput::Execution::TaggedSymbol])
          }
          def self.values
          end
        end

        # Return a diagnostic string if the requested media could not be read.
        module Output
          extend OpenAI::Internal::Type::Union

          Variants = T.type_alias { T.any(OpenAI::Responses::ResponseVideoMediaInput, String) }

          sig { override.returns(T::Array[OpenAI::Responses::ResponseVideoReadCallOutputInput::Output::Variants]) }
          def self.variants
          end

        end

      end

    end

  end
end
