# typed: strong

module OpenAI
  module Models

    # Use `json` with `gpt-transcribe`. This model does not support `verbose_json` or
    # `diarized_json`. Legacy `whisper-1` also supports `text`, `srt`, `verbose_json`
    # and `vtt`. The legacy `gpt-4o-transcribe` and `gpt-4o-mini-transcribe` models
    # support `json`. For `gpt-4o-transcribe-diarize`, use `json`, `text`, or
    # `diarized_json`. Only `diarized_json` returns speaker annotations.
    module AudioResponseFormat
      extend OpenAI::Internal::Type::Enum

      TaggedSymbol = T.type_alias { T.all(Symbol, OpenAI::AudioResponseFormat) }
      OrSymbol = T.type_alias { T.any(Symbol, String) }

      JSON = T.let(:json, OpenAI::AudioResponseFormat::TaggedSymbol)
      TEXT = T.let(:text, OpenAI::AudioResponseFormat::TaggedSymbol)
      SRT = T.let(:srt, OpenAI::AudioResponseFormat::TaggedSymbol)
      VERBOSE_JSON = T.let(:verbose_json, OpenAI::AudioResponseFormat::TaggedSymbol)
      VTT = T.let(:vtt, OpenAI::AudioResponseFormat::TaggedSymbol)
      DIARIZED_JSON = T.let(:diarized_json, OpenAI::AudioResponseFormat::TaggedSymbol)

      sig { override.returns(T::Array[OpenAI::AudioResponseFormat::TaggedSymbol]) }
      def self.values
      end
    end

  end
end
