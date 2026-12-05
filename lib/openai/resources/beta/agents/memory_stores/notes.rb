# frozen_string_literal: true

module OpenAI
  module Resources
    class Beta
      class Agents
        class MemoryStores
          class Notes
            # Create a memory note.
            #
            # @overload create(store_id, content:, path:, request_options: {})
            #
            # @param store_id [String]
            # @param content [String]
            # @param path [String]
            # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
            #
            # @return [OpenAI::Models::Beta::Agents::MemoryStores::MemoryNote]
            #
            # @see OpenAI::Models::Beta::Agents::MemoryStores::NoteCreateParams
            def create(store_id, params)
              parsed, options = OpenAI::Beta::Agents::MemoryStores::NoteCreateParams.dump_request(params)
              @client.request(
                method: :post,
                path: ["agents/memory_stores/%1$s/notes", store_id],
                headers: {"openai-beta" => "agents=v1"},
                body: parsed,
                model: OpenAI::Beta::Agents::MemoryStores::MemoryNote,
                security: {bearer_auth: true},
                options: options
              )
            end

            # Retrieve a memory note.
            #
            # @overload retrieve(note_id, store_id:, request_options: {})
            #
            # @param note_id [String]
            # @param store_id [String]
            # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
            #
            # @return [OpenAI::Models::Beta::Agents::MemoryStores::MemoryNote]
            #
            # @see OpenAI::Models::Beta::Agents::MemoryStores::NoteRetrieveParams
            def retrieve(note_id, params)
              parsed, options = OpenAI::Beta::Agents::MemoryStores::NoteRetrieveParams.dump_request(params)
              store_id = parsed.delete(:store_id) do
                raise ArgumentError.new("missing required path argument #{_1}")
              end

              @client.request(
                method: :get,
                path: ["agents/memory_stores/%1$s/notes/%2$s", store_id, note_id],
                headers: {"openai-beta" => "agents=v1"},
                model: OpenAI::Beta::Agents::MemoryStores::MemoryNote,
                security: {bearer_auth: true},
                options: options
              )
            end

            # Update a memory note.
            #
            # @overload update(note_id, store_id:, content:, expected_revision:, request_options: {})
            #
            # @param note_id [String]
            #   Path param
            #
            # @param store_id [String]
            #   Path param
            #
            # @param content [String]
            #   Body param
            #
            # @param expected_revision [Integer]
            #   Body param
            #
            # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
            #
            # @return [OpenAI::Models::Beta::Agents::MemoryStores::MemoryNote]
            #
            # @see OpenAI::Models::Beta::Agents::MemoryStores::NoteUpdateParams
            def update(note_id, params)
              parsed, options = OpenAI::Beta::Agents::MemoryStores::NoteUpdateParams.dump_request(params)
              store_id = parsed.delete(:store_id) do
                raise ArgumentError.new("missing required path argument #{_1}")
              end

              @client.request(
                method: :post,
                path: ["agents/memory_stores/%1$s/notes/%2$s", store_id, note_id],
                headers: {"openai-beta" => "agents=v1"},
                body: parsed,
                model: OpenAI::Beta::Agents::MemoryStores::MemoryNote,
                security: {bearer_auth: true},
                options: options
              )
            end

            # List memory notes.
            #
            # @overload list(store_id, after: nil, limit: nil, request_options: {})
            #
            # @param store_id [String]
            # @param after [String, nil]
            # @param limit [Integer, nil]
            # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
            #
            # @return [OpenAI::Internal::CursorPage<OpenAI::Models::Beta::Agents::MemoryStores::MemoryNoteMetadata>]
            #
            # @see OpenAI::Models::Beta::Agents::MemoryStores::NoteListParams
            def list(store_id, params = {})
              parsed, options = OpenAI::Beta::Agents::MemoryStores::NoteListParams.dump_request(params)
              query = OpenAI::Internal::Util.encode_query_params(parsed)
              @client.request(
                method: :get,
                path: ["agents/memory_stores/%1$s/notes", store_id],
                query: query,
                headers: {"openai-beta" => "agents=v1"},
                page: OpenAI::Internal::CursorPage,
                model: OpenAI::Beta::Agents::MemoryStores::MemoryNoteMetadata,
                security: {bearer_auth: true},
                options: options
              )
            end

            # Delete a memory note.
            #
            # @overload delete(note_id, store_id:, expected_revision:, request_options: {})
            #
            # @param note_id [String]
            #   Path param
            #
            # @param store_id [String]
            #   Path param
            #
            # @param expected_revision [Integer]
            #   Query param
            #
            # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
            #
            # @return [OpenAI::Models::Beta::Agents::MemoryStores::MemoryNoteDeleted]
            #
            # @see OpenAI::Models::Beta::Agents::MemoryStores::NoteDeleteParams
            def delete(note_id, params)
              parsed, options = OpenAI::Beta::Agents::MemoryStores::NoteDeleteParams.dump_request(params)
              store_id = parsed.delete(:store_id) do
                raise ArgumentError.new("missing required path argument #{_1}")
              end

              query = OpenAI::Internal::Util.encode_query_params(parsed)
              @client.request(
                method: :delete,
                path: ["agents/memory_stores/%1$s/notes/%2$s", store_id, note_id],
                query: query,
                headers: {"openai-beta" => "agents=v1"},
                model: OpenAI::Beta::Agents::MemoryStores::MemoryNoteDeleted,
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
    end
  end
end
