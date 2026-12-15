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

        # Marks the end of the prompt prefix through this reference, before any reads.
        sig { returns(T.nilable(OpenAI::Beta::BetaResponseHostedVideoReference::PromptCacheBreakpoint)) }
        attr_reader :prompt_cache_breakpoint

        sig {
          params(
            prompt_cache_breakpoint: T.nilable(
              OpenAI::Beta::BetaResponseHostedVideoReference::PromptCacheBreakpoint::OrHash
            )
          )
            .void
        }
        attr_writer :prompt_cache_breakpoint

        # An uploaded video the server reads through the Files API.
        sig do
          params(

            file_id: String,

            prompt_cache_breakpoint: T.nilable(
              OpenAI::Beta::BetaResponseHostedVideoReference::PromptCacheBreakpoint::OrHash
            ),

            execution: Symbol,

            type: Symbol
          )
            .returns(T.attached_class)
        end
        def self.new(

          # The ID of the uploaded video file, 1 to 64 UTF-8 bytes.
          file_id:,

          # Marks the end of the prompt prefix through this reference, before any reads.
          prompt_cache_breakpoint: nil,

          execution: :server,

          type: :input_video_reference
        )
        end

        sig do
          override.returns(
            {
              execution: Symbol,
              file_id: String,
              type: Symbol,
              prompt_cache_breakpoint: T.nilable(OpenAI::Beta::BetaResponseHostedVideoReference::PromptCacheBreakpoint)
            }
          )
        end
        def to_hash
        end

        class PromptCacheBreakpoint < OpenAI::Internal::Type::BaseModel
          OrHash = T.type_alias do
            T.any(
              OpenAI::Beta::BetaResponseHostedVideoReference::PromptCacheBreakpoint,
              OpenAI::Internal::AnyHash
            )
          end

          # The breakpoint mode. Always `explicit`.
          sig { returns(Symbol) }
          attr_accessor :mode

          # The minimum lifetime of this cache breakpoint. Defaults to the request TTL.
          sig {
            returns(T.nilable(OpenAI::Beta::BetaResponseHostedVideoReference::PromptCacheBreakpoint::Ttl::OrSymbol))
          }
          attr_reader :ttl

          sig {
            params(ttl: OpenAI::Beta::BetaResponseHostedVideoReference::PromptCacheBreakpoint::Ttl::OrSymbol).void
          }
          attr_writer :ttl

          # Marks the end of the prompt prefix through this reference, before any reads.
          sig do
            params(

              ttl: OpenAI::Beta::BetaResponseHostedVideoReference::PromptCacheBreakpoint::Ttl::OrSymbol,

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
              {mode: Symbol, ttl: OpenAI::Beta::BetaResponseHostedVideoReference::PromptCacheBreakpoint::Ttl::OrSymbol}
            )
          end
          def to_hash
          end

          # The minimum lifetime of this cache breakpoint. Defaults to the request TTL.
          module Ttl
            extend OpenAI::Internal::Type::Enum

            TaggedSymbol = T.type_alias {
              T.all(Symbol, OpenAI::Beta::BetaResponseHostedVideoReference::PromptCacheBreakpoint::Ttl)
            }
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            TTL_30M = T.let(
              :"30m",
              OpenAI::Beta::BetaResponseHostedVideoReference::PromptCacheBreakpoint::Ttl::TaggedSymbol
            )
            TTL_12H = T.let(
              :"12h",
              OpenAI::Beta::BetaResponseHostedVideoReference::PromptCacheBreakpoint::Ttl::TaggedSymbol
            )

            sig {
              override.returns(
                T::Array[OpenAI::Beta::BetaResponseHostedVideoReference::PromptCacheBreakpoint::Ttl::TaggedSymbol]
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
