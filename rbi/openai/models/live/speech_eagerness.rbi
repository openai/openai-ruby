# typed: strong

module OpenAI
  module Models

    module Live

      module SpeechEagerness
        extend OpenAI::Internal::Type::Enum

        TaggedSymbol = T.type_alias { T.all(Symbol, OpenAI::Live::SpeechEagerness) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        LOW = T.let(:low, OpenAI::Live::SpeechEagerness::TaggedSymbol)
        MEDIUM = T.let(:medium, OpenAI::Live::SpeechEagerness::TaggedSymbol)
        HIGH = T.let(:high, OpenAI::Live::SpeechEagerness::TaggedSymbol)

        sig { override.returns(T::Array[OpenAI::Live::SpeechEagerness::TaggedSymbol]) }
        def self.values
        end
      end

    end

  end
end
