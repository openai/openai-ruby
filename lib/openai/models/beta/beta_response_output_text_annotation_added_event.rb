# frozen_string_literal: true

module OpenAI
  module Models
    module Beta
      class BetaResponseOutputTextAnnotationAddedEvent < OpenAI::Internal::Type::BaseModel
        # @!attribute annotation
        #   The annotation object being added. (See annotation schema for details.)
        #
        #   @return [OpenAI::Models::Beta::BetaResponseOutputTextAnnotationAddedEvent::Annotation::FileCitation, OpenAI::Models::Beta::BetaResponseOutputTextAnnotationAddedEvent::Annotation::URLCitation, OpenAI::Models::Beta::BetaResponseOutputTextAnnotationAddedEvent::Annotation::ContainerFileCitation, OpenAI::Models::Beta::BetaResponseOutputTextAnnotationAddedEvent::Annotation::FilePath, nil]
        required(
          :annotation,
          union: -> { OpenAI::Beta::BetaResponseOutputTextAnnotationAddedEvent::Annotation },
          nil?: true
        )

        # @!attribute annotation_index
        #   The index of the annotation within the content part.
        #
        #   @return [Integer]
        required :annotation_index, Integer

        # @!attribute content_index
        #   The index of the content part within the output item.
        #
        #   @return [Integer]
        required :content_index, Integer

        # @!attribute item_id
        #   The unique identifier of the item to which the annotation is being added.
        #
        #   @return [String]
        required :item_id, String

        # @!attribute output_index
        #   The index of the output item in the response's output array.
        #
        #   @return [Integer]
        required :output_index, Integer

        # @!attribute sequence_number
        #   The sequence number of this event.
        #
        #   @return [Integer]
        required :sequence_number, Integer

        # @!attribute type
        #   The type of the event. Always 'response.output_text.annotation.added'.
        #
        #   @return [Symbol, :"response.output_text.annotation.added"]
        required :type, const: :"response.output_text.annotation.added"

        # @!attribute agent
        #   The agent that owns this multi-agent streaming event.
        #
        #   @return [OpenAI::Models::Beta::BetaResponseOutputTextAnnotationAddedEvent::Agent, nil]
        optional :agent, -> { OpenAI::Beta::BetaResponseOutputTextAnnotationAddedEvent::Agent }, nil?: true

        # @!method initialize(annotation:, annotation_index:, content_index:, item_id:, output_index:, sequence_number:, agent: nil, type: :"response.output_text.annotation.added")
        #   Emitted when an annotation is added to output text content.
        #
        #   @param annotation [OpenAI::Models::Beta::BetaResponseOutputTextAnnotationAddedEvent::Annotation::FileCitation, OpenAI::Models::Beta::BetaResponseOutputTextAnnotationAddedEvent::Annotation::URLCitation, OpenAI::Models::Beta::BetaResponseOutputTextAnnotationAddedEvent::Annotation::ContainerFileCitation, OpenAI::Models::Beta::BetaResponseOutputTextAnnotationAddedEvent::Annotation::FilePath, nil]
        #     The annotation object being added. (See annotation schema for details.)
        #
        #   @param annotation_index [Integer]
        #     The index of the annotation within the content part.
        #
        #   @param content_index [Integer]
        #     The index of the content part within the output item.
        #
        #   @param item_id [String]
        #     The unique identifier of the item to which the annotation is being added.
        #
        #   @param output_index [Integer]
        #     The index of the output item in the response's output array.
        #
        #   @param sequence_number [Integer]
        #     The sequence number of this event.
        #
        #   @param agent [OpenAI::Models::Beta::BetaResponseOutputTextAnnotationAddedEvent::Agent, nil]
        #     The agent that owns this multi-agent streaming event.
        #
        #   @param type [Symbol, :"response.output_text.annotation.added"]
        #     The type of the event. Always 'response.output_text.annotation.added'.

        # The annotation object being added. (See annotation schema for details.)
        #
        # @see OpenAI::Models::Beta::BetaResponseOutputTextAnnotationAddedEvent#annotation
        module Annotation
          extend OpenAI::Internal::Type::Union

          discriminator :type

          # A citation to a file.
          variant(
            :file_citation,
            -> { OpenAI::Beta::BetaResponseOutputTextAnnotationAddedEvent::Annotation::FileCitation }
          )

          # A citation for a web resource used to generate a model response.
          variant(
            :url_citation,
            -> { OpenAI::Beta::BetaResponseOutputTextAnnotationAddedEvent::Annotation::URLCitation }
          )

          # A citation for a container file used to generate a model response.
          variant(
            :container_file_citation,
            -> { OpenAI::Beta::BetaResponseOutputTextAnnotationAddedEvent::Annotation::ContainerFileCitation }
          )

          # A path to a file.
          variant :file_path, -> { OpenAI::Beta::BetaResponseOutputTextAnnotationAddedEvent::Annotation::FilePath }

          class FileCitation < OpenAI::Internal::Type::BaseModel
            # @!attribute file_id
            #   The ID of the file.
            #
            #   @return [String]
            required :file_id, String

            # @!attribute filename
            #   The filename of the file cited.
            #
            #   @return [String]
            required :filename, String

            # @!attribute index
            #   The index in the output text at which to insert the file citation.
            #
            #   @return [Integer]
            required :index, Integer

            # @!attribute type
            #   The type of the file citation. Always `file_citation`.
            #
            #   @return [Symbol, :file_citation]
            required :type, const: :file_citation

            # @!method initialize(file_id:, filename:, index:, type: :file_citation)
            #   A citation to a file.
            #
            #   @param file_id [String]
            #     The ID of the file.
            #
            #   @param filename [String]
            #     The filename of the file cited.
            #
            #   @param index [Integer]
            #     The index in the output text at which to insert the file citation.
            #
            #   @param type [Symbol, :file_citation]
            #     The type of the file citation. Always `file_citation`.
          end

          class URLCitation < OpenAI::Internal::Type::BaseModel
            # @!attribute end_index
            #   The position immediately after the citation in this part's `text`. Count Unicode
            #   code points from zero. If the citation ends the part, `end_index` equals the
            #   length of `text` in code points.
            #
            #   @return [Integer]
            required :end_index, Integer

            # @!attribute start_index
            #   Where the citation starts in this part's `text`. Count Unicode code points from
            #   zero.
            #
            #   @return [Integer]
            required :start_index, Integer

            # @!attribute title
            #   The title of the web resource.
            #
            #   @return [String]
            required :title, String

            # @!attribute type
            #   The type of the URL citation. Always `url_citation`.
            #
            #   @return [Symbol, :url_citation]
            required :type, const: :url_citation

            # @!attribute url
            #   The URL of the web resource.
            #
            #   @return [String]
            required :url, String

            # @!method initialize(end_index:, start_index:, title:, url:, type: :url_citation)
            #   A citation for a web resource used to generate a model response.
            #
            #   @param end_index [Integer]
            #     The position immediately after the citation in this part's `text`. Count Unicode
            #     code points from zero. If the citation ends the part, `end_index` equals the
            #     length of `text` in code points.
            #
            #   @param start_index [Integer]
            #     Where the citation starts in this part's `text`. Count Unicode code points from
            #     zero.
            #
            #   @param title [String]
            #     The title of the web resource.
            #
            #   @param url [String]
            #     The URL of the web resource.
            #
            #   @param type [Symbol, :url_citation]
            #     The type of the URL citation. Always `url_citation`.
          end

          class ContainerFileCitation < OpenAI::Internal::Type::BaseModel
            # @!attribute container_id
            #   The ID of the container file.
            #
            #   @return [String]
            required :container_id, String

            # @!attribute end_index
            #   The index of the last character of the container file citation in the message.
            #
            #   @return [Integer]
            required :end_index, Integer

            # @!attribute file_id
            #   The ID of the file.
            #
            #   @return [String]
            required :file_id, String

            # @!attribute filename
            #   The filename of the container file cited.
            #
            #   @return [String]
            required :filename, String

            # @!attribute start_index
            #   The index of the first character of the container file citation in the message.
            #
            #   @return [Integer]
            required :start_index, Integer

            # @!attribute type
            #   The type of the container file citation. Always `container_file_citation`.
            #
            #   @return [Symbol, :container_file_citation]
            required :type, const: :container_file_citation

            # @!method initialize(container_id:, end_index:, file_id:, filename:, start_index:, type: :container_file_citation)
            #   A citation for a container file used to generate a model response.
            #
            #   @param container_id [String]
            #     The ID of the container file.
            #
            #   @param end_index [Integer]
            #     The index of the last character of the container file citation in the message.
            #
            #   @param file_id [String]
            #     The ID of the file.
            #
            #   @param filename [String]
            #     The filename of the container file cited.
            #
            #   @param start_index [Integer]
            #     The index of the first character of the container file citation in the message.
            #
            #   @param type [Symbol, :container_file_citation]
            #     The type of the container file citation. Always `container_file_citation`.
          end

          class FilePath < OpenAI::Internal::Type::BaseModel
            # @!attribute file_id
            #   The ID of the file.
            #
            #   @return [String]
            required :file_id, String

            # @!attribute index
            #   The index of the file in the list of files.
            #
            #   @return [Integer]
            required :index, Integer

            # @!attribute type
            #   The type of the file path. Always `file_path`.
            #
            #   @return [Symbol, :file_path]
            required :type, const: :file_path

            # @!method initialize(file_id:, index:, type: :file_path)
            #   A path to a file.
            #
            #   @param file_id [String]
            #     The ID of the file.
            #
            #   @param index [Integer]
            #     The index of the file in the list of files.
            #
            #   @param type [Symbol, :file_path]
            #     The type of the file path. Always `file_path`.
          end

          # @!method self.variants
          #   @return [Array(OpenAI::Models::Beta::BetaResponseOutputTextAnnotationAddedEvent::Annotation::FileCitation, OpenAI::Models::Beta::BetaResponseOutputTextAnnotationAddedEvent::Annotation::URLCitation, OpenAI::Models::Beta::BetaResponseOutputTextAnnotationAddedEvent::Annotation::ContainerFileCitation, OpenAI::Models::Beta::BetaResponseOutputTextAnnotationAddedEvent::Annotation::FilePath)]
        end

        # @see OpenAI::Models::Beta::BetaResponseOutputTextAnnotationAddedEvent#agent
        class Agent < OpenAI::Internal::Type::BaseModel
          # @!attribute agent_name
          #   The canonical name of the agent that produced this item.
          #
          #   @return [String]
          required :agent_name, String

          # @!method initialize(agent_name:)
          #   The agent that owns this multi-agent streaming event.
          #
          #   @param agent_name [String]
          #     The canonical name of the agent that produced this item.
        end
      end
    end

    BetaResponseOutputTextAnnotationAddedEvent = Beta::BetaResponseOutputTextAnnotationAddedEvent
  end
end
