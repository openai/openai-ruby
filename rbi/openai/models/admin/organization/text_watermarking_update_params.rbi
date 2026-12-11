# typed: strong

module OpenAI
  module Models

    module Admin

      module Organization

        class TextWatermarkingUpdateParams < OpenAI::Internal::Type::BaseModel

          extend OpenAI::Internal::Type::RequestParameters::Converter
          include OpenAI::Internal::Type::RequestParameters

          OrHash = T.type_alias do
            T.any(
              OpenAI::Admin::Organization::TextWatermarkingUpdateParams,
              OpenAI::Internal::AnyHash
            )
          end

          # Replace the selected model IDs. An empty list disables watermarking. Accepts at
          # most 100 distinct model IDs; duplicates are ignored.
          sig { returns(T.nilable(T::Array[String])) }
          attr_reader :enabled_model_ids

          sig { params(enabled_model_ids: T::Array[String]).void }
          attr_writer :enabled_model_ids

          sig do
            params(

              enabled_model_ids: T::Array[String],

              request_options: OpenAI::RequestOptions::OrHash
            )
              .returns(T.attached_class)
          end
          def self.new(

            # Replace the selected model IDs. An empty list disables watermarking. Accepts at
            # most 100 distinct model IDs; duplicates are ignored.
            enabled_model_ids: nil,

            request_options: {}
          )
          end

          sig do
            override.returns(
              {enabled_model_ids: T::Array[String], request_options: OpenAI::RequestOptions}
            )
          end
          def to_hash
          end

        end

      end

    end

  end
end
