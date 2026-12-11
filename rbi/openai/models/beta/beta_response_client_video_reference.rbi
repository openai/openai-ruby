# typed: strong

module OpenAI
  module Models

    BetaResponseClientVideoReference = Beta::BetaResponseClientVideoReference

    module Beta

      class BetaResponseClientVideoReference < OpenAI::Internal::Type::BaseModel

        OrHash = T.type_alias do
          T.any(
            OpenAI::Beta::BetaResponseClientVideoReference,
            OpenAI::Internal::AnyHash
          )
        end

        sig { returns(Symbol) }
        attr_accessor :execution

        sig { returns(Symbol) }
        attr_accessor :type

        # The client video ID, 1 to 64 UTF-8 bytes.
        sig { returns(String) }
        attr_accessor :video_id

        # A video the client reads locally.
        sig do
          params(

            video_id: String,

            execution: Symbol,

            type: Symbol
          )
            .returns(T.attached_class)
        end
        def self.new(

          # The client video ID, 1 to 64 UTF-8 bytes.
          video_id:,

          execution: :client,

          type: :input_video_reference
        )
        end

        sig do
          override.returns(
            {execution: Symbol, type: Symbol, video_id: String}
          )
        end
        def to_hash
        end

      end

    end

  end
end
