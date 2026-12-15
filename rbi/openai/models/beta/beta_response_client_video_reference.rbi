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

        # Marks the end of the prompt prefix through this reference, before any reads.
        sig { returns(T.nilable(OpenAI::Beta::BetaResponseClientVideoReference::PromptCacheBreakpoint)) }
        attr_reader :prompt_cache_breakpoint

        sig {
          params(
            prompt_cache_breakpoint: T.nilable(
              OpenAI::Beta::BetaResponseClientVideoReference::PromptCacheBreakpoint::OrHash
            )
          )
            .void
        }
        attr_writer :prompt_cache_breakpoint

        # A video the client reads locally.
        sig do
          params(

            video_id: String,

            prompt_cache_breakpoint: T.nilable(
              OpenAI::Beta::BetaResponseClientVideoReference::PromptCacheBreakpoint::OrHash
            ),

            execution: Symbol,

            type: Symbol
          )
            .returns(T.attached_class)
        end
        def self.new(

          # The client video ID, 1 to 64 UTF-8 bytes.
          video_id:,

          # Marks the end of the prompt prefix through this reference, before any reads.
          prompt_cache_breakpoint: nil,

          execution: :client,

          type: :input_video_reference
        )
        end

        sig do
          override.returns(
            {
              execution: Symbol,
              type: Symbol,
              video_id: String,
              prompt_cache_breakpoint: T.nilable(OpenAI::Beta::BetaResponseClientVideoReference::PromptCacheBreakpoint)
            }
          )
        end
        def to_hash
        end

        class PromptCacheBreakpoint < OpenAI::Internal::Type::BaseModel
          OrHash = T.type_alias do
            T.any(
              OpenAI::Beta::BetaResponseClientVideoReference::PromptCacheBreakpoint,
              OpenAI::Internal::AnyHash
            )
          end

          # The breakpoint mode. Always `explicit`.
          sig { returns(Symbol) }
          attr_accessor :mode

          # The minimum lifetime of this cache breakpoint. Defaults to the request TTL.
          sig {
            returns(T.nilable(OpenAI::Beta::BetaResponseClientVideoReference::PromptCacheBreakpoint::Ttl::OrSymbol))
          }
          attr_reader :ttl

          sig {
            params(ttl: OpenAI::Beta::BetaResponseClientVideoReference::PromptCacheBreakpoint::Ttl::OrSymbol).void
          }
          attr_writer :ttl

          # Marks the end of the prompt prefix through this reference, before any reads.
          sig do
            params(

              ttl: OpenAI::Beta::BetaResponseClientVideoReference::PromptCacheBreakpoint::Ttl::OrSymbol,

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
              {mode: Symbol, ttl: OpenAI::Beta::BetaResponseClientVideoReference::PromptCacheBreakpoint::Ttl::OrSymbol}
            )
          end
          def to_hash
          end

          # The minimum lifetime of this cache breakpoint. Defaults to the request TTL.
          module Ttl
            extend OpenAI::Internal::Type::Enum

            TaggedSymbol = T.type_alias {
              T.all(Symbol, OpenAI::Beta::BetaResponseClientVideoReference::PromptCacheBreakpoint::Ttl)
            }
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            TTL_30M = T.let(
              :"30m",
              OpenAI::Beta::BetaResponseClientVideoReference::PromptCacheBreakpoint::Ttl::TaggedSymbol
            )
            TTL_12H = T.let(
              :"12h",
              OpenAI::Beta::BetaResponseClientVideoReference::PromptCacheBreakpoint::Ttl::TaggedSymbol
            )

            sig {
              override.returns(
                T::Array[OpenAI::Beta::BetaResponseClientVideoReference::PromptCacheBreakpoint::Ttl::TaggedSymbol]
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
