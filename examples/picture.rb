#!/usr/bin/env ruby
# frozen_string_literal: true
# typed: strong

require "openai"

# gets API Key from environment variable `OPENAI_API_KEY`
client = OpenAI::Client.new

prompt = "An astronaut lounging in a tropical resort in space, pixel art"

# Generate an image based on the prompt
response = client.images.generate(model: "gpt-image-2.6-flare", prompt: prompt, output_format: :png)
encoded = response.data.to_a.first&.b64_json
abort("The image request completed without image data") if encoded.to_s.empty?
image = case decoded = encoded.to_s.unpack1("m0")
when String
  decoded
else
  abort("The image was not binary data")
end

abort("The image response was not a PNG") unless image.start_with?("\x89PNG\r\n\x1a\n".b)
File.binwrite("picture.png", image)
puts("Saved PNG to picture.png (#{image.bytesize} bytes)")
