# typed: strong

module OpenAI
  module Models

    module Beta

      class AgentSessionAccessPrograms < OpenAI::Internal::Type::BaseModel

        OrHash = T.type_alias do
          T.any(
            OpenAI::Beta::AgentSessionAccessPrograms,
            OpenAI::Internal::AnyHash
          )
        end

        # The cyber access program explicitly selected for this session.
        sig { returns(OpenAI::Beta::AgentSessionAccessPrograms::Cyber::TaggedSymbol) }
        attr_accessor :cyber

        sig do
          params(

            cyber: OpenAI::Beta::AgentSessionAccessPrograms::Cyber::OrSymbol
          )
            .returns(T.attached_class)
        end
        def self.new(

          # The cyber access program explicitly selected for this session.

          cyber:
        )
        end

        sig do
          override.returns(
            {cyber: OpenAI::Beta::AgentSessionAccessPrograms::Cyber::TaggedSymbol}
          )
        end
        def to_hash
        end

        # The cyber access program explicitly selected for this session.
        module Cyber
          extend OpenAI::Internal::Type::Enum

          TaggedSymbol = T.type_alias { T.all(Symbol, OpenAI::Beta::AgentSessionAccessPrograms::Cyber) }
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          STANDARD = T.let(:standard, OpenAI::Beta::AgentSessionAccessPrograms::Cyber::TaggedSymbol)
          DAYBREAK_BLUE = T.let(:daybreak_blue, OpenAI::Beta::AgentSessionAccessPrograms::Cyber::TaggedSymbol)
          DAYBREAK_RED = T.let(:daybreak_red, OpenAI::Beta::AgentSessionAccessPrograms::Cyber::TaggedSymbol)

          sig { override.returns(T::Array[OpenAI::Beta::AgentSessionAccessPrograms::Cyber::TaggedSymbol]) }
          def self.values
          end
        end

      end

    end

  end
end
