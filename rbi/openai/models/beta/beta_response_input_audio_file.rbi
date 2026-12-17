# typed: strong

module OpenAI
  module Models

    BetaResponseInputAudioFile = Beta::BetaResponseInputAudioFile

    module Beta

      class BetaResponseInputAudioFile < OpenAI::Internal::Type::BaseModel

        OrHash = T.type_alias do
          T.any(
            OpenAI::Beta::BetaResponseInputAudioFile,
            OpenAI::Internal::AnyHash
          )
        end

        # The ID of an uploaded audio file.
        sig { returns(String) }
        attr_accessor :file_id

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
                OpenAI::Beta::BetaResponseInputAudioFormat::BetaEncodedAudioFormatParam,
                OpenAI::Beta::BetaResponseInputAudioFormat::BetaRawAudioFormatParam
              )
            )
          )
        }
        attr_reader :format_

        sig {
          params(
            format_: T.any(
              OpenAI::Beta::BetaResponseInputAudioFormat::BetaEncodedAudioFormatParam::OrHash,
              OpenAI::Beta::BetaResponseInputAudioFormat::BetaRawAudioFormatParam::OrHash
            )
          )
            .void
        }
        attr_writer :format_

        # Marks the exact end of a reusable prompt prefix. When `ttl` is omitted, the
        # breakpoint inherits the request's `prompt_cache_options.ttl`; the boundary is
        # not rounded to a token block.
        sig { returns(T.nilable(OpenAI::Beta::BetaResponseInputAudioFile::PromptCacheBreakpoint)) }
        attr_reader :prompt_cache_breakpoint

        sig {
          params(
            prompt_cache_breakpoint: T.nilable(OpenAI::Beta::BetaResponseInputAudioFile::PromptCacheBreakpoint::OrHash)
          )
            .void
        }
        attr_writer :prompt_cache_breakpoint

        # Audio in a user message or tool result, supplied through the Files API. The
        # uploaded file must be at most 100 MiB and the complete clip at most 20 minutes.
        # Use a .wav, .mp3, .m4a, .webm, .ogg, or .pcm filename extension. Container
        # formats may omit `format`; raw PCM requires it.
        sig do
          params(

            file_id: String,

            format_: T.any(
              OpenAI::Beta::BetaResponseInputAudioFormat::BetaEncodedAudioFormatParam::OrHash,
              OpenAI::Beta::BetaResponseInputAudioFormat::BetaRawAudioFormatParam::OrHash
            ),

            prompt_cache_breakpoint: T.nilable(OpenAI::Beta::BetaResponseInputAudioFile::PromptCacheBreakpoint::OrHash),

            type: Symbol
          )
            .returns(T.attached_class)
        end
        def self.new(

          # The ID of an uploaded audio file.
          file_id:,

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
              file_id: String,
              type: Symbol,
              format_: T.any(
                OpenAI::Beta::BetaResponseInputAudioFormat::BetaEncodedAudioFormatParam,
                OpenAI::Beta::BetaResponseInputAudioFormat::BetaRawAudioFormatParam
              ),
              prompt_cache_breakpoint: T.nilable(OpenAI::Beta::BetaResponseInputAudioFile::PromptCacheBreakpoint)
            }
          )
        end
        def to_hash
        end

        class PromptCacheBreakpoint < OpenAI::Internal::Type::BaseModel
          OrHash = T.type_alias do
            T.any(
              OpenAI::Beta::BetaResponseInputAudioFile::PromptCacheBreakpoint,
              OpenAI::Internal::AnyHash
            )
          end

          # The breakpoint mode. Always `explicit`.
          sig { returns(Symbol) }
          attr_accessor :mode

          # The minimum lifetime of this cache breakpoint. Defaults to the request TTL.
          sig { returns(T.nilable(OpenAI::Beta::BetaResponseInputAudioFile::PromptCacheBreakpoint::Ttl::OrSymbol)) }
          attr_reader :ttl

          sig { params(ttl: OpenAI::Beta::BetaResponseInputAudioFile::PromptCacheBreakpoint::Ttl::OrSymbol).void }
          attr_writer :ttl

          # Marks the exact end of a reusable prompt prefix. When `ttl` is omitted, the
          # breakpoint inherits the request's `prompt_cache_options.ttl`; the boundary is
          # not rounded to a token block.
          sig do
            params(

              ttl: OpenAI::Beta::BetaResponseInputAudioFile::PromptCacheBreakpoint::Ttl::OrSymbol,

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
              {mode: Symbol, ttl: OpenAI::Beta::BetaResponseInputAudioFile::PromptCacheBreakpoint::Ttl::OrSymbol}
            )
          end
          def to_hash
          end

          # The minimum lifetime of this cache breakpoint. Defaults to the request TTL.
          module Ttl
            extend OpenAI::Internal::Type::Enum

            TaggedSymbol = T.type_alias {
              T.all(Symbol, OpenAI::Beta::BetaResponseInputAudioFile::PromptCacheBreakpoint::Ttl)
            }
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            TTL_30M = T.let(:"30m", OpenAI::Beta::BetaResponseInputAudioFile::PromptCacheBreakpoint::Ttl::TaggedSymbol)
            TTL_12H = T.let(:"12h", OpenAI::Beta::BetaResponseInputAudioFile::PromptCacheBreakpoint::Ttl::TaggedSymbol)

            sig {
              override.returns(
                T::Array[OpenAI::Beta::BetaResponseInputAudioFile::PromptCacheBreakpoint::Ttl::TaggedSymbol]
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
