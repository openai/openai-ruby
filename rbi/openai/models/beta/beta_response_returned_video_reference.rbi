# typed: strong

module OpenAI
  module Models

    BetaResponseReturnedVideoReference = Beta::BetaResponseReturnedVideoReference

    module Beta

      class BetaResponseReturnedVideoReference < OpenAI::Internal::Type::BaseModel

        OrHash = T.type_alias do
          T.any(
            OpenAI::Beta::BetaResponseReturnedVideoReference,
            OpenAI::Internal::AnyHash
          )
        end

        sig { returns(OpenAI::Beta::BetaResponseReturnedVideoReference::Execution::TaggedSymbol) }
        attr_accessor :execution

        sig { returns(Symbol) }
        attr_accessor :type

        # The uploaded file ID returned for server execution.
        sig { returns(T.nilable(String)) }
        attr_reader :file_id

        sig { params(file_id: String).void }
        attr_writer :file_id

        # Marks the exact end of a reusable prompt prefix. When `ttl` is omitted, the
        # breakpoint inherits the request's `prompt_cache_options.ttl`; the boundary is
        # not rounded to a token block.
        sig { returns(T.nilable(OpenAI::Beta::BetaResponseReturnedVideoReference::PromptCacheBreakpoint)) }
        attr_reader :prompt_cache_breakpoint

        sig {
          params(
            prompt_cache_breakpoint: OpenAI::Beta::BetaResponseReturnedVideoReference::PromptCacheBreakpoint::OrHash
          )
            .void
        }
        attr_writer :prompt_cache_breakpoint

        # The local identifier returned for client execution.
        sig { returns(T.nilable(String)) }
        attr_reader :video_id

        sig { params(video_id: String).void }
        attr_writer :video_id

        # A stored video reference with its resolved execution mode and source ID.
        sig do
          params(

            execution: OpenAI::Beta::BetaResponseReturnedVideoReference::Execution::OrSymbol,

            file_id: String,

            prompt_cache_breakpoint: OpenAI::Beta::BetaResponseReturnedVideoReference::PromptCacheBreakpoint::OrHash,

            video_id: String,

            type: Symbol
          )
            .returns(T.attached_class)
        end
        def self.new(

          execution:,

          # The uploaded file ID returned for server execution.
          file_id: nil,

          # Marks the exact end of a reusable prompt prefix. When `ttl` is omitted, the
          # breakpoint inherits the request's `prompt_cache_options.ttl`; the boundary is
          # not rounded to a token block.
          prompt_cache_breakpoint: nil,

          # The local identifier returned for client execution.
          video_id: nil,

          type: :input_video_reference
        )
        end

        sig do
          override.returns(
            {
              execution: OpenAI::Beta::BetaResponseReturnedVideoReference::Execution::TaggedSymbol,
              type: Symbol,
              file_id: String,
              prompt_cache_breakpoint: OpenAI::Beta::BetaResponseReturnedVideoReference::PromptCacheBreakpoint,
              video_id: String
            }
          )
        end
        def to_hash
        end

        module Execution
          extend OpenAI::Internal::Type::Enum

          TaggedSymbol = T.type_alias { T.all(Symbol, OpenAI::Beta::BetaResponseReturnedVideoReference::Execution) }
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          CLIENT = T.let(:client, OpenAI::Beta::BetaResponseReturnedVideoReference::Execution::TaggedSymbol)
          SERVER = T.let(:server, OpenAI::Beta::BetaResponseReturnedVideoReference::Execution::TaggedSymbol)

          sig { override.returns(T::Array[OpenAI::Beta::BetaResponseReturnedVideoReference::Execution::TaggedSymbol]) }
          def self.values
          end
        end

        class PromptCacheBreakpoint < OpenAI::Internal::Type::BaseModel
          OrHash = T.type_alias do
            T.any(
              OpenAI::Beta::BetaResponseReturnedVideoReference::PromptCacheBreakpoint,
              OpenAI::Internal::AnyHash
            )
          end

          # The breakpoint mode. Always `explicit`.
          sig { returns(Symbol) }
          attr_accessor :mode

          # The minimum lifetime of this cache breakpoint. Defaults to the request TTL.
          sig {
            returns(
              T.nilable(OpenAI::Beta::BetaResponseReturnedVideoReference::PromptCacheBreakpoint::Ttl::TaggedSymbol)
            )
          }
          attr_reader :ttl

          sig {
            params(ttl: OpenAI::Beta::BetaResponseReturnedVideoReference::PromptCacheBreakpoint::Ttl::OrSymbol).void
          }
          attr_writer :ttl

          # Marks the exact end of a reusable prompt prefix. When `ttl` is omitted, the
          # breakpoint inherits the request's `prompt_cache_options.ttl`; the boundary is
          # not rounded to a token block.
          sig do
            params(

              ttl: OpenAI::Beta::BetaResponseReturnedVideoReference::PromptCacheBreakpoint::Ttl::OrSymbol,

              mode: Symbol
            )
              .returns(T.attached_class)
          end
          def self.new(

            # The minimum lifetime of this cache breakpoint. Defaults to the request TTL.
            ttl: nil,

            # The breakpoint mode. Always `explicit`.

            mode: :explicit
          )
          end

          sig do
            override.returns(
              {
                mode: Symbol,
                ttl: OpenAI::Beta::BetaResponseReturnedVideoReference::PromptCacheBreakpoint::Ttl::TaggedSymbol
              }
            )
          end
          def to_hash
          end

          # The minimum lifetime of this cache breakpoint. Defaults to the request TTL.
          module Ttl
            extend OpenAI::Internal::Type::Enum

            TaggedSymbol = T.type_alias {
              T.all(Symbol, OpenAI::Beta::BetaResponseReturnedVideoReference::PromptCacheBreakpoint::Ttl)
            }
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            TTL_30M = T.let(
              :"30m",
              OpenAI::Beta::BetaResponseReturnedVideoReference::PromptCacheBreakpoint::Ttl::TaggedSymbol
            )
            TTL_12H = T.let(
              :"12h",
              OpenAI::Beta::BetaResponseReturnedVideoReference::PromptCacheBreakpoint::Ttl::TaggedSymbol
            )

            sig {
              override.returns(
                T::Array[OpenAI::Beta::BetaResponseReturnedVideoReference::PromptCacheBreakpoint::Ttl::TaggedSymbol]
              )
            }
            def self.values
            end
          end
        end

      end

    end

  end
end
