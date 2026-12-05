# typed: strong

module OpenAI
  module Resources

    class Beta

      class Agents

        class MemoryStores

          class Notes

            # Create a memory note.
            sig {
              params(store_id: String, content: String, path: String, request_options: OpenAI::RequestOptions::OrHash)
                .returns(OpenAI::Beta::Agents::MemoryStores::MemoryNote)
            }
            def create(store_id, content:, path:, request_options: {})
            end

            # Retrieve a memory note.
            sig {
              params(note_id: String, store_id: String, request_options: OpenAI::RequestOptions::OrHash).returns(
                OpenAI::Beta::Agents::MemoryStores::MemoryNote
              )
            }
            def retrieve(note_id, store_id:, request_options: {})
            end

            # Update a memory note.
            sig {
              params(
                note_id: String,
                store_id: String,
                content: String,
                expected_revision: Integer,
                request_options: OpenAI::RequestOptions::OrHash
              )
                .returns(OpenAI::Beta::Agents::MemoryStores::MemoryNote)
            }
            def update(
              # Path param
              note_id,
              # Path param
              store_id:,
              # Body param
              content:,
              # Body param
              expected_revision:,
              request_options: {}
            )
            end

            # List memory notes.
            sig {
              params(
                store_id: String,
                after: T.nilable(String),
                limit: T.nilable(Integer),
                request_options: OpenAI::RequestOptions::OrHash
              )
                .returns(OpenAI::Internal::CursorPage[OpenAI::Beta::Agents::MemoryStores::MemoryNoteMetadata])
            }
            def list(store_id, after: nil, limit: nil, request_options: {})
            end

            # Delete a memory note.
            sig {
              params(
                note_id: String,
                store_id: String,
                expected_revision: Integer,
                request_options: OpenAI::RequestOptions::OrHash
              )
                .returns(OpenAI::Beta::Agents::MemoryStores::MemoryNoteDeleted)
            }
            def delete(
              # Path param
              note_id,
              # Path param
              store_id:,
              # Query param
              expected_revision:,
              request_options: {}
            )
            end

            # @api private
            sig { params(client: OpenAI::Client).returns(T.attached_class) }
            def self.new(client:)
            end
          end

        end

      end

    end

  end
end
