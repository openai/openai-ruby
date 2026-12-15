# frozen_string_literal: true

module OpenAI
  module Models
    # Use `json` with `gpt-transcribe`. This model does not support `verbose_json` or
    # `diarized_json`. Legacy `whisper-1` also supports `text`, `srt`, `verbose_json`
    # and `vtt`. The legacy `gpt-4o-transcribe` and `gpt-4o-mini-transcribe` models
    # support `json`. For `gpt-4o-transcribe-diarize`, use `json`, `text`, or
    # `diarized_json`. Only `diarized_json` returns speaker annotations.
    module AudioResponseFormat
      extend OpenAI::Internal::Type::Enum

      JSON = :json
      TEXT = :text
      SRT = :srt
      VERBOSE_JSON = :verbose_json
      VTT = :vtt
      DIARIZED_JSON = :diarized_json

      # @!method self.values
      #   @return [Array<Symbol>]
    end
  end
end
