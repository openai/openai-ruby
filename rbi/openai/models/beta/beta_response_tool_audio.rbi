# typed: strong

module OpenAI
  module Models

    BetaResponseToolAudio = Beta::BetaResponseToolAudio

    module Beta

      class BetaResponseToolAudio < OpenAI::Internal::Type::BaseModel

        OrHash = T.type_alias do
          T.any(
            OpenAI::Beta::BetaResponseToolAudio,
            OpenAI::Internal::AnyHash
          )
        end

        # The type of the input item. Always `input_audio`.
        sig { returns(Symbol) }
        attr_accessor :type

        # The base64-encoded audio data URL.
        sig { returns(T.nilable(String)) }
        attr_reader :audio_url

        sig { params(audio_url: String).void }
        attr_writer :audio_url

        # The ID of the uploaded audio file.
        sig { returns(T.nilable(String)) }
        attr_reader :file_id

        sig { params(file_id: String).void }
        attr_writer :file_id

        sig { returns(T.nilable(OpenAI::Beta::BetaResponseToolAudio::Format)) }
        attr_reader :format_

        sig { params(format_: OpenAI::Beta::BetaResponseToolAudio::Format::OrHash).void }
        attr_writer :format_

        # Marks the exact end of a reusable prompt prefix. When `ttl` is omitted, the
        # breakpoint inherits the request's `prompt_cache_options.ttl`; the boundary is
        # not rounded to a token block.
        sig { returns(T.nilable(OpenAI::Beta::BetaResponseToolAudio::PromptCacheBreakpoint)) }
        attr_reader :prompt_cache_breakpoint

        sig {
          params(prompt_cache_breakpoint: T.nilable(OpenAI::Beta::BetaResponseToolAudio::PromptCacheBreakpoint::OrHash))
            .void
        }
        attr_writer :prompt_cache_breakpoint

        # Each recording has exactly one uploaded file ID or base64 data URL. Submit tool
        # audio when creating a response over HTTP or WebSocket (`response.create`),
        # counting input tokens, or compacting. `response.steer` and direct Conversations
        # writes do not support tool audio.
        sig do
          params(

            audio_url: String,

            file_id: String,

            format_: OpenAI::Beta::BetaResponseToolAudio::Format::OrHash,

            prompt_cache_breakpoint: T.nilable(OpenAI::Beta::BetaResponseToolAudio::PromptCacheBreakpoint::OrHash),

            type: Symbol
          )
            .returns(T.attached_class)
        end
        def self.new(

          # The base64-encoded audio data URL.
          audio_url: nil,

          # The ID of the uploaded audio file.
          file_id: nil,

          format_: nil,

          # Marks the exact end of a reusable prompt prefix. When `ttl` is omitted, the
          # breakpoint inherits the request's `prompt_cache_options.ttl`; the boundary is
          # not rounded to a token block.
          prompt_cache_breakpoint: nil,

          # The type of the input item. Always `input_audio`.

          type: :input_audio
        )
        end

        sig do
          override.returns(
            {
              type: Symbol,
              audio_url: String,
              file_id: String,
              format_: OpenAI::Beta::BetaResponseToolAudio::Format,
              prompt_cache_breakpoint: T.nilable(OpenAI::Beta::BetaResponseToolAudio::PromptCacheBreakpoint)
            }
          )
        end
        def to_hash
        end

        class Format < OpenAI::Internal::Type::BaseModel
          OrHash = T.type_alias do
            T.any(
              OpenAI::Beta::BetaResponseToolAudio::Format,
              OpenAI::Internal::AnyHash
            )
          end

          # The source encoding, such as audio/pcm or audio/wav.
          sig { returns(String) }
          attr_accessor :type

          # The source sample rate in Hz for raw audio.
          sig { returns(T.nilable(Integer)) }
          attr_reader :sample_rate

          sig { params(sample_rate: Integer).void }
          attr_writer :sample_rate

          sig do
            params(

              type: String,

              sample_rate: Integer
            )
              .returns(T.attached_class)
          end
          def self.new(

            # The source encoding, such as audio/pcm or audio/wav.
            type:,

            # The source sample rate in Hz for raw audio.

            sample_rate: nil
          )
          end

          sig do
            override.returns(
              {type: String, sample_rate: Integer}
            )
          end
          def to_hash
          end

        end

        class PromptCacheBreakpoint < OpenAI::Internal::Type::BaseModel
          OrHash = T.type_alias do
            T.any(
              OpenAI::Beta::BetaResponseToolAudio::PromptCacheBreakpoint,
              OpenAI::Internal::AnyHash
            )
          end

          # The breakpoint mode. Always `explicit`.
          sig { returns(Symbol) }
          attr_accessor :mode

          # The minimum lifetime of this cache breakpoint. Defaults to the request TTL.
          sig { returns(T.nilable(OpenAI::Beta::BetaResponseToolAudio::PromptCacheBreakpoint::Ttl::OrSymbol)) }
          attr_reader :ttl

          sig { params(ttl: OpenAI::Beta::BetaResponseToolAudio::PromptCacheBreakpoint::Ttl::OrSymbol).void }
          attr_writer :ttl

          # Marks the exact end of a reusable prompt prefix. When `ttl` is omitted, the
          # breakpoint inherits the request's `prompt_cache_options.ttl`; the boundary is
          # not rounded to a token block.
          sig do
            params(

              ttl: OpenAI::Beta::BetaResponseToolAudio::PromptCacheBreakpoint::Ttl::OrSymbol,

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
              {mode: Symbol, ttl: OpenAI::Beta::BetaResponseToolAudio::PromptCacheBreakpoint::Ttl::OrSymbol}
            )
          end
          def to_hash
          end

          # The minimum lifetime of this cache breakpoint. Defaults to the request TTL.
          module Ttl
            extend OpenAI::Internal::Type::Enum

            TaggedSymbol = T.type_alias {
              T.all(Symbol, OpenAI::Beta::BetaResponseToolAudio::PromptCacheBreakpoint::Ttl)
            }
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            TTL_30M = T.let(:"30m", OpenAI::Beta::BetaResponseToolAudio::PromptCacheBreakpoint::Ttl::TaggedSymbol)
            TTL_12H = T.let(:"12h", OpenAI::Beta::BetaResponseToolAudio::PromptCacheBreakpoint::Ttl::TaggedSymbol)

            sig {
              override.returns(T::Array[OpenAI::Beta::BetaResponseToolAudio::PromptCacheBreakpoint::Ttl::TaggedSymbol])
            }
            def self.values
            end
          end
        end

      end

    end

  end
end
