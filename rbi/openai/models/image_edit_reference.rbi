# typed: strong

module OpenAI
  module Models

    class ImageEditReference < OpenAI::Internal::Type::BaseModel

      OrHash = T.type_alias do
        T.any(
          OpenAI::ImageEditReference,
          OpenAI::Internal::AnyHash
        )
      end

      # The File API ID of an uploaded image to use as input.
      sig { returns(T.nilable(String)) }
      attr_reader :file_id

      sig { params(file_id: String).void }
      attr_writer :file_id

      # A fully qualified URL or base64-encoded data URL.
      sig { returns(T.nilable(String)) }
      attr_reader :image_url

      sig { params(image_url: String).void }
      attr_writer :image_url

      # Reference an input image by either URL or uploaded file ID. Provide exactly one
      # of `image_url` or `file_id`.
      sig do
        params(

          file_id: String,

          image_url: String
        )
          .returns(T.attached_class)
      end
      def self.new(

        # The File API ID of an uploaded image to use as input.
        file_id: nil,

        # A fully qualified URL or base64-encoded data URL.

        image_url: nil
      )
      end

      sig do
        override.returns(
          {file_id: String, image_url: String}
        )
      end
      def to_hash
      end

    end

  end
end
