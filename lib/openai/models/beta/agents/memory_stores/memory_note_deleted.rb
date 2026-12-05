# frozen_string_literal: true

module OpenAI
  module Models
    module Beta
      module Agents
        module MemoryStores
          # @see OpenAI::Resources::Beta::Agents::MemoryStores::Notes#delete
          class MemoryNoteDeleted < OpenAI::Internal::Type::BaseModel
            # @!attribute id
            #
            #   @return [String]
            required :id, String

            # @!attribute deleted
            #
            #   @return [Boolean]
            required :deleted, OpenAI::Internal::Type::Boolean

            # @!method initialize(id:, deleted:)
            #   @param id [String]
            #   @param deleted [Boolean]
          end
        end
      end
    end
  end
end
