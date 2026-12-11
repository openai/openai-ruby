# frozen_string_literal: true

module OpenAI
  module Internal
    # Compaction can return historical nested audio with the same type tag.
    # Keep its Hash representation so existing callers can replay it.
    module ReturnedInputAudio
      def coerce(value, state:)
        if value.is_a?(Hash) && (value.key?(:input_audio) || value.key?("input_audio"))
          return value
        end

        super
      end
    end
  end

  Models::Responses::ResponseReturnedInputAudio.extend(Internal::ReturnedInputAudio)
  Models::Beta::BetaResponseReturnedInputAudio.extend(Internal::ReturnedInputAudio)
end
