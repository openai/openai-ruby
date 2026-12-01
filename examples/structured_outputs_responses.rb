#!/usr/bin/env ruby
# frozen_string_literal: true

require "openai"

class Location < OpenAI::BaseModel
  required :address, String
  required :city, String, doc: "City name"
  required :postal_code, String, nil?: true
end

# Participant model with an optional last_name and an enum for status
class Participant < OpenAI::BaseModel
  required :first_name, String
  required :last_name, String, nil?: true
  required :status, OpenAI::EnumOf[:confirmed, :unconfirmed, :tentative]
end

# CalendarEvent model with a list of participants.
class CalendarEvent < OpenAI::BaseModel
  required :name, String
  required :date, String
  required :participants, OpenAI::ArrayOf[Participant]
  required :optional_participants, OpenAI::ArrayOf[Participant, doc: "who might not show up"], nil?: true
  required :is_virtual, OpenAI::Boolean
  required(
    :location,
    OpenAI::UnionOf[String, Location],
    nil?: true,
    doc: "Event location"
  )
end

client = OpenAI::Client.new

response = client.responses.create(
  model: "gpt-6.2-sol",
  input: [
    {role: :system, content: "Extract the event information."},
    {
      role: :user,
      content: <<~CONTENT
        Alice Shah and Lena are going to a science fair on Friday at 123 Main St. in San Diego.
        They have also invited Jasper Vellani and Talia Groves - Jasper has not responded and Talia said she is thinking about it.
      CONTENT
    }
  ],
  text: CalendarEvent
)

parsed_output_received = false
response
  .output
  .grep(OpenAI::Models::Responses::ResponseOutputMessage)
  .flat_map(&:content)
  .grep(OpenAI::Models::Responses::ResponseOutputText)
  .each do |content|
    # parsed is an instance of `CalendarEvent`
    parsed = content.parsed
    next unless parsed.is_a?(CalendarEvent)

    parsed_output_received = true
    pp(parsed)
  end

abort("The response did not contain a parsed CalendarEvent") unless parsed_output_received
