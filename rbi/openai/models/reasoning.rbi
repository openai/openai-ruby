# typed: strong

module OpenAI
  module Models

    class Reasoning < OpenAI::Internal::Type::BaseModel

      OrHash = T.type_alias do
        T.any(
          OpenAI::Reasoning,
          OpenAI::Internal::AnyHash
        )
      end

      # Controls which reasoning items are rendered back to the model on later turns. If
      # omitted or set to `auto`, the model determines the context mode. The `gpt-5.6`
      # model family defaults to `all_turns`; earlier models default to `current_turn`.
      #
      # When returned on a response, this is the effective reasoning context mode used
      # for the response.
      sig { returns(T.nilable(OpenAI::Reasoning::Context::OrSymbol)) }
      attr_accessor :context

      # Constrains effort on reasoning for reasoning models. Currently supported values
      # are `none`, `minimal`, `low`, `medium`, `high`, `xhigh`, and `max`. Reducing
      # reasoning effort can result in faster responses and fewer tokens used on
      # reasoning in a response. Not all reasoning models support every value. See the
      # [reasoning guide](https://developers.openai.com/api/docs/guides/reasoning) for
      # model-specific support.
      sig { returns(T.nilable(OpenAI::ReasoningEffort::OrSymbol)) }
      attr_accessor :effort

      # Experimental reasoning capabilities.
      sig { returns(T.nilable(OpenAI::Reasoning::Experimental)) }
      attr_reader :experimental

      sig { params(experimental: OpenAI::Reasoning::Experimental::OrHash).void }
      attr_writer :experimental

      # **Deprecated:** use `summary` instead.
      #
      # A summary of the reasoning performed by the model. This can be useful for
      # debugging and understanding the model's reasoning process. One of `auto`,
      # `concise`, or `detailed`.
      sig { returns(T.nilable(OpenAI::Reasoning::GenerateSummary::OrSymbol)) }
      attr_accessor :generate_summary

      # Controls the reasoning execution mode for the request.
      #
      # When returned on a response, this is the effective execution mode.
      sig { returns(T.nilable(T.any(String, OpenAI::Reasoning::Mode::OrSymbol))) }
      attr_reader :mode

      sig { params(mode: T.any(String, OpenAI::Reasoning::Mode::OrSymbol)).void }
      attr_writer :mode

      # A summary of the reasoning performed by the model. This can be useful for
      # debugging and understanding the model's reasoning process. One of `auto`,
      # `concise`, or `detailed`.
      #
      # `concise` is supported for `computer-use-preview` models and all reasoning
      # models after `gpt-5`.
      sig { returns(T.nilable(OpenAI::Reasoning::Summary::OrSymbol)) }
      attr_accessor :summary

      # Configuration options for
      # [reasoning models](https://developers.openai.com/api/docs/guides/reasoning).
      sig do
        params(

          context: T.nilable(OpenAI::Reasoning::Context::OrSymbol),

          effort: T.nilable(OpenAI::ReasoningEffort::OrSymbol),

          experimental: OpenAI::Reasoning::Experimental::OrHash,

          generate_summary: T.nilable(OpenAI::Reasoning::GenerateSummary::OrSymbol),

          mode: T.any(String, OpenAI::Reasoning::Mode::OrSymbol),

          summary: T.nilable(OpenAI::Reasoning::Summary::OrSymbol)
        )
          .returns(T.attached_class)
      end
      def self.new(

        # Controls which reasoning items are rendered back to the model on later turns. If
        # omitted or set to `auto`, the model determines the context mode. The `gpt-5.6`
        # model family defaults to `all_turns`; earlier models default to `current_turn`.
        #
        # When returned on a response, this is the effective reasoning context mode used
        # for the response.
        context: nil,

        # Constrains effort on reasoning for reasoning models. Currently supported values
        # are `none`, `minimal`, `low`, `medium`, `high`, `xhigh`, and `max`. Reducing
        # reasoning effort can result in faster responses and fewer tokens used on
        # reasoning in a response. Not all reasoning models support every value. See the
        # [reasoning guide](https://developers.openai.com/api/docs/guides/reasoning) for
        # model-specific support.
        effort: nil,

        # Experimental reasoning capabilities.
        experimental: nil,

        # **Deprecated:** use `summary` instead.
        #
        # A summary of the reasoning performed by the model. This can be useful for
        # debugging and understanding the model's reasoning process. One of `auto`,
        # `concise`, or `detailed`.
        generate_summary: nil,

        # Controls the reasoning execution mode for the request.
        #
        # When returned on a response, this is the effective execution mode.
        mode: nil,

        # A summary of the reasoning performed by the model. This can be useful for
        # debugging and understanding the model's reasoning process. One of `auto`,
        # `concise`, or `detailed`.
        #
        # `concise` is supported for `computer-use-preview` models and all reasoning
        # models after `gpt-5`.

        summary: nil
      )
      end

      sig do
        override.returns(
          {
            context: T.nilable(OpenAI::Reasoning::Context::OrSymbol),
            effort: T.nilable(OpenAI::ReasoningEffort::OrSymbol),
            experimental: OpenAI::Reasoning::Experimental,
            generate_summary: T.nilable(OpenAI::Reasoning::GenerateSummary::OrSymbol),
            mode: T.any(String, OpenAI::Reasoning::Mode::OrSymbol),
            summary: T.nilable(OpenAI::Reasoning::Summary::OrSymbol)
          }
        )
      end
      def to_hash
      end

      # Controls which reasoning items are rendered back to the model on later turns. If
      # omitted or set to `auto`, the model determines the context mode. The `gpt-5.6`
      # model family defaults to `all_turns`; earlier models default to `current_turn`.
      #
      # When returned on a response, this is the effective reasoning context mode used
      # for the response.
      module Context
        extend OpenAI::Internal::Type::Enum

        TaggedSymbol = T.type_alias { T.all(Symbol, OpenAI::Reasoning::Context) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        AUTO = T.let(:auto, OpenAI::Reasoning::Context::TaggedSymbol)
        CURRENT_TURN = T.let(:current_turn, OpenAI::Reasoning::Context::TaggedSymbol)
        ALL_TURNS = T.let(:all_turns, OpenAI::Reasoning::Context::TaggedSymbol)

        sig { override.returns(T::Array[OpenAI::Reasoning::Context::TaggedSymbol]) }
        def self.values
        end
      end

      class Experimental < OpenAI::Internal::Type::BaseModel
        OrHash = T.type_alias do
          T.any(
            OpenAI::Reasoning::Experimental,
            OpenAI::Internal::AnyHash
          )
        end

        # To enable persistent reasoning, set `deadline` to `"24h"`, enable the `clock`
        # tool, and omit `reasoning.effort` or set it to null. Tool results and mid-turn
        # instructions keep the existing deadline. A new user turn after a final answer
        # starts another 24 hours.
        sig { returns(T.nilable(OpenAI::Reasoning::Experimental::Persistent)) }
        attr_reader :persistent

        sig { params(persistent: OpenAI::Reasoning::Experimental::Persistent::OrHash).void }
        attr_writer :persistent

        # Experimental reasoning capabilities.
        sig do
          params(

            persistent: OpenAI::Reasoning::Experimental::Persistent::OrHash
          )
            .returns(T.attached_class)
        end
        def self.new(

          # To enable persistent reasoning, set `deadline` to `"24h"`, enable the `clock`
          # tool, and omit `reasoning.effort` or set it to null. Tool results and mid-turn
          # instructions keep the existing deadline. A new user turn after a final answer
          # starts another 24 hours.

          persistent: nil
        )
        end

        sig do
          override.returns(
            {persistent: OpenAI::Reasoning::Experimental::Persistent}
          )
        end
        def to_hash
        end

        class Persistent < OpenAI::Internal::Type::BaseModel
          OrHash = T.type_alias do
            T.any(
              OpenAI::Reasoning::Experimental::Persistent,
              OpenAI::Internal::AnyHash
            )
          end

          # Allow up to 24 hours for the turn, including time spent waiting for tools. The
          # `reasoning_deadline` item records the exact UTC cutoff.
          sig { returns(Symbol) }
          attr_accessor :deadline

          # To enable persistent reasoning, set `deadline` to `"24h"`, enable the `clock`
          # tool, and omit `reasoning.effort` or set it to null. Tool results and mid-turn
          # instructions keep the existing deadline. A new user turn after a final answer
          # starts another 24 hours.
          sig do
            params(

              deadline: Symbol
            )
              .returns(T.attached_class)
          end
          def self.new(

            # Allow up to 24 hours for the turn, including time spent waiting for tools. The
            # `reasoning_deadline` item records the exact UTC cutoff.

            deadline: :"24h"
          )
          end

          sig do
            override.returns(
              {deadline: Symbol}
            )
          end
          def to_hash
          end

        end
      end

      # **Deprecated:** use `summary` instead.
      #
      # A summary of the reasoning performed by the model. This can be useful for
      # debugging and understanding the model's reasoning process. One of `auto`,
      # `concise`, or `detailed`.
      module GenerateSummary
        extend OpenAI::Internal::Type::Enum

        TaggedSymbol = T.type_alias { T.all(Symbol, OpenAI::Reasoning::GenerateSummary) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        AUTO = T.let(:auto, OpenAI::Reasoning::GenerateSummary::TaggedSymbol)
        CONCISE = T.let(:concise, OpenAI::Reasoning::GenerateSummary::TaggedSymbol)
        DETAILED = T.let(:detailed, OpenAI::Reasoning::GenerateSummary::TaggedSymbol)

        sig { override.returns(T::Array[OpenAI::Reasoning::GenerateSummary::TaggedSymbol]) }
        def self.values
        end
      end

      # Controls the reasoning execution mode for the request.
      #
      # When returned on a response, this is the effective execution mode.
      module Mode
        extend OpenAI::Internal::Type::Union

        Variants = T.type_alias { T.any(String, OpenAI::Reasoning::Mode::TaggedSymbol) }

        sig { override.returns(T::Array[OpenAI::Reasoning::Mode::Variants]) }
        def self.variants
        end

        TaggedSymbol = T.type_alias do
          T.all(Symbol, OpenAI::Reasoning::Mode)
        end

        OrSymbol = T.type_alias { T.any(Symbol, String) }

        STANDARD = T.let(:standard, OpenAI::Reasoning::Mode::TaggedSymbol)
        PRO = T.let(:pro, OpenAI::Reasoning::Mode::TaggedSymbol)

      end

      # A summary of the reasoning performed by the model. This can be useful for
      # debugging and understanding the model's reasoning process. One of `auto`,
      # `concise`, or `detailed`.
      #
      # `concise` is supported for `computer-use-preview` models and all reasoning
      # models after `gpt-5`.
      module Summary
        extend OpenAI::Internal::Type::Enum

        TaggedSymbol = T.type_alias { T.all(Symbol, OpenAI::Reasoning::Summary) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        AUTO = T.let(:auto, OpenAI::Reasoning::Summary::TaggedSymbol)
        CONCISE = T.let(:concise, OpenAI::Reasoning::Summary::TaggedSymbol)
        DETAILED = T.let(:detailed, OpenAI::Reasoning::Summary::TaggedSymbol)

        sig { override.returns(T::Array[OpenAI::Reasoning::Summary::TaggedSymbol]) }
        def self.values
        end
      end

    end

  end
end
