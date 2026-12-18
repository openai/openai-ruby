# typed: strong

module OpenAI
  module Models

    BetaHostedToolReference = Beta::BetaHostedToolReference

    module Beta

      class BetaHostedToolReference < OpenAI::Internal::Type::BaseModel

        OrHash = T.type_alias do
          T.any(
            OpenAI::Beta::BetaHostedToolReference,
            OpenAI::Internal::AnyHash
          )
        end

        sig { returns(OpenAI::Beta::BetaHostedToolReference::Type::OrSymbol) }
        attr_accessor :type

        sig do
          params(

            type: OpenAI::Beta::BetaHostedToolReference::Type::OrSymbol
          )
            .returns(T.attached_class)
        end
        def self.new(

          type:
        )
        end

        sig do
          override.returns(
            {type: OpenAI::Beta::BetaHostedToolReference::Type::OrSymbol}
          )
        end
        def to_hash
        end

        module Type
          extend OpenAI::Internal::Type::Enum

          TaggedSymbol = T.type_alias { T.all(Symbol, OpenAI::Beta::BetaHostedToolReference::Type) }
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          CODE_INTERPRETER = T.let(:code_interpreter, OpenAI::Beta::BetaHostedToolReference::Type::TaggedSymbol)
          PROGRAMMATIC_TOOL_CALLING = T.let(
            :programmatic_tool_calling,
            OpenAI::Beta::BetaHostedToolReference::Type::TaggedSymbol
          )
          CLOCK = T.let(:clock, OpenAI::Beta::BetaHostedToolReference::Type::TaggedSymbol)
          TOOL_SEARCH = T.let(:tool_search, OpenAI::Beta::BetaHostedToolReference::Type::TaggedSymbol)
          FILE_SEARCH = T.let(:file_search, OpenAI::Beta::BetaHostedToolReference::Type::TaggedSymbol)
          WEB_SEARCH = T.let(:web_search, OpenAI::Beta::BetaHostedToolReference::Type::TaggedSymbol)
          WEB_SEARCH_PREVIEW = T.let(:web_search_preview, OpenAI::Beta::BetaHostedToolReference::Type::TaggedSymbol)
          WEB_SEARCH_PREVIEW_2025_03_11 = T.let(
            :web_search_preview_2025_03_11,
            OpenAI::Beta::BetaHostedToolReference::Type::TaggedSymbol
          )
          WEB_SEARCH_2025_08_26 = T.let(
            :web_search_2025_08_26,
            OpenAI::Beta::BetaHostedToolReference::Type::TaggedSymbol
          )
          IMAGE_GENERATION = T.let(:image_generation, OpenAI::Beta::BetaHostedToolReference::Type::TaggedSymbol)
          COMPUTER = T.let(:computer, OpenAI::Beta::BetaHostedToolReference::Type::TaggedSymbol)
          COMPUTER_USE_PREVIEW = T.let(:computer_use_preview, OpenAI::Beta::BetaHostedToolReference::Type::TaggedSymbol)
          SHELL = T.let(:shell, OpenAI::Beta::BetaHostedToolReference::Type::TaggedSymbol)
          APPLY_PATCH = T.let(:apply_patch, OpenAI::Beta::BetaHostedToolReference::Type::TaggedSymbol)

          sig { override.returns(T::Array[OpenAI::Beta::BetaHostedToolReference::Type::TaggedSymbol]) }
          def self.values
          end
        end

      end

    end

  end
end
