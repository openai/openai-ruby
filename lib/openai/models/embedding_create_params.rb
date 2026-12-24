# frozen_string_literal: true

module OpenAI
  module Models
    # @see OpenAI::Resources::Embeddings#create
    class EmbeddingCreateParams < OpenAI::Internal::Type::BaseModel
      extend OpenAI::Internal::Type::RequestParameters::Converter
      include OpenAI::Internal::Type::RequestParameters

      # @!attribute input
      #   To
      #   [embed one input](https://developers.openai.com/api/docs/guides/embeddings#how-to-get-embeddings),
      #   send a nonempty string or a nonempty array of token IDs. For a batch, send 1 to
      #   2,048 inputs. Send strings and token arrays in separate batches. If you split a
      #   batch, keep a list of the original input positions for each request. Use the
      #   result's `index` to look up the original position in that request's list.
      #
      #   Limit each input to 8,192 tokens and the sum across all inputs to 300,000 tokens
      #   per request. See
      #   [how to count tokens in Python](https://cookbook.openai.com/examples/how_to_count_tokens_with_tiktoken).
      #
      #   @return [String, Array<String>, Array<Integer>, Array<Array<Integer>>]
      required :input, union: -> { OpenAI::EmbeddingCreateParams::Input }

      # @!attribute model
      #   Use `text-embedding-3-small` for general use or `text-embedding-3-large` for
      #   higher-quality retrieval. When changing embedding models, re-embed the corpus
      #   and queries with the same model. See the
      #   [embeddings guide](https://developers.openai.com/api/docs/guides/embeddings).
      #
      #   @return [String, Symbol, OpenAI::Models::EmbeddingModel]
      required :model, union: -> { OpenAI::EmbeddingCreateParams::Model }

      # @!attribute dimensions
      #   The number of dimensions the resulting output embeddings should have. Only
      #   supported in `text-embedding-3` and later models.
      #
      #   @return [Integer, nil]
      optional :dimensions, Integer

      # @!attribute encoding_format
      #   The format to return the embeddings in. Can be either `float` or
      #   [`base64`](https://pypi.org/project/pybase64/).
      #
      #   @return [Symbol, OpenAI::Models::EmbeddingCreateParams::EncodingFormat, nil]
      optional :encoding_format, enum: -> { OpenAI::EmbeddingCreateParams::EncodingFormat }

      # @!attribute user
      #   A unique identifier representing your end-user, which can help OpenAI to monitor
      #   and detect abuse.
      #   [Learn more](https://developers.openai.com/api/docs/guides/safety-best-practices#implement-safety-identifiers).
      #
      #   @return [String, nil]
      optional :user, String

      # @!method initialize(input:, model:, dimensions: nil, encoding_format: nil, user: nil, request_options: {})
      #   @param input [String, Array<String>, Array<Integer>, Array<Array<Integer>>]
      #     To
      #     [embed one input](https://developers.openai.com/api/docs/guides/embeddings#how-to-get-embeddings),
      #     send a nonempty string or a nonempty array of token IDs. For a batch, send 1 to
      #     2,048 inputs. Send strings and token arrays in separate batches. If you split a
      #     batch, keep a list of the original input positions for each request. Use the
      #     result's `index` to look up the original position in that request's list.
      #
      #     Limit each input to 8,192 tokens and the sum across all inputs to 300,000 tokens
      #     per request. See
      #     [how to count tokens in Python](https://cookbook.openai.com/examples/how_to_count_tokens_with_tiktoken).
      #
      #   @param model [String, Symbol, OpenAI::Models::EmbeddingModel]
      #     Use `text-embedding-3-small` for general use or `text-embedding-3-large` for
      #     higher-quality retrieval. When changing embedding models, re-embed the corpus
      #     and queries with the same model. See the
      #     [embeddings guide](https://developers.openai.com/api/docs/guides/embeddings).
      #
      #   @param dimensions [Integer]
      #     The number of dimensions the resulting output embeddings should have. Only
      #     supported in `text-embedding-3` and later models.
      #
      #   @param encoding_format [Symbol, OpenAI::Models::EmbeddingCreateParams::EncodingFormat]
      #     The format to return the embeddings in. Can be either `float` or
      #     [`base64`](https://pypi.org/project/pybase64/).
      #
      #   @param user [String]
      #     A unique identifier representing your end-user, which can help OpenAI to monitor
      #     and detect abuse.
      #     [Learn more](https://developers.openai.com/api/docs/guides/safety-best-practices#implement-safety-identifiers).
      #
      #   @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}]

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

        # The string that will be turned into an embedding.
        variant String

        # The array of strings that will be turned into an embedding.
        variant -> { OpenAI::Models::EmbeddingCreateParams::Input::StringArray }

        # The array of integers that will be turned into an embedding.
        variant -> { OpenAI::Models::EmbeddingCreateParams::Input::IntegerArray }

        # The array of arrays containing integers that will be turned into an embedding.
        variant -> { OpenAI::Models::EmbeddingCreateParams::Input::ArrayOfToken2DArray }

        # @!method self.variants
        #   @return [Array(String, Array<String>, Array<Integer>, Array<Array<Integer>>)]

        # @type [OpenAI::Internal::Type::Converter]
        StringArray = OpenAI::Internal::Type::ArrayOf[String]

        # @type [OpenAI::Internal::Type::Converter]
        IntegerArray = OpenAI::Internal::Type::ArrayOf[Integer]

        # @type [OpenAI::Internal::Type::Converter]
        ArrayOfToken2DArray = OpenAI::Internal::Type::ArrayOf[OpenAI::Internal::Type::ArrayOf[Integer]]
      end

      # Use `text-embedding-3-small` for general use or `text-embedding-3-large` for
      # higher-quality retrieval. When changing embedding models, re-embed the corpus
      # and queries with the same model. See the
      # [embeddings guide](https://developers.openai.com/api/docs/guides/embeddings).
      module Model
        extend OpenAI::Internal::Type::Union

        variant String

        # Use `text-embedding-3-small` for general use or `text-embedding-3-large` for higher-quality retrieval.
        # When changing embedding models, re-embed the corpus and queries with the same model.
        # See the [embeddings guide](https://developers.openai.com/api/docs/guides/embeddings).
        variant enum: -> { OpenAI::EmbeddingModel }

        # @!method self.variants
        #   @return [Array(String, Symbol, OpenAI::Models::EmbeddingModel)]
      end

      # The format to return the embeddings in. Can be either `float` or
      # [`base64`](https://pypi.org/project/pybase64/).
      module EncodingFormat
        extend OpenAI::Internal::Type::Enum

        FLOAT = :float
        BASE64 = :base64

        # @!method self.values
        #   @return [Array<Symbol>]
      end
    end
  end
end
