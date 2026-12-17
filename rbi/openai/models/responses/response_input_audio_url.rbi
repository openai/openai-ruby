# typed: strong

module OpenAI
  module Models

    module Responses

      class ResponseInputAudioURL < OpenAI::Internal::Type::BaseModel

        OrHash = T.type_alias do
          T.any(
            OpenAI::Responses::ResponseInputAudioURL,
            OpenAI::Internal::AnyHash
          )
        end

        # A base64-encoded audio file in a data URL. Remote URLs are not supported.
        sig { returns(String) }
        attr_accessor :audio_url

        # The type of the input item. Always `input_audio`.
        sig { returns(Symbol) }
        attr_accessor :type

        # Audio format. For WAV, MP3, M4A, WebM, and Ogg, omit `sample_rate`. For raw PCM,
        # use `audio/pcm` with an integer `sample_rate` from 8,000 to 48,000 Hz. Raw PCM
        # must be mono, signed 16-bit little-endian.
        sig {
          returns(
            T.nilable(
              T.any(
                OpenAI::Responses::ResponseInputAudioFormat::EncodedAudioFormatParam,
                OpenAI::Responses::ResponseInputAudioFormat::RawAudioFormatParam
              )
            )
          )
        }
        attr_reader :format_

        sig {
          params(
            format_: T.any(
              OpenAI::Responses::ResponseInputAudioFormat::EncodedAudioFormatParam::OrHash,
              OpenAI::Responses::ResponseInputAudioFormat::RawAudioFormatParam::OrHash
            )
          )
            .void
        }
        attr_writer :format_

        # Marks the exact end of a reusable prompt prefix. When `ttl` is omitted, the
        # breakpoint inherits the request's `prompt_cache_options.ttl`; the boundary is
        # not rounded to a token block.
        sig { returns(T.nilable(OpenAI::Responses::ResponseInputAudioURL::PromptCacheBreakpoint)) }
        attr_reader :prompt_cache_breakpoint

        sig {
          params(
            prompt_cache_breakpoint: T.nilable(OpenAI::Responses::ResponseInputAudioURL::PromptCacheBreakpoint::OrHash)
          )
            .void
        }
        attr_writer :prompt_cache_breakpoint

        # Audio in a user message or tool result, supplied as a base64 data URL. The
        # complete clip must be at most 20 minutes and its data URL at most 50 MiB,
        # including the prefix and base64 payload. Remote URLs are not supported.
        # Container formats may omit `format`; raw PCM requires it.
        sig do
          params(

            audio_url: String,

            format_: T.any(
              OpenAI::Responses::ResponseInputAudioFormat::EncodedAudioFormatParam::OrHash,
              OpenAI::Responses::ResponseInputAudioFormat::RawAudioFormatParam::OrHash
            ),

            prompt_cache_breakpoint: T.nilable(OpenAI::Responses::ResponseInputAudioURL::PromptCacheBreakpoint::OrHash),

            type: Symbol
          )
            .returns(T.attached_class)
        end
        def self.new(

          # A base64-encoded audio file in a data URL. Remote URLs are not supported.
          audio_url:,

          # Audio format. For WAV, MP3, M4A, WebM, and Ogg, omit `sample_rate`. For raw PCM,
          # use `audio/pcm` with an integer `sample_rate` from 8,000 to 48,000 Hz. Raw PCM
          # must be mono, signed 16-bit little-endian.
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
              audio_url: String,
              type: Symbol,
              format_: T.any(
                OpenAI::Responses::ResponseInputAudioFormat::EncodedAudioFormatParam,
                OpenAI::Responses::ResponseInputAudioFormat::RawAudioFormatParam
              ),
              prompt_cache_breakpoint: T.nilable(OpenAI::Responses::ResponseInputAudioURL::PromptCacheBreakpoint)
            }
          )
        end
        def to_hash
        end

        class PromptCacheBreakpoint < OpenAI::Internal::Type::BaseModel
          OrHash = T.type_alias do
            T.any(
              OpenAI::Responses::ResponseInputAudioURL::PromptCacheBreakpoint,
              OpenAI::Internal::AnyHash
            )
          end

          # The breakpoint mode. Always `explicit`.
          sig { returns(Symbol) }
          attr_accessor :mode

          # The minimum lifetime of this cache breakpoint. Defaults to the request TTL.
          sig { returns(T.nilable(OpenAI::Responses::ResponseInputAudioURL::PromptCacheBreakpoint::Ttl::OrSymbol)) }
          attr_reader :ttl

          sig { params(ttl: OpenAI::Responses::ResponseInputAudioURL::PromptCacheBreakpoint::Ttl::OrSymbol).void }
          attr_writer :ttl

          # Marks the exact end of a reusable prompt prefix. When `ttl` is omitted, the
          # breakpoint inherits the request's `prompt_cache_options.ttl`; the boundary is
          # not rounded to a token block.
          sig do
            params(

              ttl: OpenAI::Responses::ResponseInputAudioURL::PromptCacheBreakpoint::Ttl::OrSymbol,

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
              {mode: Symbol, ttl: OpenAI::Responses::ResponseInputAudioURL::PromptCacheBreakpoint::Ttl::OrSymbol}
            )
          end
          def to_hash
          end

          # The minimum lifetime of this cache breakpoint. Defaults to the request TTL.
          module Ttl
            extend OpenAI::Internal::Type::Enum

            TaggedSymbol = T.type_alias {
              T.all(Symbol, OpenAI::Responses::ResponseInputAudioURL::PromptCacheBreakpoint::Ttl)
            }
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            TTL_30M = T.let(:"30m", OpenAI::Responses::ResponseInputAudioURL::PromptCacheBreakpoint::Ttl::TaggedSymbol)
            TTL_12H = T.let(:"12h", OpenAI::Responses::ResponseInputAudioURL::PromptCacheBreakpoint::Ttl::TaggedSymbol)

            sig {
              override.returns(
                T::Array[OpenAI::Responses::ResponseInputAudioURL::PromptCacheBreakpoint::Ttl::TaggedSymbol]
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
