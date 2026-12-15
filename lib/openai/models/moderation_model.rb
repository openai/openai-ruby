# frozen_string_literal: true

module OpenAI
  module Models
    module ModerationModel
      extend OpenAI::Internal::Type::Enum

      OMNI_MODERATION_LATEST = :"omni-moderation-latest"
      OMNI_MODERATION_2024_09_26 = :"omni-moderation-2024-09-26"
      # @deprecated Announced shutdown date: 2025-10-27. See
      # https://developers.openai.com/api/docs/deprecations for details and recommended
      # replacements.
      TEXT_MODERATION_LATEST = :"text-moderation-latest"
      # @deprecated Announced shutdown date: 2025-10-27. See
      # https://developers.openai.com/api/docs/deprecations for details and recommended
      # replacements.
      TEXT_MODERATION_STABLE = :"text-moderation-stable"

      # @!method self.values
      #   @return [Array<Symbol>]
    end
  end
end
