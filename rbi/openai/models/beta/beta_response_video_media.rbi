# typed: strong

module OpenAI
  module Models

    BetaResponseVideoMedia = Beta::BetaResponseVideoMedia

    module Beta

      class BetaResponseVideoMedia < OpenAI::Internal::Type::BaseModel

        OrHash = T.type_alias do
          T.any(
            OpenAI::Beta::BetaResponseVideoMedia,
            OpenAI::Internal::AnyHash
          )
        end

        sig { returns(T.nilable(OpenAI::Beta::BetaResponseVideoMedia::Audio)) }
        attr_reader :audio

        sig { params(audio: OpenAI::Beta::BetaResponseVideoMedia::Audio::OrHash).void }
        attr_writer :audio

        sig { returns(T.nilable(T::Array[OpenAI::Beta::BetaResponseVideoMedia::Frame])) }
        attr_reader :frames

        sig { params(frames: T::Array[OpenAI::Beta::BetaResponseVideoMedia::Frame::OrHash]).void }
        attr_writer :frames

        # Marks the exact end of a reusable prompt prefix. When `ttl` is omitted, the
        # breakpoint inherits the request's `prompt_cache_options.ttl`; the boundary is
        # not rounded to a token block.
        sig { returns(T.nilable(OpenAI::Beta::BetaResponseVideoMedia::PromptCacheBreakpoint)) }
        attr_reader :prompt_cache_breakpoint

        sig {
          params(prompt_cache_breakpoint: OpenAI::Beta::BetaResponseVideoMedia::PromptCacheBreakpoint::OrHash).void
        }
        attr_writer :prompt_cache_breakpoint

        # Timestamped frames and audio for a requested video interval.
        sig do
          params(

            audio: OpenAI::Beta::BetaResponseVideoMedia::Audio::OrHash,

            frames: T::Array[OpenAI::Beta::BetaResponseVideoMedia::Frame::OrHash],

            prompt_cache_breakpoint: OpenAI::Beta::BetaResponseVideoMedia::PromptCacheBreakpoint::OrHash
          )
            .returns(T.attached_class)
        end
        def self.new(

          audio: nil,

          frames: nil,

          # Marks the exact end of a reusable prompt prefix. When `ttl` is omitted, the
          # breakpoint inherits the request's `prompt_cache_options.ttl`; the boundary is
          # not rounded to a token block.

          prompt_cache_breakpoint: nil
        )
        end

        sig do
          override.returns(
            {
              audio: OpenAI::Beta::BetaResponseVideoMedia::Audio,
              frames: T::Array[OpenAI::Beta::BetaResponseVideoMedia::Frame],
              prompt_cache_breakpoint: OpenAI::Beta::BetaResponseVideoMedia::PromptCacheBreakpoint
            }
          )
        end
        def to_hash
        end

        class Audio < OpenAI::Internal::Type::BaseModel
          OrHash = T.type_alias do
            T.any(
              OpenAI::Beta::BetaResponseVideoMedia::Audio,
              OpenAI::Internal::AnyHash
            )
          end

          sig { returns(Float) }
          attr_accessor :start_seconds

          sig { returns(T.nilable(String)) }
          attr_reader :audio_url

          sig { params(audio_url: String).void }
          attr_writer :audio_url

          sig do
            params(

              start_seconds: Float,

              audio_url: String
            )
              .returns(T.attached_class)
          end
          def self.new(

            start_seconds:,

            audio_url: nil
          )
          end

          sig do
            override.returns(
              {start_seconds: Float, audio_url: String}
            )
          end
          def to_hash
          end

        end

        class Frame < OpenAI::Internal::Type::BaseModel
          OrHash = T.type_alias do
            T.any(
              OpenAI::Beta::BetaResponseVideoMedia::Frame,
              OpenAI::Internal::AnyHash
            )
          end

          sig { returns(Float) }
          attr_accessor :timestamp_seconds

          sig { returns(T.nilable(String)) }
          attr_reader :image_url

          sig { params(image_url: String).void }
          attr_writer :image_url

          sig do
            params(

              timestamp_seconds: Float,

              image_url: String
            )
              .returns(T.attached_class)
          end
          def self.new(

            timestamp_seconds:,

            image_url: nil
          )
          end

          sig do
            override.returns(
              {timestamp_seconds: Float, image_url: String}
            )
          end
          def to_hash
          end

        end

        class PromptCacheBreakpoint < OpenAI::Internal::Type::BaseModel
          OrHash = T.type_alias do
            T.any(
              OpenAI::Beta::BetaResponseVideoMedia::PromptCacheBreakpoint,
              OpenAI::Internal::AnyHash
            )
          end

          # The breakpoint mode. Always `explicit`.
          sig { returns(Symbol) }
          attr_accessor :mode

          # The minimum lifetime of this cache breakpoint. Defaults to the request TTL.
          sig { returns(T.nilable(OpenAI::Beta::BetaResponseVideoMedia::PromptCacheBreakpoint::Ttl::TaggedSymbol)) }
          attr_reader :ttl

          sig { params(ttl: OpenAI::Beta::BetaResponseVideoMedia::PromptCacheBreakpoint::Ttl::OrSymbol).void }
          attr_writer :ttl

          # Marks the exact end of a reusable prompt prefix. When `ttl` is omitted, the
          # breakpoint inherits the request's `prompt_cache_options.ttl`; the boundary is
          # not rounded to a token block.
          sig do
            params(

              ttl: OpenAI::Beta::BetaResponseVideoMedia::PromptCacheBreakpoint::Ttl::OrSymbol,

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
              {mode: Symbol, ttl: OpenAI::Beta::BetaResponseVideoMedia::PromptCacheBreakpoint::Ttl::TaggedSymbol}
            )
          end
          def to_hash
          end

          # The minimum lifetime of this cache breakpoint. Defaults to the request TTL.
          module Ttl
            extend OpenAI::Internal::Type::Enum

            TaggedSymbol = T.type_alias {
              T.all(Symbol, OpenAI::Beta::BetaResponseVideoMedia::PromptCacheBreakpoint::Ttl)
            }
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            TTL_30M = T.let(:"30m", OpenAI::Beta::BetaResponseVideoMedia::PromptCacheBreakpoint::Ttl::TaggedSymbol)
            TTL_12H = T.let(:"12h", OpenAI::Beta::BetaResponseVideoMedia::PromptCacheBreakpoint::Ttl::TaggedSymbol)

            sig {
              override.returns(T::Array[OpenAI::Beta::BetaResponseVideoMedia::PromptCacheBreakpoint::Ttl::TaggedSymbol])
            }
            def self.values
            end
          end
        end

      end

    end

  end
end
