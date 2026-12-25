# frozen_string_literal: true

require_relative "test_helper"

class OpenAI::Test::ImageEditEncodingTest < Minitest::Test
  extend Minitest::Serial
  include WebMock::API

  def before_all
    super
    WebMock.enable!
    WebMock.disable_net_connect!
  end

  def after_all
    WebMock.disable!
    super
  end

  def teardown
    WebMock.reset!
    super
  end

  [:edit, :edit_stream_raw].each do |operation|
    [true, false].each do |upload|
      define_method("test_#{operation}_#{upload ? "upload_override" : "reference"}") do
        streaming = operation == :edit_stream_raw
        bytes = "\x89PNG\r\n\x1A\n".b
        request = stub_request(:post, "http://localhost/images/edits").to_return do |sent|
          if upload
            assert_match(%r{\Amultipart/form-data; boundary=}, sent.headers.fetch("Content-Type"))
            assert_includes(sent.body.b, "filename=\"example.png\"")
            assert_includes(sent.body.b, bytes)
          else
            assert_match(%r{\Aapplication/json}, sent.headers.fetch("Content-Type"))
            assert_equal("req_test", JSON.parse(sent.body).fetch("previous_request_id"))
          end

          {
            status: 200,
            headers: {"content-type" => streaming ? "text/event-stream" : "application/json"},
            body: streaming ? "data: [DONE]\n\n" : JSON.generate(created: 1, data: [])
          }
        end

        client = OpenAI::Client.new(base_url: "http://localhost", api_key: "synthetic-key", max_retries: 0)
        params = {prompt: "A synthetic image"}
        if upload
          file = OpenAI::FilePart.new(StringIO.new(bytes), filename: "example.png", content_type: "image/png")
          params[:request_options] = {extra_body: {image: file}}
        else
          params[:previous_request_id] = "req_test"
        end

        streaming ? client.images.edit_stream_raw(params).to_a : client.images.edit(params)
        assert_requested(request, times: 1)
      end
    end
  end
end
