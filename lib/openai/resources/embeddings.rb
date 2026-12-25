# frozen_string_literal: true

module OpenAI
  module Resources
    # Get a vector representation of a given input that can be easily consumed by
    # machine learning models and algorithms.
    class Embeddings
      # Creates an embedding vector representing the input text.
      #
      # @overload create(input:, model:, dimensions: nil, encoding_format: nil, user: nil, request_options: {})
      #
      # @param input [String, Array<String>, Array<Integer>, Array<Array<Integer>>]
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
      # @param model [String, Symbol, OpenAI::Models::EmbeddingModel]
      #   Use `text-embedding-3-small` for general use or `text-embedding-3-large` for
      #   higher-quality retrieval. When changing embedding models, re-embed the corpus
      #   and queries with the same model. See the
      #   [embeddings guide](https://developers.openai.com/api/docs/guides/embeddings).
      #
      # @param dimensions [Integer]
      #   The number of dimensions the resulting output embeddings should have. Only
      #   supported in `text-embedding-3` and later models.
      #
      # @param encoding_format [Symbol, OpenAI::Models::EmbeddingCreateParams::EncodingFormat]
      #   The format to return the embeddings in. Can be either `float` or
      #   [`base64`](https://pypi.org/project/pybase64/).
      #
      # @param user [String]
      #   A unique identifier representing your end-user, which can help OpenAI to monitor
      #   and detect abuse.
      #   [Learn more](https://developers.openai.com/api/docs/guides/safety-best-practices#implement-safety-identifiers).
      #
      # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [OpenAI::Models::CreateEmbeddingResponse]
      #
      # @see OpenAI::Models::EmbeddingCreateParams
      def create(params)
        parsed, options = OpenAI::EmbeddingCreateParams.dump_request(params)
        @client.request(
          method: :post,
          path: "embeddings",
          body: parsed,
          model: OpenAI::CreateEmbeddingResponse,
          security: {bearer_auth: true},
          options: options
        )
      end

      # @api private
      #
      # @param client [OpenAI::Client]
      def initialize(client:)
        @client = client
      end
    end
  end
end
