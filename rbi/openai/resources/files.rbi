# typed: strong

module OpenAI
  module Resources

    # Files are used to upload documents that can be used with features like
    # Assistants and Fine-tuning.
    class Files

      # Upload a file that can be used across various endpoints. Individual files can be
      # up to 512 MB, and each project can store up to 2.5 TB of files in total. There
      # is no organization-wide storage limit. Uploads to this endpoint are rate-limited
      # to 1,000 requests per minute per authenticated user.
      #
      # - To use a PDF as
      #   [file input](https://developers.openai.com/api/docs/guides/file-inputs) in the
      #   Responses API, set `purpose` to `user_data`. Pass the returned `id` as the
      #   `file_id` of an `input_file` content item. By default, `user_data` files
      #   persist until deleted. Set `expires_after` to delete the file automatically
      #   after a specified interval.
      # - Uploads with the legacy `fine-tune` purpose require a `.jsonl` file.
      # - The Batch API only supports `.jsonl` files up to 200 MB in size. The input
      #   also has a specific required
      #   [format](https://developers.openai.com/api/docs/guides/batch#1-prepare-your-batch-file).
      # - For Retrieval or `file_search` ingestion, upload files here first. If you need
      #   to attach multiple uploaded files to the same vector store, use
      #   [`/vector_stores/{vector_store_id}/file_batches`](https://developers.openai.com/api/reference/resources/vector_stores/subresources/file_batches/methods/create)
      #   instead of attaching them one by one. Vector store attachment has separate
      #   limits from file upload, including 2,000 attached files per minute per
      #   organization.
      #
      # Please [contact us](https://help.openai.com/) if you need to increase these
      # storage limits.
      sig {
        params(
          file: OpenAI::Internal::FileInput,
          purpose: OpenAI::FilePurpose::OrSymbol,
          expires_after: OpenAI::FileCreateParams::ExpiresAfter::OrHash,
          request_options: OpenAI::RequestOptions::OrHash
        )
          .returns(OpenAI::FileObject)
      }
      def create(
        # The File object (not file name) to be uploaded.
        #
        # `String`, `StringIO`, and pathless `IO` inputs are sent with generic upload
        # metadata. Use `OpenAI::FilePart` when you need to override the filename or
        # content type.
        file:,
        # The intended purpose of the uploaded file. Use `user_data` for
        # [file inputs](https://developers.openai.com/api/docs/guides/file-inputs) and
        # `batch` for [Batch API](https://developers.openai.com/api/docs/guides/batch)
        # input files.
        purpose:,
        # The expiration policy for a file. By default, files with `purpose=batch` expire
        # after 30 days and all other files are persisted until they are manually deleted.
        expires_after: nil,
        request_options: {}
      )
      end

      # Returns information about a specific file.
      sig { params(file_id: String, request_options: OpenAI::RequestOptions::OrHash).returns(OpenAI::FileObject) }
      def retrieve(
        # The ID of the file to use for this request.
        file_id,
        request_options: {}
      )
      end

      # Returns a list of files.
      sig {
        params(
          after: String,
          limit: Integer,
          order: OpenAI::FileListParams::Order::OrSymbol,
          purpose: String,
          request_options: OpenAI::RequestOptions::OrHash
        )
          .returns(OpenAI::Internal::CursorPage[OpenAI::FileObject])
      }
      def list(
        # A cursor for use in pagination. `after` is an object ID that defines your place
        # in the list. For instance, if you make a list request and receive 100 objects,
        # ending with obj_foo, your subsequent call can include after=obj_foo in order to
        # fetch the next page of the list.
        after: nil,
        # A limit on the number of objects to be returned. Limit can range between 1 and
        # 10,000, and the default is 10,000.
        limit: nil,
        # Sort order by the `created_at` timestamp of the objects. `asc` for ascending
        # order and `desc` for descending order.
        order: nil,
        # Only return files with the given purpose.
        purpose: nil,
        request_options: {}
      )
      end

      # Delete a file and remove it from all vector stores.
      sig { params(file_id: String, request_options: OpenAI::RequestOptions::OrHash).returns(OpenAI::FileDeleted) }
      def delete(
        # The ID of the file to use for this request.
        file_id,
        request_options: {}
      )
      end

      # Returns a response containing the contents of the specified file.
      sig {
        params(file_id: String, request_options: OpenAI::RequestOptions::OrHash).returns(
          T.all(StringIO, OpenAI::ResponseCarrier)
        )
      }
      def content(
        # The ID of the file to use for this request.
        file_id,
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
