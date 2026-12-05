# typed: strong

module OpenAI
  module Models

    module Beta

      module Agents

        module MemoryStores

          class NoteRetrieveParams < OpenAI::Internal::Type::BaseModel

            extend OpenAI::Internal::Type::RequestParameters::Converter
            include OpenAI::Internal::Type::RequestParameters

            OrHash = T.type_alias do
              T.any(
                OpenAI::Beta::Agents::MemoryStores::NoteRetrieveParams,
                OpenAI::Internal::AnyHash
              )
            end

            sig { returns(String) }
            attr_accessor :store_id

            sig { returns(String) }
            attr_accessor :note_id

            sig do
              params(

                store_id: String,

                note_id: String,

                request_options: OpenAI::RequestOptions::OrHash
              )
                .returns(T.attached_class)
            end
            def self.new(

              store_id:,

              note_id:,

              request_options: {}
            )
            end

            sig do
              override.returns(
                {store_id: String, note_id: String, request_options: OpenAI::RequestOptions}
              )
            end
            def to_hash
            end

          end

        end

      end

    end

  end
end
