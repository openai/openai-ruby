# typed: strong

module OpenAI
  module Models

    BetaResponseReturnedInputAudio = Beta::BetaResponseReturnedInputAudio

    module Beta

      class BetaResponseReturnedInputAudio < OpenAI::Internal::Type::BaseModel

        OrHash = T.type_alias do
          T.any(
            OpenAI::Beta::BetaResponseReturnedInputAudio,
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

        sig { returns(T.nilable(OpenAI::Beta::BetaResponseReturnedInputAudio::Format)) }
        attr_reader :format_

        sig { params(format_: OpenAI::Beta::BetaResponseReturnedInputAudio::Format::OrHash).void }
        attr_writer :format_

        # Marks the exact end of a reusable prompt prefix. When `ttl` is omitted, the
        # breakpoint inherits the request's `prompt_cache_options.ttl`; the boundary is
        # not rounded to a token block.
        sig { returns(T.nilable(OpenAI::Beta::BetaResponseReturnedInputAudio::PromptCacheBreakpoint)) }
        attr_reader :prompt_cache_breakpoint

        sig {
          params(prompt_cache_breakpoint: OpenAI::Beta::BetaResponseReturnedInputAudio::PromptCacheBreakpoint::OrHash)
            .void
        }
        attr_writer :prompt_cache_breakpoint

        # An audio input to the model.
        sig do
          params(

            audio_url: String,

            file_id: String,

            format_: OpenAI::Beta::BetaResponseReturnedInputAudio::Format::OrHash,

            prompt_cache_breakpoint: OpenAI::Beta::BetaResponseReturnedInputAudio::PromptCacheBreakpoint::OrHash,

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
              format_: OpenAI::Beta::BetaResponseReturnedInputAudio::Format,
              prompt_cache_breakpoint: OpenAI::Beta::BetaResponseReturnedInputAudio::PromptCacheBreakpoint
            }
          )
        end
        def to_hash
        end

        class Format < OpenAI::Internal::Type::BaseModel
          OrHash = T.type_alias do
            T.any(
              OpenAI::Beta::BetaResponseReturnedInputAudio::Format,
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
              OpenAI::Beta::BetaResponseReturnedInputAudio::PromptCacheBreakpoint,
              OpenAI::Internal::AnyHash
            )
          end

          # The breakpoint mode. Always `explicit`.
          sig { returns(Symbol) }
          attr_accessor :mode

          # The minimum lifetime of this cache breakpoint. Defaults to the request TTL.
          sig {
            returns(T.nilable(OpenAI::Beta::BetaResponseReturnedInputAudio::PromptCacheBreakpoint::Ttl::TaggedSymbol))
          }
          attr_reader :ttl

          sig { params(ttl: OpenAI::Beta::BetaResponseReturnedInputAudio::PromptCacheBreakpoint::Ttl::OrSymbol).void }
          attr_writer :ttl

          # Marks the exact end of a reusable prompt prefix. When `ttl` is omitted, the
          # breakpoint inherits the request's `prompt_cache_options.ttl`; the boundary is
          # not rounded to a token block.
          sig do
            params(

              ttl: OpenAI::Beta::BetaResponseReturnedInputAudio::PromptCacheBreakpoint::Ttl::OrSymbol,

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
                ttl: OpenAI::Beta::BetaResponseReturnedInputAudio::PromptCacheBreakpoint::Ttl::TaggedSymbol
              }
            )
          end
          def to_hash
          end

          # The minimum lifetime of this cache breakpoint. Defaults to the request TTL.
          module Ttl
            extend OpenAI::Internal::Type::Enum

            TaggedSymbol = T.type_alias {
              T.all(Symbol, OpenAI::Beta::BetaResponseReturnedInputAudio::PromptCacheBreakpoint::Ttl)
            }
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            TTL_30M = T.let(
              :"30m",
              OpenAI::Beta::BetaResponseReturnedInputAudio::PromptCacheBreakpoint::Ttl::TaggedSymbol
            )
            TTL_12H = T.let(
              :"12h",
              OpenAI::Beta::BetaResponseReturnedInputAudio::PromptCacheBreakpoint::Ttl::TaggedSymbol
            )

            sig {
              override.returns(
                T::Array[OpenAI::Beta::BetaResponseReturnedInputAudio::PromptCacheBreakpoint::Ttl::TaggedSymbol]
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
