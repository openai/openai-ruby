# frozen_string_literal: true

module OpenAI
  module Models
    class ImageEditReference < OpenAI::Internal::Type::BaseModel
      # @!attribute file_id
      #   The File API ID of an uploaded image to use as input.
      #
      #   @return [String, nil]
      optional :file_id, String

      # @!attribute image_url
      #   A fully qualified URL or base64-encoded data URL.
      #
      #   @return [String, nil]
      optional :image_url, String

      # @!method initialize(file_id: nil, image_url: nil)
      #   Reference an input image by either URL or uploaded file ID. Provide exactly one
      #   of `image_url` or `file_id`.
      #
      #   @param file_id [String]
      #     The File API ID of an uploaded image to use as input.
      #
      #   @param image_url [String]
      #     A fully qualified URL or base64-encoded data URL.
    end
  end
end
