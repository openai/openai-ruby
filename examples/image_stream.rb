#!/usr/bin/env ruby
# frozen_string_literal: true
# typed: strong

require "openai"

client = OpenAI::Client.new

puts("Starting image streaming example...")

stream = client.images.generate_stream_raw(
  model: "gpt-image-2.6-flare",
  prompt: "A cute baby sea otter",
  n: 1,
  output_format: :png,
  size: "1024x1024",
  partial_images: 3
)

completed_count = 0
stream.each do |event|
  case event
  when OpenAI::Models::ImageGenPartialImageEvent
    puts("  Partial image #{event.partial_image_index + 1}/3 received")
    puts("  Size: #{event.b64_json.length} characters (base64)")

    # Save partial image to file
    filename = "partial_#{event.partial_image_index + 1}.png"
    image_data = case decoded = event.b64_json.unpack1("m0")
    when String
      decoded
    else
      abort("The image was not binary data")
    end

    File.binwrite(filename, image_data)
    puts("  Saved to: #{File.expand_path(filename)}")

  when OpenAI::Models::ImageGenCompletedEvent
    image_data = case decoded = event.b64_json.unpack1("m0")
    when String
      decoded
    else
      abort("The image was not binary data")
    end

    abort("The completed image event did not contain image data") if image_data.empty?

    abort("The completed image was not a PNG") unless image_data.start_with?("\x89PNG\r\n\x1a\n".b)

    completed_count += 1
    puts("\n✅ Final image completed!")
    puts("  Size: #{event.b64_json.length} characters (base64)")

    # Save final image to file
    filename = "final_image.png"
    File.binwrite(filename, image_data)
    puts("  Saved to: #{File.expand_path(filename)}")
  end
end

abort("Image stream ended before the final image completed") if completed_count.zero?

puts("Image streaming completed!")
