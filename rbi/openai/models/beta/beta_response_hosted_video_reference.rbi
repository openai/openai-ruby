# typed: strong

module OpenAI
  module Models

    BetaResponseHostedVideoReference = Beta::BetaResponseHostedVideoReference

    module Beta

      class BetaResponseHostedVideoReference < OpenAI::Internal::Type::BaseModel

        OrHash = T.type_alias do
          T.any(
            OpenAI::Beta::BetaResponseHostedVideoReference,
            OpenAI::Internal::AnyHash
          )
        end

        sig { returns(Symbol) }
        attr_accessor :execution

        # The ID of the uploaded video file, 1 to 64 UTF-8 bytes.
        sig { returns(String) }
        attr_accessor :file_id

        sig { returns(Symbol) }
        attr_accessor :type

        # An uploaded video the server reads through the Files API.
        sig do
          params(

            file_id: String,

            execution: Symbol,

            type: Symbol
          )
            .returns(T.attached_class)
        end
        def self.new(

          # The ID of the uploaded video file, 1 to 64 UTF-8 bytes.
          file_id:,

          execution: :server,

          type: :input_video_reference
        )
        end

        sig do
          override.returns(
            {execution: Symbol, file_id: String, type: Symbol}
          )
        end
        def to_hash
        end

      end

    end

  end
end
