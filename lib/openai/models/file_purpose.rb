# frozen_string_literal: true

module OpenAI
  module Models
    # The intended purpose of the uploaded file. Use `user_data` for
    # [file inputs](https://developers.openai.com/api/docs/guides/file-inputs) and
    # `batch` for [Batch API](https://developers.openai.com/api/docs/guides/batch)
    # input files.
    module FilePurpose
      extend OpenAI::Internal::Type::Enum

      ASSISTANTS = :assistants
      BATCH = :batch
      FINE_TUNE = :"fine-tune"
      VISION = :vision
      USER_DATA = :user_data
      EVALS = :evals

      # @!method self.values
      #   @return [Array<Symbol>]
    end
  end
end
