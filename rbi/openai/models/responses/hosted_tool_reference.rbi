# typed: strong

module OpenAI
  module Models

    module Responses

      class HostedToolReference < OpenAI::Internal::Type::BaseModel

        OrHash = T.type_alias do
          T.any(
            OpenAI::Responses::HostedToolReference,
            OpenAI::Internal::AnyHash
          )
        end

        sig { returns(OpenAI::Responses::HostedToolReference::Type::OrSymbol) }
        attr_accessor :type

        sig do
          params(

            type: OpenAI::Responses::HostedToolReference::Type::OrSymbol
          )
            .returns(T.attached_class)
        end
        def self.new(

          type:
        )
        end

        sig do
          override.returns(
            {type: OpenAI::Responses::HostedToolReference::Type::OrSymbol}
          )
        end
        def to_hash
        end

        module Type
          extend OpenAI::Internal::Type::Enum

          TaggedSymbol = T.type_alias { T.all(Symbol, OpenAI::Responses::HostedToolReference::Type) }
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          CODE_INTERPRETER = T.let(:code_interpreter, OpenAI::Responses::HostedToolReference::Type::TaggedSymbol)
          PROGRAMMATIC_TOOL_CALLING = T.let(
            :programmatic_tool_calling,
            OpenAI::Responses::HostedToolReference::Type::TaggedSymbol
          )
          CLOCK = T.let(:clock, OpenAI::Responses::HostedToolReference::Type::TaggedSymbol)
          TOOL_SEARCH = T.let(:tool_search, OpenAI::Responses::HostedToolReference::Type::TaggedSymbol)
          FILE_SEARCH = T.let(:file_search, OpenAI::Responses::HostedToolReference::Type::TaggedSymbol)
          WEB_SEARCH = T.let(:web_search, OpenAI::Responses::HostedToolReference::Type::TaggedSymbol)
          WEB_SEARCH_PREVIEW = T.let(:web_search_preview, OpenAI::Responses::HostedToolReference::Type::TaggedSymbol)
          WEB_SEARCH_PREVIEW_2025_03_11 = T.let(
            :web_search_preview_2025_03_11,
            OpenAI::Responses::HostedToolReference::Type::TaggedSymbol
          )
          WEB_SEARCH_2025_08_26 = T.let(
            :web_search_2025_08_26,
            OpenAI::Responses::HostedToolReference::Type::TaggedSymbol
          )
          IMAGE_GENERATION = T.let(:image_generation, OpenAI::Responses::HostedToolReference::Type::TaggedSymbol)
          COMPUTER = T.let(:computer, OpenAI::Responses::HostedToolReference::Type::TaggedSymbol)
          COMPUTER_USE_PREVIEW = T.let(
            :computer_use_preview,
            OpenAI::Responses::HostedToolReference::Type::TaggedSymbol
          )
          SHELL = T.let(:shell, OpenAI::Responses::HostedToolReference::Type::TaggedSymbol)
          APPLY_PATCH = T.let(:apply_patch, OpenAI::Responses::HostedToolReference::Type::TaggedSymbol)

          sig { override.returns(T::Array[OpenAI::Responses::HostedToolReference::Type::TaggedSymbol]) }
          def self.values
          end
        end

      end

    end

  end
end
