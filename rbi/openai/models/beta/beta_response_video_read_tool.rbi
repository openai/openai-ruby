# typed: strong

module OpenAI
  module Models

    BetaResponseVideoReadTool = Beta::BetaResponseVideoReadTool

    module Beta

      class BetaResponseVideoReadTool < OpenAI::Internal::Type::BaseModel

        OrHash = T.type_alias do
          T.any(
            OpenAI::Beta::BetaResponseVideoReadTool,
            OpenAI::Internal::AnyHash
          )
        end

        # Where to read the video source.
        sig { returns(OpenAI::Beta::BetaResponseVideoReadTool::Execution::OrSymbol) }
        attr_accessor :execution

        # The tool type. Always `video_read`.
        sig { returns(Symbol) }
        attr_accessor :type

        # Reads metadata, frames, and audio from video references in user messages. Supply
        # this tool once. Set `execution` on the tool and each new reference to the same
        # value. With `server`, supply a Files API `file_id` on the reference. The service
        # performs reads and includes calls and their outputs in the response. With
        # `client`, supply a local `video_id` and fulfill the returned calls. Hosted reads
        # require unrestricted processing and cannot be combined with tools that require a
        # client handoff. In the beta Responses API, hosted reads also cannot be combined
        # with `multi_agent.enabled: true`. Both modes support response creation and
        # compaction. Neither mode supports Conversations, signed assistant history, or
        # input token counting. Background requests require `store: false` and inline
        # history without `previous_response_id`. For client reads with `store: true`,
        # send the matching tool outputs with `previous_response_id` set to the response
        # that requested them. With stateless HTTP, replay prior input and response items
        # in order before appending the tool outputs. For hosted replay, include the
        # original video reference and completed calls with their matching results in
        # order. On a WebSocket connection, use `previous_response_id` on that same
        # connection to continue an unstored response. The combined inline image and audio
        # data in `input`, including data URL prefixes and encoded bytes, must be less
        # than 512 MiB per request.
        sig do
          params(

            execution: OpenAI::Beta::BetaResponseVideoReadTool::Execution::OrSymbol,

            type: Symbol
          )
            .returns(T.attached_class)
        end
        def self.new(

          # Where to read the video source.
          execution:,

          # The tool type. Always `video_read`.

          type: :video_read
        )
        end

        sig do
          override.returns(
            {execution: OpenAI::Beta::BetaResponseVideoReadTool::Execution::OrSymbol, type: Symbol}
          )
        end
        def to_hash
        end

        # Where to read the video source.
        module Execution
          extend OpenAI::Internal::Type::Enum

          TaggedSymbol = T.type_alias { T.all(Symbol, OpenAI::Beta::BetaResponseVideoReadTool::Execution) }
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          CLIENT = T.let(:client, OpenAI::Beta::BetaResponseVideoReadTool::Execution::TaggedSymbol)
          SERVER = T.let(:server, OpenAI::Beta::BetaResponseVideoReadTool::Execution::TaggedSymbol)

          sig { override.returns(T::Array[OpenAI::Beta::BetaResponseVideoReadTool::Execution::TaggedSymbol]) }
          def self.values
          end
        end

      end

    end

  end
end
