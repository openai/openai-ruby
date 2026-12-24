# typed: strong

module OpenAI
  module Models

    class EmbeddingCreateParams < OpenAI::Internal::Type::BaseModel

      extend OpenAI::Internal::Type::RequestParameters::Converter
      include OpenAI::Internal::Type::RequestParameters

      OrHash = T.type_alias do
        T.any(
          OpenAI::EmbeddingCreateParams,
          OpenAI::Internal::AnyHash
        )
      end

      # To
      # [embed one input](https://developers.openai.com/api/docs/guides/embeddings#how-to-get-embeddings),
      # send a nonempty string or a nonempty array of token IDs. For a batch, send 1 to
      # 2,048 inputs. Send strings and token arrays in separate batches. If you split a
      # batch, keep a list of the original input positions for each request. Use the
      # result's `index` to look up the original position in that request's list.
      #
      # Limit each input to 8,192 tokens and the sum across all inputs to 300,000 tokens
      # per request. See
      # [how to count tokens in Python](https://cookbook.openai.com/examples/how_to_count_tokens_with_tiktoken).
      sig { returns(OpenAI::EmbeddingCreateParams::Input::Variants) }
      attr_accessor :input

      # Use `text-embedding-3-small` for general use or `text-embedding-3-large` for
      # higher-quality retrieval. When changing embedding models, re-embed the corpus
      # and queries with the same model. See the
      # [embeddings guide](https://developers.openai.com/api/docs/guides/embeddings).
      sig { returns(T.any(String, OpenAI::EmbeddingModel::OrSymbol)) }
      attr_accessor :model

      # The number of dimensions the resulting output embeddings should have. Only
      # supported in `text-embedding-3` and later models.
      sig { returns(T.nilable(Integer)) }
      attr_reader :dimensions

      sig { params(dimensions: Integer).void }
      attr_writer :dimensions

      # The format to return the embeddings in. Can be either `float` or
      # [`base64`](https://pypi.org/project/pybase64/).
      sig { returns(T.nilable(OpenAI::EmbeddingCreateParams::EncodingFormat::OrSymbol)) }
      attr_reader :encoding_format

      sig { params(encoding_format: OpenAI::EmbeddingCreateParams::EncodingFormat::OrSymbol).void }
      attr_writer :encoding_format

      # A unique identifier representing your end-user, which can help OpenAI to monitor
      # and detect abuse.
      # [Learn more](https://developers.openai.com/api/docs/guides/safety-best-practices#implement-safety-identifiers).
      sig { returns(T.nilable(String)) }
      attr_reader :user

      sig { params(user: String).void }
      attr_writer :user

      sig do
        params(

          input: OpenAI::EmbeddingCreateParams::Input::Variants,

          model: T.any(String, OpenAI::EmbeddingModel::OrSymbol),

          dimensions: Integer,

          encoding_format: OpenAI::EmbeddingCreateParams::EncodingFormat::OrSymbol,

          user: String,

          request_options: OpenAI::RequestOptions::OrHash
        )
          .returns(T.attached_class)
      end
      def self.new(

        # To
        # [embed one input](https://developers.openai.com/api/docs/guides/embeddings#how-to-get-embeddings),
        # send a nonempty string or a nonempty array of token IDs. For a batch, send 1 to
        # 2,048 inputs. Send strings and token arrays in separate batches. If you split a
        # batch, keep a list of the original input positions for each request. Use the
        # result's `index` to look up the original position in that request's list.
        #
        # Limit each input to 8,192 tokens and the sum across all inputs to 300,000 tokens
        # per request. See
        # [how to count tokens in Python](https://cookbook.openai.com/examples/how_to_count_tokens_with_tiktoken).
        input:,

        # Use `text-embedding-3-small` for general use or `text-embedding-3-large` for
        # higher-quality retrieval. When changing embedding models, re-embed the corpus
        # and queries with the same model. See the
        # [embeddings guide](https://developers.openai.com/api/docs/guides/embeddings).
        model:,

        # The number of dimensions the resulting output embeddings should have. Only
        # supported in `text-embedding-3` and later models.
        dimensions: nil,

        # The format to return the embeddings in. Can be either `float` or
        # [`base64`](https://pypi.org/project/pybase64/).
        encoding_format: nil,

        # A unique identifier representing your end-user, which can help OpenAI to monitor
        # and detect abuse.
        # [Learn more](https://developers.openai.com/api/docs/guides/safety-best-practices#implement-safety-identifiers).
        user: nil,

        request_options: {}
      )
      end

      sig do
        override.returns(
          {
            input: OpenAI::EmbeddingCreateParams::Input::Variants,
            model: T.any(String, OpenAI::EmbeddingModel::OrSymbol),
            dimensions: Integer,
            encoding_format: OpenAI::EmbeddingCreateParams::EncodingFormat::OrSymbol,
            user: String,
            request_options: OpenAI::RequestOptions
          }
        )
      end
      def to_hash
      end

      # To
      # [embed one input](https://developers.openai.com/api/docs/guides/embeddings#how-to-get-embeddings),
      # send a nonempty string or a nonempty array of token IDs. For a batch, send 1 to
      # 2,048 inputs. Send strings and token arrays in separate batches. If you split a
      # batch, keep a list of the original input positions for each request. Use the
      # result's `index` to look up the original position in that request's list.
      #
      # Limit each input to 8,192 tokens and the sum across all inputs to 300,000 tokens
      # per request. See
      # [how to count tokens in Python](https://cookbook.openai.com/examples/how_to_count_tokens_with_tiktoken).
      module Input
        extend OpenAI::Internal::Type::Union

        Variants = T.type_alias { T.any(String, T::Array[String], T::Array[Integer], T::Array[T::Array[Integer]]) }

        sig { override.returns(T::Array[OpenAI::EmbeddingCreateParams::Input::Variants]) }
        def self.variants
        end

        StringArray = T.let(
          OpenAI::Internal::Type::ArrayOf[String],
          OpenAI::Internal::Type::Converter
        )

        IntegerArray = T.let(
          OpenAI::Internal::Type::ArrayOf[Integer],
          OpenAI::Internal::Type::Converter
        )

        ArrayOfToken2DArray = T.let(
          OpenAI::Internal::Type::ArrayOf[OpenAI::Internal::Type::ArrayOf[Integer]],
          OpenAI::Internal::Type::Converter
        )

      end

      # Use `text-embedding-3-small` for general use or `text-embedding-3-large` for
      # higher-quality retrieval. When changing embedding models, re-embed the corpus
      # and queries with the same model. See the
      # [embeddings guide](https://developers.openai.com/api/docs/guides/embeddings).
      module Model
        extend OpenAI::Internal::Type::Union

        Variants = T.type_alias { T.any(String, OpenAI::EmbeddingModel::TaggedSymbol) }

        sig { override.returns(T::Array[OpenAI::EmbeddingCreateParams::Model::Variants]) }
        def self.variants
        end

      end

      # The format to return the embeddings in. Can be either `float` or
      # [`base64`](https://pypi.org/project/pybase64/).
      module EncodingFormat
        extend OpenAI::Internal::Type::Enum

        TaggedSymbol = T.type_alias { T.all(Symbol, OpenAI::EmbeddingCreateParams::EncodingFormat) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        FLOAT = T.let(:float, OpenAI::EmbeddingCreateParams::EncodingFormat::TaggedSymbol)
        BASE64 = T.let(:base64, OpenAI::EmbeddingCreateParams::EncodingFormat::TaggedSymbol)

        sig { override.returns(T::Array[OpenAI::EmbeddingCreateParams::EncodingFormat::TaggedSymbol]) }
        def self.values
        end
      end

    end

  end
end
