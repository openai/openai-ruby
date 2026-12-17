# frozen_string_literal: true

module OpenAI
  module Models
    module Responses
      # Input to queue for a continuation of the response. Uses the same string or
      # input-item shape as `response.create.input`, with a non-empty array when
      # supplying input items.
      #
      # Steering accepts only messages with the `user` role. Each message may contain
      # only `type`, `role`, and `content`, with `content` as a string or an array of
      # `input_text`, `input_image`, and `input_file` parts. The optional `type` must be
      # `message`. Other roles, tool outputs, and item types are not supported for
      # steering.
      module ResponseSteerInput
        extend OpenAI::Internal::Type::Union

        # A text input, equivalent to a message with the `user` role.
        variant String

        # A non-empty list of message inputs to queue for the response.
        variant -> { OpenAI::Models::Responses::ResponseSteerInput::ResponseSteerInputItemListArray }

        # `response.steer` currently accepts only user messages. The function output
        # variant is reserved for future use. Send tool results, including audio, with
        # `response.create`.
        module ResponseSteerInputItemList
          extend OpenAI::Internal::Type::Union

          discriminator :type

          variant :message, -> { OpenAI::Responses::ResponseSteerInput::ResponseSteerInputItemList::Message }

          # The output of a function tool call.
          variant(
            :function_call_output,
            -> { OpenAI::Responses::ResponseSteerInput::ResponseSteerInputItemList::FunctionCallOutput }
          )

          class Message < OpenAI::Internal::Type::BaseModel
            # @!attribute content
            #   The message content, as an array of content parts.
            #
            #   @return [Array<OpenAI::Models::Responses::ResponseInputTextContent, OpenAI::Models::Responses::ResponseInputImageContent, OpenAI::Models::Responses::ResponseInputFileContent>, String]
            required(
              :content,
              union: -> { OpenAI::Responses::ResponseSteerInput::ResponseSteerInputItemList::Message::Content }
            )

            # @!attribute role
            #   The message role. Always `user`.
            #
            #   @return [Symbol, :user]
            required :role, const: :user

            # @!attribute type
            #   The item type. Always `message`.
            #
            #   @return [Symbol, :message]
            required :type, const: :message

            # @!attribute id
            #   The unique ID of this message item.
            #
            #   @return [String, nil]
            optional :id, String, nil?: true

            # @!attribute status
            #   The status of the message item.
            #
            #   @return [String, nil]
            optional :status, String, nil?: true

            # @!method initialize(content:, id: nil, status: nil, role: :user, type: :message)
            #   @param content [Array<OpenAI::Models::Responses::ResponseInputTextContent, OpenAI::Models::Responses::ResponseInputImageContent, OpenAI::Models::Responses::ResponseInputFileContent>, String]
            #     The message content, as an array of content parts.
            #
            #   @param id [String, nil]
            #     The unique ID of this message item.
            #
            #   @param status [String, nil]
            #     The status of the message item.
            #
            #   @param role [Symbol, :user]
            #     The message role. Always `user`.
            #
            #   @param type [Symbol, :message]
            #     The item type. Always `message`.

            # The message content, as an array of content parts.
            #
            # @see OpenAI::Models::Responses::ResponseSteerInput::ResponseSteerInputItemList::Message#content
            module Content
              extend OpenAI::Internal::Type::Union

              variant(
                -> {
                  OpenAI::Models::Responses::ResponseSteerInput::ResponseSteerInputItemList::Message::Content::ResponseSteerInputContentArray
                }
              )

              # The message content, as a single string.
              variant String

              # @!method self.variants
              #   @return [Array(Array<OpenAI::Models::Responses::ResponseInputTextContent, OpenAI::Models::Responses::ResponseInputImageContent, OpenAI::Models::Responses::ResponseInputFileContent>, String)]

              # @type [OpenAI::Internal::Type::Converter]
              ResponseSteerInputContentArray = OpenAI::Internal::Type::ArrayOf[
                union: -> { OpenAI::Responses::ResponseSteerInputContent }
              ]
            end
          end

          class FunctionCallOutput < OpenAI::Internal::Type::BaseModel
            # @!attribute output
            #   Tool output can mix text, images, files, and audio. Each audio part requires
            #   either an uploaded file ID in `file_id` or a base64 data URL in `audio_url`,
            #   never both. Submit tool audio when creating a response over HTTP or WebSocket
            #   (`response.create`), counting input tokens, or compacting. `response.steer` and
            #   direct Conversations writes do not support tool audio.
            #
            #   @return [String, Array<OpenAI::Models::Responses::ResponseInputTextContent, OpenAI::Models::Responses::ResponseInputImageContent, OpenAI::Models::Responses::ResponseInputFileContent, OpenAI::Models::Responses::ResponseToolAudio>]
            required(
              :output,
              union: -> {
                OpenAI::Responses::ResponseSteerInput::ResponseSteerInputItemList::FunctionCallOutput::Output
              }
            )

            # @!attribute type
            #   The type of the function tool call output. Always `function_call_output`.
            #
            #   @return [Symbol, :function_call_output]
            required :type, const: :function_call_output

            # @!attribute id
            #   The unique ID of the function tool call output. Populated when this item is
            #   returned via API.
            #
            #   @return [String, nil]
            optional :id, String, nil?: true

            # @!attribute call_id
            #   The unique ID of the function tool call generated by the model.
            #
            #   @return [String, nil]
            optional :call_id, String, nil?: true

            # @!attribute caller_
            #   The execution context that produced this tool call.
            #
            #   @return [OpenAI::Models::Responses::ResponseSteerInput::ResponseSteerInputItemList::FunctionCallOutput::Caller::Direct, OpenAI::Models::Responses::ResponseSteerInput::ResponseSteerInputItemList::FunctionCallOutput::Caller::Program, nil]
            optional(
              :caller_,
              union: -> {
                OpenAI::Responses::ResponseSteerInput::ResponseSteerInputItemList::FunctionCallOutput::Caller
              },
              api_name: :caller,
              nil?: true
            )

            # @!attribute name
            #   The name of the tool that produced the output.
            #
            #   @return [String, nil]
            optional :name, String, nil?: true

            # @!attribute namespace
            #   The namespace of the tool that produced the output.
            #
            #   @return [String, nil]
            optional :namespace, String, nil?: true

            # @!attribute status
            #   The status of the item. One of `in_progress`, `completed`, or `incomplete`.
            #   Populated when items are returned via API.
            #
            #   @return [Symbol, OpenAI::Models::Responses::ResponseSteerInput::ResponseSteerInputItemList::FunctionCallOutput::Status, nil]
            optional(
              :status,
              enum: -> {
                OpenAI::Responses::ResponseSteerInput::ResponseSteerInputItemList::FunctionCallOutput::Status
              },
              nil?: true
            )

            # @!method initialize(output:, id: nil, call_id: nil, caller_: nil, name: nil, namespace: nil, status: nil, type: :function_call_output)
            #   The output of a function tool call.
            #
            #   @param output [String, Array<OpenAI::Models::Responses::ResponseInputTextContent, OpenAI::Models::Responses::ResponseInputImageContent, OpenAI::Models::Responses::ResponseInputFileContent, OpenAI::Models::Responses::ResponseToolAudio>]
            #     Tool output can mix text, images, files, and audio. Each audio part requires
            #     either an uploaded file ID in `file_id` or a base64 data URL in `audio_url`,
            #     never both. Submit tool audio when creating a response over HTTP or WebSocket
            #     (`response.create`), counting input tokens, or compacting. `response.steer` and
            #     direct Conversations writes do not support tool audio.
            #
            #   @param id [String, nil]
            #     The unique ID of the function tool call output. Populated when this item is
            #     returned via API.
            #
            #   @param call_id [String, nil]
            #     The unique ID of the function tool call generated by the model.
            #
            #   @param caller_ [OpenAI::Models::Responses::ResponseSteerInput::ResponseSteerInputItemList::FunctionCallOutput::Caller::Direct, OpenAI::Models::Responses::ResponseSteerInput::ResponseSteerInputItemList::FunctionCallOutput::Caller::Program, nil]
            #     The execution context that produced this tool call.
            #
            #   @param name [String, nil]
            #     The name of the tool that produced the output.
            #
            #   @param namespace [String, nil]
            #     The namespace of the tool that produced the output.
            #
            #   @param status [Symbol, OpenAI::Models::Responses::ResponseSteerInput::ResponseSteerInputItemList::FunctionCallOutput::Status, nil]
            #     The status of the item. One of `in_progress`, `completed`, or `incomplete`.
            #     Populated when items are returned via API.
            #
            #   @param type [Symbol, :function_call_output]
            #     The type of the function tool call output. Always `function_call_output`.

            # Tool output can mix text, images, files, and audio. Each audio part requires
            # either an uploaded file ID in `file_id` or a base64 data URL in `audio_url`,
            # never both. Submit tool audio when creating a response over HTTP or WebSocket
            # (`response.create`), counting input tokens, or compacting. `response.steer` and
            # direct Conversations writes do not support tool audio.
            #
            # @see OpenAI::Models::Responses::ResponseSteerInput::ResponseSteerInputItemList::FunctionCallOutput#output
            module Output
              extend OpenAI::Internal::Type::Union

              # A JSON string of the output of the function tool call.
              variant String

              # Tool output can mix text, images, files, and audio. Each audio part requires either an uploaded file ID in `file_id` or a base64 data URL in `audio_url`, never both. Submit tool audio when creating a response over HTTP or WebSocket (`response.create`), counting input tokens, or compacting. `response.steer` and direct Conversations writes do not support tool audio.
              variant -> { OpenAI::Responses::ResponseFunctionCallOutputItemList }

              # @!method self.variants
              #   @return [Array(String, Array<OpenAI::Models::Responses::ResponseInputTextContent, OpenAI::Models::Responses::ResponseInputImageContent, OpenAI::Models::Responses::ResponseInputFileContent, OpenAI::Models::Responses::ResponseToolAudio>)]
            end

            # The execution context that produced this tool call.
            #
            # @see OpenAI::Models::Responses::ResponseSteerInput::ResponseSteerInputItemList::FunctionCallOutput#caller_
            module Caller
              extend OpenAI::Internal::Type::Union

              discriminator :type

              variant(
                :direct,
                -> {
                  OpenAI::Responses::ResponseSteerInput::ResponseSteerInputItemList::FunctionCallOutput::Caller::Direct
                }
              )

              variant(
                :program,
                -> {
                  OpenAI::Responses::ResponseSteerInput::ResponseSteerInputItemList::FunctionCallOutput::Caller::Program
                }
              )

              class Direct < OpenAI::Internal::Type::BaseModel
                # @!attribute type
                #   The caller type. Always `direct`.
                #
                #   @return [Symbol, :direct]
                required :type, const: :direct

                # @!method initialize(type: :direct)
                #   @param type [Symbol, :direct]
                #     The caller type. Always `direct`.
              end

              class Program < OpenAI::Internal::Type::BaseModel
                # @!attribute caller_id
                #   The call ID of the program item that produced this tool call.
                #
                #   @return [String]
                required :caller_id, String

                # @!attribute type
                #   The caller type. Always `program`.
                #
                #   @return [Symbol, :program]
                required :type, const: :program

                # @!method initialize(caller_id:, type: :program)
                #   @param caller_id [String]
                #     The call ID of the program item that produced this tool call.
                #
                #   @param type [Symbol, :program]
                #     The caller type. Always `program`.
              end

              # @!method self.variants
              #   @return [Array(OpenAI::Models::Responses::ResponseSteerInput::ResponseSteerInputItemList::FunctionCallOutput::Caller::Direct, OpenAI::Models::Responses::ResponseSteerInput::ResponseSteerInputItemList::FunctionCallOutput::Caller::Program)]
            end

            # The status of the item. One of `in_progress`, `completed`, or `incomplete`.
            # Populated when items are returned via API.
            #
            # @see OpenAI::Models::Responses::ResponseSteerInput::ResponseSteerInputItemList::FunctionCallOutput#status
            module Status
              extend OpenAI::Internal::Type::Enum

              IN_PROGRESS = :in_progress
              COMPLETED = :completed
              INCOMPLETE = :incomplete

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          # @!method self.variants
          #   @return [Array(OpenAI::Models::Responses::ResponseSteerInput::ResponseSteerInputItemList::Message, OpenAI::Models::Responses::ResponseSteerInput::ResponseSteerInputItemList::FunctionCallOutput)]
        end

        # @!method self.variants
        #   @return [Array(String, Array<Hash{Symbol=>Object}>)]

        # @type [OpenAI::Internal::Type::Converter]
        ResponseSteerInputItemListArray = OpenAI::Internal::Type::ArrayOf[
          union: -> {
            OpenAI::Responses::ResponseSteerInput::ResponseSteerInputItemList
          }
        ]
      end
    end
  end
end
