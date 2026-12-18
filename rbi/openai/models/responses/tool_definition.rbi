# typed: strong

module OpenAI
  module Models

    module Responses

      # A tool that can be used to generate a response.
      module ToolDefinition
        extend OpenAI::Internal::Type::Union

        Variants = T.type_alias do
          T.any(
            OpenAI::Responses::ToolDefinition::Function,
            OpenAI::Responses::FileSearchTool,
            OpenAI::Responses::ComputerTool,
            OpenAI::Responses::ComputerUsePreviewTool,
            OpenAI::Responses::Tool::Mcp,
            OpenAI::Responses::Tool::CodeInterpreter,
            OpenAI::Responses::ClockTool,
            OpenAI::Responses::Tool::ProgrammaticToolCalling,
            OpenAI::Responses::Tool::ImageGeneration,
            OpenAI::Responses::FunctionShellTool,
            OpenAI::Responses::CustomTool,
            OpenAI::Responses::NamespaceTool,
            OpenAI::Responses::ToolSearchTool,
            OpenAI::Responses::ApplyPatchTool,
            OpenAI::Responses::ResponseVideoReadTool,
            OpenAI::Responses::WebSearchTool,
            OpenAI::Responses::WebSearchPreviewTool
          )
        end

        class Function < OpenAI::Internal::Type::BaseModel
          OrHash = T.type_alias do
            T.any(
              OpenAI::Responses::ToolDefinition::Function,
              OpenAI::Internal::AnyHash
            )
          end

          sig { returns(String) }
          attr_accessor :name

          sig { returns(Symbol) }
          attr_accessor :type

          # The tool invocation context(s).
          sig { returns(T.nilable(T::Array[OpenAI::Responses::ToolDefinition::Function::AllowedCaller::OrSymbol])) }
          attr_accessor :allowed_callers

          # Whether the tool response can be returned asynchronously versus immediately
          # returned on next response creation.
          sig { returns(T.nilable(T::Boolean)) }
          attr_reader :async

          sig { params(async: T::Boolean).void }
          attr_writer :async

          # Whether this function should be deferred and discovered via tool search.
          sig { returns(T.nilable(T::Boolean)) }
          attr_reader :defer_loading

          sig { params(defer_loading: T::Boolean).void }
          attr_writer :defer_loading

          sig { returns(T.nilable(String)) }
          attr_accessor :description

          # A JSON Schema describing the JSON value encoded in string outputs for this
          # function tool. This does not describe content-array outputs.
          sig { returns(T.nilable(T::Hash[Symbol, T.anything])) }
          attr_accessor :output_schema

          sig { returns(T.nilable(T.anything)) }
          attr_accessor :parameters

          # Whether to enforce strict parameter validation. If omitted, Responses attempts
          # to use strict validation when the schema is compatible, and falls back to
          # non-strict validation otherwise.
          sig { returns(T.nilable(T::Boolean)) }
          attr_accessor :strict

          sig do
            params(

              name: String,

              allowed_callers: T.nilable(T::Array[OpenAI::Responses::ToolDefinition::Function::AllowedCaller::OrSymbol]),

              async: T::Boolean,

              defer_loading: T::Boolean,

              description: T.nilable(String),

              output_schema: T.nilable(T::Hash[Symbol, T.anything]),

              parameters: T.nilable(T.anything),

              strict: T.nilable(T::Boolean),

              type: Symbol
            )
              .returns(T.attached_class)
          end
          def self.new(

            name:,

            # The tool invocation context(s).
            allowed_callers: nil,

            # Whether the tool response can be returned asynchronously versus immediately
            # returned on next response creation.
            async: nil,

            # Whether this function should be deferred and discovered via tool search.
            defer_loading: nil,

            description: nil,

            # A JSON Schema describing the JSON value encoded in string outputs for this
            # function tool. This does not describe content-array outputs.
            output_schema: nil,

            parameters: nil,

            # Whether to enforce strict parameter validation. If omitted, Responses attempts
            # to use strict validation when the schema is compatible, and falls back to
            # non-strict validation otherwise.
            strict: nil,

            type: :function
          )
          end

          sig do
            override.returns(
              {
                name: String,
                type: Symbol,
                allowed_callers: T.nilable(
                  T::Array[OpenAI::Responses::ToolDefinition::Function::AllowedCaller::OrSymbol]
                ),
                async: T::Boolean,
                defer_loading: T::Boolean,
                description: T.nilable(String),
                output_schema: T.nilable(T::Hash[Symbol, T.anything]),
                parameters: T.nilable(T.anything),
                strict: T.nilable(T::Boolean)
              }
            )
          end
          def to_hash
          end

          module AllowedCaller
            extend OpenAI::Internal::Type::Enum

            TaggedSymbol = T.type_alias { T.all(Symbol, OpenAI::Responses::ToolDefinition::Function::AllowedCaller) }
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            DIRECT = T.let(:direct, OpenAI::Responses::ToolDefinition::Function::AllowedCaller::TaggedSymbol)
            PROGRAMMATIC = T.let(
              :programmatic,
              OpenAI::Responses::ToolDefinition::Function::AllowedCaller::TaggedSymbol
            )

            sig {
              override.returns(T::Array[OpenAI::Responses::ToolDefinition::Function::AllowedCaller::TaggedSymbol])
            }
            def self.values
            end
          end
        end

        sig { override.returns(T::Array[OpenAI::Responses::ToolDefinition::Variants]) }
        def self.variants
        end

      end

    end

  end
end
