# frozen_string_literal: true

module OpenAI
  module Resources
    class Containers
      class Files
        # @return [OpenAI::Resources::Containers::Files::Content]
        attr_reader :content

        # Create a Container File
        #
        # You can send either a multipart/form-data request with the raw file content, or
        # a JSON request with a file ID.
        #
        # `String`, `StringIO`, and pathless `IO` inputs are sent with generic upload
        # metadata. Use `OpenAI::FilePart` when you need to override the filename or
        # content type.
        #
        # @overload create(container_id, file: nil, file_id: nil, request_options: {})
        #
        # @param container_id [String]
        #
        # @param file [Pathname, StringIO, IO, String, OpenAI::FilePart]
        #   The File object (not file name) to be uploaded.
        #
        #   `String`, `StringIO`, and pathless `IO` inputs are sent with generic upload
        #   metadata. Use `OpenAI::FilePart` when you need to override the filename or
        #   content type.
        #
        # @param file_id [String]
        #   Name of the file to create.
        #
        # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [OpenAI::Models::Containers::FileCreateResponse]
        #
        # @see OpenAI::Models::Containers::FileCreateParams
        def create(container_id, params = {})
          raw_options = params&.[](:request_options)
          if (extra = raw_options&.[](:extra_body)).is_a?(Hash)
            upload = lambda do |part|
              OpenAI::Internal::Type::FileInput.dump(part, state: {})
            end

            body = extra.dup
            extra.each do |key, value|
              next unless ["file"].include?(key.to_s)

              body[key] = value.is_a?(Array) ? value.map(&upload) : upload.call(value)
            end

            params = params.to_h.merge(request_options: raw_options.to_h.merge(extra_body: body))
          end

          parsed, options = OpenAI::Containers::FileCreateParams.dump_request(params)
          @client.request(
            method: :post,
            path: ["containers/%1$s/files", container_id],
            headers: OpenAI::Internal::Transport::RequestBodyMerge
              .merge(parsed, options&.[](:extra_body))
              .then { |effective_body|
                effective_body.is_a?(Hash) &&
                  effective_body.any? { |key, value|
                    ["file"].include?(key.to_s) &&
                      [value].flatten(1).any? { |part|
                        case part
                        when OpenAI::FilePart, Pathname, StringIO, IO, String
                          true
                        else
                          false
                        end
                      }
                  }
              } ? {"content-type" => "multipart/form-data"} : nil,
            body: parsed,
            model: OpenAI::Models::Containers::FileCreateResponse,
            security: {bearer_auth: true},
            options: options
          )
        end

        # Retrieve Container File
        #
        # @overload retrieve(file_id, container_id:, request_options: {})
        #
        # @param file_id [String]
        # @param container_id [String]
        # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [OpenAI::Models::Containers::FileRetrieveResponse]
        #
        # @see OpenAI::Models::Containers::FileRetrieveParams
        def retrieve(file_id, params)
          parsed, options = OpenAI::Containers::FileRetrieveParams.dump_request(params)
          container_id = parsed.delete(:container_id) do
            raise ArgumentError.new("missing required path argument #{_1}")
          end

          @client.request(
            method: :get,
            path: ["containers/%1$s/files/%2$s", container_id, file_id],
            model: OpenAI::Models::Containers::FileRetrieveResponse,
            security: {bearer_auth: true},
            options: options
          )
        end

        # List Container files
        #
        # @overload list(container_id, after: nil, limit: nil, order: nil, request_options: {})
        #
        # @param container_id [String]
        #
        # @param after [String]
        #   A cursor for use in pagination. `after` is an object ID that defines your place
        #   in the list. For instance, if you make a list request and receive 100 objects,
        #   ending with obj_foo, your subsequent call can include after=obj_foo in order to
        #   fetch the next page of the list.
        #
        # @param limit [Integer]
        #   A limit on the number of objects to be returned. Limit can range between 1 and
        #   100, and the default is 20.
        #
        # @param order [Symbol, OpenAI::Models::Containers::FileListParams::Order]
        #   Sort order by the `created_at` timestamp of the objects. `asc` for ascending
        #   order and `desc` for descending order.
        #
        # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [OpenAI::Internal::CursorPage<OpenAI::Models::Containers::FileListResponse>]
        #
        # @see OpenAI::Models::Containers::FileListParams
        def list(container_id, params = {})
          parsed, options = OpenAI::Containers::FileListParams.dump_request(params)
          query = OpenAI::Internal::Util.encode_query_params(parsed)
          @client.request(
            method: :get,
            path: ["containers/%1$s/files", container_id],
            query: query,
            page: OpenAI::Internal::CursorPage,
            model: OpenAI::Models::Containers::FileListResponse,
            security: {bearer_auth: true},
            options: options
          )
        end

        # Delete Container File
        #
        # @overload delete(file_id, container_id:, request_options: {})
        #
        # @param file_id [String]
        # @param container_id [String]
        # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [nil]
        #
        # @see OpenAI::Models::Containers::FileDeleteParams
        def delete(file_id, params)
          parsed, options = OpenAI::Containers::FileDeleteParams.dump_request(params)
          container_id = parsed.delete(:container_id) do
            raise ArgumentError.new("missing required path argument #{_1}")
          end

          @client.request(
            method: :delete,
            path: ["containers/%1$s/files/%2$s", container_id, file_id],
            model: NilClass,
            security: {bearer_auth: true},
            options: options
          )
        end

        # @api private
        #
        # @param client [OpenAI::Client]
        def initialize(client:)
          @client = client
          @content = OpenAI::Resources::Containers::Files::Content.new(client: client)
        end
      end
    end
  end
end
