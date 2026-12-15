# frozen_string_literal: true

module OpenAI
  module Models
    # @see OpenAI::Resources::Embeddings#create
    class EmbeddingCreateParams < OpenAI::Internal::Type::BaseModel
      extend OpenAI::Internal::Type::RequestParameters::Converter
      include OpenAI::Internal::Type::RequestParameters

      # @!attribute input
      #   Input text to embed, encoded as a string or array of tokens. To embed multiple
      #   inputs in a single request, pass an array of strings or array of token arrays.
      #   The input must not exceed the max input tokens for the model (8192 tokens for
      #   all embedding models), cannot be an empty string, and any array must be 2048
      #   dimensions or less.
      #   [Example Python code](https://cookbook.openai.com/examples/how_to_count_tokens_with_tiktoken)
      #   for counting tokens. In addition to the per-input token limit, all embedding
      #   models enforce a maximum of 300,000 tokens summed across all inputs in a single
      #   request.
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
      #     Input text to embed, encoded as a string or array of tokens. To embed multiple
      #     inputs in a single request, pass an array of strings or array of token arrays.
      #     The input must not exceed the max input tokens for the model (8192 tokens for
      #     all embedding models), cannot be an empty string, and any array must be 2048
      #     dimensions or less.
      #     [Example Python code](https://cookbook.openai.com/examples/how_to_count_tokens_with_tiktoken)
      #     for counting tokens. In addition to the per-input token limit, all embedding
      #     models enforce a maximum of 300,000 tokens summed across all inputs in a single
      #     request.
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

      # Input text to embed, encoded as a string or array of tokens. To embed multiple
      # inputs in a single request, pass an array of strings or array of token arrays.
      # The input must not exceed the max input tokens for the model (8192 tokens for
      # all embedding models), cannot be an empty string, and any array must be 2048
      # dimensions or less.
      # [Example Python code](https://cookbook.openai.com/examples/how_to_count_tokens_with_tiktoken)
      # for counting tokens. In addition to the per-input token limit, all embedding
      # models enforce a maximum of 300,000 tokens summed across all inputs in a single
      # request.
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
