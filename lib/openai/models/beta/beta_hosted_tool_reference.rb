# frozen_string_literal: true

module OpenAI
  module Models
    module Beta
      class BetaHostedToolReference < OpenAI::Internal::Type::BaseModel
        # @!attribute type
        #
        #   @return [Symbol, OpenAI::Models::Beta::BetaHostedToolReference::Type]
        required :type, enum: -> { OpenAI::Beta::BetaHostedToolReference::Type }

        # @!method initialize(type:)
        #   @param type [Symbol, OpenAI::Models::Beta::BetaHostedToolReference::Type]

        # @see OpenAI::Models::Beta::BetaHostedToolReference#type
        module Type
          extend OpenAI::Internal::Type::Enum

          CODE_INTERPRETER = :code_interpreter
          PROGRAMMATIC_TOOL_CALLING = :programmatic_tool_calling
          CLOCK = :clock
          TOOL_SEARCH = :tool_search
          FILE_SEARCH = :file_search
          WEB_SEARCH = :web_search
          WEB_SEARCH_PREVIEW = :web_search_preview
          WEB_SEARCH_PREVIEW_2025_03_11 = :web_search_preview_2025_03_11
          WEB_SEARCH_2025_08_26 = :web_search_2025_08_26
          IMAGE_GENERATION = :image_generation
          COMPUTER = :computer
          COMPUTER_USE_PREVIEW = :computer_use_preview
          SHELL = :shell
          APPLY_PATCH = :apply_patch

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end
    end

    BetaHostedToolReference = Beta::BetaHostedToolReference
  end
end
