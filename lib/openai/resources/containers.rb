# frozen_string_literal: true

module OpenAI
  module Resources
    class Containers
      # @return [OpenAI::Resources::Containers::Files]
      attr_reader :files

      # Create Container
      #
      # @overload create(name:, expires_after: nil, file_ids: nil, memory_limit: nil, network_policy: nil, skills: nil, request_options: {})
      #
      # @param name [String]
      #   Name of the container to create.
      #
      # @param expires_after [OpenAI::Models::ContainerCreateParams::ExpiresAfter]
      #   The container expires after the specified number of minutes of inactivity.
      #
      # @param file_ids [Array<String>]
      #   IDs of files to copy to the container.
      #
      # @param memory_limit [Symbol, OpenAI::Models::ContainerCreateParams::MemoryLimit]
      #   Optional memory limit for the container. Defaults to "1g".
      #
      # @param network_policy [OpenAI::Models::Responses::ContainerNetworkPolicyDisabled, OpenAI::Models::Responses::ContainerNetworkPolicyAllowlist]
      #   Network access policy for the container.
      #
      # @param skills [Array<OpenAI::Models::Responses::SkillReference, OpenAI::Models::Responses::InlineSkill>]
      #   An optional list of skills referenced by id or inline data.
      #
      # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [OpenAI::Models::ContainerCreateResponse]
      #
      # @see OpenAI::Models::ContainerCreateParams
      def create(params)
        parsed, options = OpenAI::ContainerCreateParams.dump_request(params)
        @client.request(
          method: :post,
          path: "containers",
          body: parsed,
          model: OpenAI::Models::ContainerCreateResponse,
          security: {bearer_auth: true},
          options: options
        )
      end

      # Retrieve Container
      #
      # @overload retrieve(container_id, request_options: {})
      #
      # @param container_id [String]
      # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [OpenAI::Models::ContainerRetrieveResponse]
      #
      # @see OpenAI::Models::ContainerRetrieveParams
      def retrieve(container_id, params = {})
        @client.request(
          method: :get,
          path: ["containers/%1$s", container_id],
          model: OpenAI::Models::ContainerRetrieveResponse,
          security: {bearer_auth: true},
          options: params[:request_options]
        )
      end

      # List Containers
      #
      # @overload list(after: nil, limit: nil, name: nil, order: nil, request_options: {})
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
      # @param name [String]
      #   Filter results by container name.
      #
      # @param order [Symbol, OpenAI::Models::ContainerListParams::Order]
      #   Sort order by the `created_at` timestamp of the objects. `asc` for ascending
      #   order and `desc` for descending order.
      #
      # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [OpenAI::Internal::CursorPage<OpenAI::Models::ContainerListResponse>]
      #
      # @see OpenAI::Models::ContainerListParams
      def list(params = {})
        parsed, options = OpenAI::ContainerListParams.dump_request(params)
        query = OpenAI::Internal::Util.encode_query_params(parsed)
        @client.request(
          method: :get,
          path: "containers",
          query: query,
          page: OpenAI::Internal::CursorPage,
          model: OpenAI::Models::ContainerListResponse,
          security: {bearer_auth: true},
          options: options
        )
      end

      # Delete Container
      #
      # @overload delete(container_id, request_options: {})
      #
      # @param container_id [String]
      #   The ID of the container to delete.
      #
      # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [nil]
      #
      # @see OpenAI::Models::ContainerDeleteParams
      def delete(container_id, params = {})
        @client.request(
          method: :delete,
          path: ["containers/%1$s", container_id],
          model: NilClass,
          security: {bearer_auth: true},
          options: params[:request_options]
        )
      end

      # @api private
      #
      # @param client [OpenAI::Client]
      def initialize(client:)
        @client = client
        @files = OpenAI::Resources::Containers::Files.new(client: client)
      end
    end
  end
end
