# frozen_string_literal: true

module OpenAI
  module Resources
    # Given a prompt and/or an input image, the model will generate a new image.
    class Images
      # @deprecated
      #
      # Image variations retired on May 12, 2026. Requests return HTTP 410. Use
      # [image edits](https://developers.openai.com/api/reference/resources/images/methods/edit)
      # with `gpt-image-2.6-flare`, a source image and a prompt describing the
      # variation. Decode `data[0].b64_json` to save the image. The schemas below
      # describe the historical contract.
      #
      # `String`, `StringIO`, and pathless `IO` inputs are sent with generic upload
      # metadata. Use `OpenAI::FilePart` when you need to override the filename or
      # content type.
      #
      # @overload create_variation(image:, model: nil, n: nil, response_format: nil, size: nil, user: nil, request_options: {})
      #
      # @param image [Pathname, StringIO, IO, String, OpenAI::FilePart]
      #   The image to use as the basis for the variation(s). Must be a valid PNG file,
      #   less than 4MB, and square.
      #
      #   `String`, `StringIO`, and pathless `IO` inputs are sent with generic upload
      #   metadata. Use `OpenAI::FilePart` when you need to override the filename or
      #   content type.
      #
      # @param model [String, Symbol, OpenAI::Models::ImageModel, nil]
      #   The legacy model used by the retired image variations endpoint. This endpoint no
      #   longer accepts requests.
      #
      # @param n [Integer, nil]
      #   The number of images to generate. Must be between 1 and 10.
      #
      # @param response_format [Symbol, OpenAI::Models::ImageCreateVariationParams::ResponseFormat, nil]
      #   The format in which the generated images are returned. Must be one of `url` or
      #   `b64_json`. URLs are only valid for 60 minutes after the image has been
      #   generated.
      #
      # @param size [Symbol, OpenAI::Models::ImageCreateVariationParams::Size, nil]
      #   The size of the generated images. Must be one of `256x256`, `512x512`, or
      #   `1024x1024`.
      #
      # @param user [String]
      #   A unique identifier representing your end-user, which can help OpenAI to monitor
      #   and detect abuse.
      #   [Learn more](https://developers.openai.com/api/docs/guides/safety-best-practices#implement-safety-identifiers).
      #
      # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [OpenAI::Models::ImagesResponse]
      #
      # @see OpenAI::Models::ImageCreateVariationParams
      def create_variation(params)
        parsed, options = OpenAI::ImageCreateVariationParams.dump_request(params)
        @client.request(
          method: :post,
          path: "images/variations",
          headers: {"content-type" => "multipart/form-data"},
          body: parsed,
          model: OpenAI::ImagesResponse,
          security: {bearer_auth: true},
          options: options
        )
      end

      # See {OpenAI::Resources::Images#edit_stream_raw} for streaming counterpart.
      #
      # Creates an edited or extended image given one or more source images and a
      # prompt. This endpoint supports GPT Image models.
      #
      # `String`, `StringIO`, and pathless `IO` inputs are sent with generic upload
      # metadata. Use `OpenAI::FilePart` when you need to override the filename or
      # content type.
      #
      # @overload edit(prompt:, background: nil, complexity: nil, encrypted_edit_state: nil, frame_count: nil, frame_duration_ms: nil, image: nil, images: nil, input_fidelity: nil, markup: nil, mask: nil, model: nil, moderation: nil, n: nil, output_compression: nil, output_format: nil, partial_images: nil, previous_request_id: nil, quality: nil, response_format: nil, safety_identifier: nil, size: nil, store: nil, svg: nil, user: nil, request_options: {})
      #
      # @param prompt [String]
      #   A text description of the desired image(s). The maximum length is 32000
      #   characters for the GPT image models.
      #
      # @param background [Symbol, OpenAI::Models::ImageEditParams::Background, nil]
      #   Allows to set transparency for the background of the generated image(s). Must be
      #   one of `transparent`, `opaque`, or `auto` (default value). When `auto` is used,
      #   the model will automatically determine the best background for the image.
      #
      #   `gpt-image-2.5-sunburst` and `gpt-image-2.5-flare`, including their `2026-09-08`
      #   snapshots, support `opaque` and `transparent` backgrounds. Transparent
      #   backgrounds are available for supported GPT Image models. For `gpt-image-2` and
      #   `gpt-image-2-2026-04-21`, this support is in preview. When using `transparent`,
      #   set the output format to `png` or `webp`.
      #
      # @param complexity [Symbol, OpenAI::Models::ImageEditParams::Complexity, nil]
      #   Computation spent planning the image, independently of rendering quality. Uses
      #   the image model's configured default when omitted. For SVG output, controls the
      #   reference image, independently of the SVG author's reasoning.
      #
      # @param encrypted_edit_state [String]
      #   To help preserve details, send the latest image and its edit state unchanged.
      #   Put that image first.
      #
      # @param frame_count [Integer, nil]
      #   Number of frames for GIF output. Accepts integers from 2 through 16. Defaults to
      #   9 when omitted. Only supported with output_format=gif. The requested size must
      #   satisfy the selected model's GIF size limits. GIF output does not support
      #   streaming, partial images, masks, or custom output compression. Requires access
      #   to the GIF preview for the selected model.
      #
      # @param frame_duration_ms [Integer, nil]
      #   Requested delay per GIF frame, in milliseconds. Defaults to 200 when omitted.
      #   GIF output rounds to the nearest 10 ms and caps the encoded delay at 655,350 ms
      #   per frame. Only supported with output_format=gif.
      #
      # @param image [Pathname, StringIO, IO, String, OpenAI::FilePart, Array<Pathname, StringIO, IO, String, OpenAI::FilePart>]
      #   Supply up to 16 input images. Each must be a PNG, WebP, or JPEG file smaller
      #   than 50 MB.
      #
      #   `String`, `StringIO`, and pathless `IO` inputs are sent with generic upload
      #   metadata. Use `OpenAI::FilePart` when you need to override the filename or
      #   content type.
      #
      # @param images [Array<OpenAI::Models::ImageEditReference>]
      #   The images to edit. This field is required unless you continue a stored edit
      #   with `previous_request_id`. For a standard edit, you can provide up to 16 images
      #   as URLs, base64 data URLs, or file IDs.
      #
      # @param input_fidelity [Symbol, OpenAI::Models::ImageEditParams::InputFidelity, nil]
      #   Legacy control for matching the style and features of input images. Omit this
      #   parameter for GPT Image 2 and later.
      #
      # @param markup [Pathname, StringIO, IO, String, OpenAI::FilePart]
      #   A transparent PNG overlaid on the first image to guide the edit. Must match that
      #   image's dimensions after orientation and contain transparent pixels. Supported
      #   by GPT Image 2.5 and 2.6. Cannot be combined with `mask`.
      #
      #   `String`, `StringIO`, and pathless `IO` inputs are sent with generic upload
      #   metadata. Use `OpenAI::FilePart` when you need to override the filename or
      #   content type.
      #
      # @param mask [Pathname, StringIO, IO, String, OpenAI::FilePart]
      #   An additional image whose fully transparent areas (e.g. where alpha is zero)
      #   indicate where `image` should be edited. If there are multiple images provided,
      #   the mask will be applied on the first image. Must be a valid PNG file, less than
      #   4MB, and have the same dimensions as `image`.
      #
      #   `String`, `StringIO`, and pathless `IO` inputs are sent with generic upload
      #   metadata. Use `OpenAI::FilePart` when you need to override the filename or
      #   content type.
      #
      # @param model [String, Symbol, OpenAI::Models::ImageModel, nil]
      #   Use `gpt-image-2.6-flare` for quick iterations or `gpt-image-2.6-sunburst` for
      #   fine detail. Specify the model explicitly.
      #
      # @param moderation [Symbol, OpenAI::Models::ImageEditParams::Moderation]
      #   Controls content filtering for GPT Image edits. Use `auto` for standard
      #   filtering or `low` for less restrictive filtering.
      #
      # @param n [Integer, nil]
      #   The number of images to generate. Must be between 1 and 10.
      #
      # @param output_compression [Integer, nil]
      #   The compression level (0-100%) for the generated images. This parameter is only
      #   supported for the GPT image models with the `webp` or `jpeg` output formats, and
      #   defaults to 100.
      #
      # @param output_format [Symbol, OpenAI::Models::ImageEditParams::OutputFormat, nil]
      #   The format in which the generated images are returned. This parameter is only
      #   supported for the GPT image models. The default value is `png`. SVG output
      #   requires a supported image model and project access.
      #
      # @param partial_images [Integer, nil]
      #   The number of partial images to generate. This parameter is used for streaming
      #   responses that return partial images. Value must be between 0 and 3. When set to
      #   0, the response will be a single image sent in one streaming event.
      #
      #   Note that the final image may be sent before the full number of partial images
      #   are generated if the full image is generated more quickly.
      #
      # @param previous_request_id [String]
      #   To continue a stored edit in the same project, use the value of its
      #   `x-request-id` response header. Send a new `prompt` in a JSON request. Omit
      #   `images` to reuse the stored images. Your organization must have access to
      #   stored edits. If Zero Data Retention (ZDR) applies to your organization or
      #   project, the API ignores `previous_request_id` and requires `images`.
      #
      # @param quality [Symbol, OpenAI::Models::ImageEditParams::Quality, nil]
      #   Output quality defaults to `auto`. Choose `low`, `medium`, or `high`. GPT Image
      #   2.6 and 2.5 Sunburst and Flare also support `xhigh` and `max`.
      #
      # @param response_format [Symbol, OpenAI::Models::ImageEditParams::ResponseFormat, nil]
      #   Legacy response format parameter for retired image models. Unsupported for GPT
      #   image models, which always return base64-encoded images.
      #
      # @param safety_identifier [String, nil]
      #   A stable identifier for an end user in your organization, used for safety
      #   monitoring and abuse detection. Hash a username or email address to avoid
      #   sending identifying information. A non-empty value takes precedence over the
      #   deprecated `user` parameter. If omitted, null, or empty, the API uses `user`
      #   when available.
      #   [Learn more](https://developers.openai.com/api/docs/guides/safety-best-practices#implement-safety-identifiers).
      #
      # @param size [String, Symbol, OpenAI::Models::ImageEditParams::Size, nil]
      #   Use `auto` (default) or a standard size such as `1024x1024`, `1536x1024` or
      #   `1024x1536`. Sunburst and Flare also support custom `WIDTHxHEIGHT` sizes such as
      #   `1536x864`. The deprecated `gpt-image-2` and `gpt-image-2-2026-04-21` models
      #   support custom sizes until their scheduled shutdown on February 10, 2027. Both
      #   edges must be multiples of 16 and at most 3840 pixels. The aspect ratio must be
      #   between 1:3 and 3:1, with 655,360 to 8,294,400 pixels in total. For GPT Image
      #   2.5, resolutions above `2560x1440` are experimental.
      #
      # @param store [Boolean]
      #   Set `store` to `true` to save this JSON edit for use with `previous_request_id`.
      #
      #   When stored edits are enabled, the API saves eligible first edits on
      #   `gpt-image-2.6-sunburst` and edits with `previous_request_id` by default. Set
      #   `store` to `false` to skip saving this edit. Request IDs in a sequence expire 30
      #   days after the first saved edit.
      #
      #   If Zero Data Retention (ZDR) applies to your organization or project, the API
      #   ignores `store` and does not save the edit.
      #
      # @param svg [OpenAI::Models::ImageEditParams::Svg, nil]
      #   Selects the author model and reasoning effort for `output_format=svg`. Supply
      #   `svg.model` when SVG model selection is enabled. Otherwise, omit this object.
      #   SVG output requires `n=1` and cannot use streaming, partial images, or output
      #   compression. Use multipart fields such as `svg[model]`.
      #
      # @param user [String]
      #   Deprecated: use `safety_identifier` instead. This parameter remains accepted for
      #   backward compatibility and is used when `safety_identifier` is omitted, null, or
      #   empty.
      #   [Learn more](https://developers.openai.com/api/docs/guides/safety-best-practices#implement-safety-identifiers).
      #
      # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [OpenAI::Models::ImagesResponse]
      #
      # @see OpenAI::Models::ImageEditParams
      def edit(params)
        raw_options = params&.[](:request_options)
        if (extra = raw_options&.[](:extra_body)).is_a?(Hash)
          upload = lambda do |part|
            OpenAI::Internal::Type::FileInput.dump(part, state: {})
          end

          body = extra.dup
          extra.each do |key, value|
            next unless ["image", "markup", "mask"].include?(key.to_s)

            body[key] = value.is_a?(Array) ? value.map(&upload) : upload.call(value)
          end

          params = params.to_h.merge(request_options: raw_options.to_h.merge(extra_body: body))
        end

        parsed, options = OpenAI::ImageEditParams.dump_request(params)
        if parsed[:stream]
          message = "Please use `#edit_stream_raw` for the streaming use case."
          raise ArgumentError.new(message)
        end

        parsed.delete(:safety_identifier) if parsed[:safety_identifier].nil?
        @client.request(
          method: :post,
          path: "images/edits",
          headers: OpenAI::Internal::Transport::RequestBodyMerge
            .merge(parsed, options&.[](:extra_body))
            .then { |effective_body|
              effective_body.is_a?(Hash) &&
                effective_body.any? { |key, value|
                  ["image", "markup", "mask"].include?(key.to_s) &&
                    [value].flatten(1).any? { |part|
                      case part
                      when OpenAI::FilePart, Pathname, StringIO, IO, String
                        true
                      else
                        false
                      end
                    }
                }
            } ? {"content-type" => "multipart/form-data"} : nil,
          body: parsed,
          model: OpenAI::ImagesResponse,
          security: {bearer_auth: true},
          options: options
        )
      end

      # See {OpenAI::Resources::Images#edit} for non-streaming counterpart.
      #
      # Creates an edited or extended image given one or more source images and a
      # prompt. This endpoint supports GPT Image models.
      #
      # `String`, `StringIO`, and pathless `IO` inputs are sent with generic upload
      # metadata. Use `OpenAI::FilePart` when you need to override the filename or
      # content type.
      #
      # @overload edit_stream_raw(prompt:, background: nil, complexity: nil, encrypted_edit_state: nil, frame_count: nil, frame_duration_ms: nil, image: nil, images: nil, input_fidelity: nil, markup: nil, mask: nil, model: nil, moderation: nil, n: nil, output_compression: nil, output_format: nil, partial_images: nil, previous_request_id: nil, quality: nil, response_format: nil, safety_identifier: nil, size: nil, store: nil, svg: nil, user: nil, request_options: {})
      #
      # @param prompt [String]
      #   A text description of the desired image(s). The maximum length is 32000
      #   characters for the GPT image models.
      #
      # @param background [Symbol, OpenAI::Models::ImageEditParams::Background, nil]
      #   Allows to set transparency for the background of the generated image(s). Must be
      #   one of `transparent`, `opaque`, or `auto` (default value). When `auto` is used,
      #   the model will automatically determine the best background for the image.
      #
      #   `gpt-image-2.5-sunburst` and `gpt-image-2.5-flare`, including their `2026-09-08`
      #   snapshots, support `opaque` and `transparent` backgrounds. Transparent
      #   backgrounds are available for supported GPT Image models. For `gpt-image-2` and
      #   `gpt-image-2-2026-04-21`, this support is in preview. When using `transparent`,
      #   set the output format to `png` or `webp`.
      #
      # @param complexity [Symbol, OpenAI::Models::ImageEditParams::Complexity, nil]
      #   Computation spent planning the image, independently of rendering quality. Uses
      #   the image model's configured default when omitted. For SVG output, controls the
      #   reference image, independently of the SVG author's reasoning.
      #
      # @param encrypted_edit_state [String]
      #   To help preserve details, send the latest image and its edit state unchanged.
      #   Put that image first.
      #
      # @param frame_count [Integer, nil]
      #   Number of frames for GIF output. Accepts integers from 2 through 16. Defaults to
      #   9 when omitted. Only supported with output_format=gif. The requested size must
      #   satisfy the selected model's GIF size limits. GIF output does not support
      #   streaming, partial images, masks, or custom output compression. Requires access
      #   to the GIF preview for the selected model.
      #
      # @param frame_duration_ms [Integer, nil]
      #   Requested delay per GIF frame, in milliseconds. Defaults to 200 when omitted.
      #   GIF output rounds to the nearest 10 ms and caps the encoded delay at 655,350 ms
      #   per frame. Only supported with output_format=gif.
      #
      # @param image [Pathname, StringIO, IO, String, OpenAI::FilePart, Array<Pathname, StringIO, IO, String, OpenAI::FilePart>]
      #   Supply up to 16 input images. Each must be a PNG, WebP, or JPEG file smaller
      #   than 50 MB.
      #
      #   `String`, `StringIO`, and pathless `IO` inputs are sent with generic upload
      #   metadata. Use `OpenAI::FilePart` when you need to override the filename or
      #   content type.
      #
      # @param images [Array<OpenAI::Models::ImageEditReference>]
      #   The images to edit. This field is required unless you continue a stored edit
      #   with `previous_request_id`. For a standard edit, you can provide up to 16 images
      #   as URLs, base64 data URLs, or file IDs.
      #
      # @param input_fidelity [Symbol, OpenAI::Models::ImageEditParams::InputFidelity, nil]
      #   Legacy control for matching the style and features of input images. Omit this
      #   parameter for GPT Image 2 and later.
      #
      # @param markup [Pathname, StringIO, IO, String, OpenAI::FilePart]
      #   A transparent PNG overlaid on the first image to guide the edit. Must match that
      #   image's dimensions after orientation and contain transparent pixels. Supported
      #   by GPT Image 2.5 and 2.6. Cannot be combined with `mask`.
      #
      #   `String`, `StringIO`, and pathless `IO` inputs are sent with generic upload
      #   metadata. Use `OpenAI::FilePart` when you need to override the filename or
      #   content type.
      #
      # @param mask [Pathname, StringIO, IO, String, OpenAI::FilePart]
      #   An additional image whose fully transparent areas (e.g. where alpha is zero)
      #   indicate where `image` should be edited. If there are multiple images provided,
      #   the mask will be applied on the first image. Must be a valid PNG file, less than
      #   4MB, and have the same dimensions as `image`.
      #
      #   `String`, `StringIO`, and pathless `IO` inputs are sent with generic upload
      #   metadata. Use `OpenAI::FilePart` when you need to override the filename or
      #   content type.
      #
      # @param model [String, Symbol, OpenAI::Models::ImageModel, nil]
      #   Use `gpt-image-2.6-flare` for quick iterations or `gpt-image-2.6-sunburst` for
      #   fine detail. Specify the model explicitly.
      #
      # @param moderation [Symbol, OpenAI::Models::ImageEditParams::Moderation]
      #   Controls content filtering for GPT Image edits. Use `auto` for standard
      #   filtering or `low` for less restrictive filtering.
      #
      # @param n [Integer, nil]
      #   The number of images to generate. Must be between 1 and 10.
      #
      # @param output_compression [Integer, nil]
      #   The compression level (0-100%) for the generated images. This parameter is only
      #   supported for the GPT image models with the `webp` or `jpeg` output formats, and
      #   defaults to 100.
      #
      # @param output_format [Symbol, OpenAI::Models::ImageEditParams::OutputFormat, nil]
      #   The format in which the generated images are returned. This parameter is only
      #   supported for the GPT image models. The default value is `png`. SVG output
      #   requires a supported image model and project access.
      #
      # @param partial_images [Integer, nil]
      #   The number of partial images to generate. This parameter is used for streaming
      #   responses that return partial images. Value must be between 0 and 3. When set to
      #   0, the response will be a single image sent in one streaming event.
      #
      #   Note that the final image may be sent before the full number of partial images
      #   are generated if the full image is generated more quickly.
      #
      # @param previous_request_id [String]
      #   To continue a stored edit in the same project, use the value of its
      #   `x-request-id` response header. Send a new `prompt` in a JSON request. Omit
      #   `images` to reuse the stored images. Your organization must have access to
      #   stored edits. If Zero Data Retention (ZDR) applies to your organization or
      #   project, the API ignores `previous_request_id` and requires `images`.
      #
      # @param quality [Symbol, OpenAI::Models::ImageEditParams::Quality, nil]
      #   Output quality defaults to `auto`. Choose `low`, `medium`, or `high`. GPT Image
      #   2.6 and 2.5 Sunburst and Flare also support `xhigh` and `max`.
      #
      # @param response_format [Symbol, OpenAI::Models::ImageEditParams::ResponseFormat, nil]
      #   Legacy response format parameter for retired image models. Unsupported for GPT
      #   image models, which always return base64-encoded images.
      #
      # @param safety_identifier [String, nil]
      #   A stable identifier for an end user in your organization, used for safety
      #   monitoring and abuse detection. Hash a username or email address to avoid
      #   sending identifying information. A non-empty value takes precedence over the
      #   deprecated `user` parameter. If omitted, null, or empty, the API uses `user`
      #   when available.
      #   [Learn more](https://developers.openai.com/api/docs/guides/safety-best-practices#implement-safety-identifiers).
      #
      # @param size [String, Symbol, OpenAI::Models::ImageEditParams::Size, nil]
      #   Use `auto` (default) or a standard size such as `1024x1024`, `1536x1024` or
      #   `1024x1536`. Sunburst and Flare also support custom `WIDTHxHEIGHT` sizes such as
      #   `1536x864`. The deprecated `gpt-image-2` and `gpt-image-2-2026-04-21` models
      #   support custom sizes until their scheduled shutdown on February 10, 2027. Both
      #   edges must be multiples of 16 and at most 3840 pixels. The aspect ratio must be
      #   between 1:3 and 3:1, with 655,360 to 8,294,400 pixels in total. For GPT Image
      #   2.5, resolutions above `2560x1440` are experimental.
      #
      # @param store [Boolean]
      #   Set `store` to `true` to save this JSON edit for use with `previous_request_id`.
      #
      #   When stored edits are enabled, the API saves eligible first edits on
      #   `gpt-image-2.6-sunburst` and edits with `previous_request_id` by default. Set
      #   `store` to `false` to skip saving this edit. Request IDs in a sequence expire 30
      #   days after the first saved edit.
      #
      #   If Zero Data Retention (ZDR) applies to your organization or project, the API
      #   ignores `store` and does not save the edit.
      #
      # @param svg [OpenAI::Models::ImageEditParams::Svg, nil]
      #   Selects the author model and reasoning effort for `output_format=svg`. Supply
      #   `svg.model` when SVG model selection is enabled. Otherwise, omit this object.
      #   SVG output requires `n=1` and cannot use streaming, partial images, or output
      #   compression. Use multipart fields such as `svg[model]`.
      #
      # @param user [String]
      #   Deprecated: use `safety_identifier` instead. This parameter remains accepted for
      #   backward compatibility and is used when `safety_identifier` is omitted, null, or
      #   empty.
      #   [Learn more](https://developers.openai.com/api/docs/guides/safety-best-practices#implement-safety-identifiers).
      #
      # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [OpenAI::Internal::Stream<OpenAI::Models::ImageEditPartialImageEvent, OpenAI::Models::ImageEditCompletedEvent>]
      #
      # @see OpenAI::Models::ImageEditParams
      def edit_stream_raw(params)
        raw_options = params&.[](:request_options)
        if (extra = raw_options&.[](:extra_body)).is_a?(Hash)
          upload = lambda do |part|
            OpenAI::Internal::Type::FileInput.dump(part, state: {})
          end

          body = extra.dup
          extra.each do |key, value|
            next unless ["image", "markup", "mask"].include?(key.to_s)

            body[key] = value.is_a?(Array) ? value.map(&upload) : upload.call(value)
          end

          params = params.to_h.merge(request_options: raw_options.to_h.merge(extra_body: body))
        end

        parsed, options = OpenAI::ImageEditParams.dump_request(params)
        unless parsed.fetch(:stream, true)
          message = "Please use `#edit` for the non-streaming use case."
          raise ArgumentError.new(message)
        end

        parsed.store(:stream, true)
        parsed.delete(:safety_identifier) if parsed[:safety_identifier].nil?
        @client.request(
          method: :post,
          path: "images/edits",
          headers: OpenAI::Internal::Transport::RequestBodyMerge
            .merge(parsed, options&.[](:extra_body))
            .then { |effective_body|
              effective_body.is_a?(Hash) &&
                effective_body.any? { |key, value|
                  ["image", "markup", "mask"].include?(key.to_s) &&
                    [value].flatten(1).any? { |part|
                      case part
                      when OpenAI::FilePart, Pathname, StringIO, IO, String
                        true
                      else
                        false
                      end
                    }
                }
            } ? {"content-type" => "multipart/form-data"}.merge(
            {"accept" => "text/event-stream", "accept-encoding" => "identity"}
          ) : {"accept" => "text/event-stream", "accept-encoding" => "identity"},
          body: parsed,
          stream: OpenAI::Internal::Stream,
          model: OpenAI::ImageEditStreamEvent,
          security: {bearer_auth: true},
          options: options
        )
      end

      # See {OpenAI::Resources::Images#generate_stream_raw} for streaming counterpart.
      #
      # Creates an image given a prompt using a GPT Image model.
      # [Learn more](https://developers.openai.com/api/docs/guides/images-vision).
      #
      # @overload generate(prompt:, background: nil, complexity: nil, frame_count: nil, frame_duration_ms: nil, model: nil, moderation: nil, n: nil, output_compression: nil, output_format: nil, partial_images: nil, quality: nil, response_format: nil, safety_identifier: nil, size: nil, style: nil, svg: nil, user: nil, request_options: {})
      #
      # @param prompt [String]
      #   A text description of the desired image(s). The maximum length is 32000
      #   characters.
      #
      # @param background [Symbol, OpenAI::Models::ImageGenerateParams::Background, nil]
      #   Allows to set transparency for the background of the generated image(s). Must be
      #   one of `transparent`, `opaque`, or `auto` (default value). When `auto` is used,
      #   the model will automatically determine the best background for the image.
      #
      #   `gpt-image-2.5-sunburst` and `gpt-image-2.5-flare`, including their `2026-09-08`
      #   snapshots, support `opaque` and `transparent` backgrounds. Transparent
      #   backgrounds are available for supported GPT Image models. For `gpt-image-2` and
      #   `gpt-image-2-2026-04-21`, this support is in preview. When using `transparent`,
      #   set the output format to `png` or `webp`.
      #
      # @param complexity [Symbol, OpenAI::Models::ImageGenerateParams::Complexity, nil]
      #   Computation spent planning the image, independently of rendering quality. Uses
      #   the image model's configured default when omitted. For SVG output, controls the
      #   reference image, independently of the SVG author's reasoning.
      #
      # @param frame_count [Integer, nil]
      #   Number of frames for GIF output. Accepts integers from 2 through 16. Defaults to
      #   9 when omitted. Only supported with output_format=gif. The requested size must
      #   satisfy the selected model's GIF size limits. GIF output does not support
      #   streaming, partial images, masks, or custom output compression. Requires access
      #   to the GIF preview for the selected model.
      #
      # @param frame_duration_ms [Integer, nil]
      #   Requested delay per GIF frame, in milliseconds. Defaults to 200 when omitted.
      #   GIF output rounds to the nearest 10 ms and caps the encoded delay at 655,350 ms
      #   per frame. Only supported with output_format=gif.
      #
      # @param model [String, Symbol, OpenAI::Models::ImageModel, nil]
      #   Use `gpt-image-2.6-flare` for quick iterations or `gpt-image-2.6-sunburst` for
      #   fine detail. Specify the model explicitly.
      #
      # @param moderation [Symbol, OpenAI::Models::ImageGenerateParams::Moderation, nil]
      #   Control the content-moderation level for images generated by the GPT image
      #   models. Must be either `low` for less restrictive filtering or `auto` (default
      #   value).
      #
      # @param n [Integer, nil]
      #   The number of images to generate. Must be between 1 and 10.
      #
      # @param output_compression [Integer, nil]
      #   The compression level (0-100%) for the generated images. This parameter is only
      #   supported for the GPT image models with the `webp` or `jpeg` output formats, and
      #   defaults to 100.
      #
      # @param output_format [Symbol, OpenAI::Models::ImageGenerateParams::OutputFormat, nil]
      #   The format in which the generated images are returned. This parameter is only
      #   supported for the GPT image models.
      #
      # @param partial_images [Integer, nil]
      #   The number of partial images to generate. This parameter is used for streaming
      #   responses that return partial images. Value must be between 0 and 3. When set to
      #   0, the response will be a single image sent in one streaming event.
      #
      #   Note that the final image may be sent before the full number of partial images
      #   are generated if the full image is generated more quickly.
      #
      # @param quality [Symbol, OpenAI::Models::ImageGenerateParams::Quality, nil]
      #   Output quality defaults to `auto`. Choose `low`, `medium`, or `high`. GPT Image
      #   2.6 and 2.5 Sunburst and Flare also support `xhigh` and `max`.
      #
      # @param response_format [Symbol, OpenAI::Models::ImageGenerateParams::ResponseFormat, nil]
      #   Legacy response format parameter for retired image models. Unsupported for GPT
      #   image models, which always return base64-encoded images.
      #
      # @param safety_identifier [String, nil]
      #   A stable identifier for an end user in your organization, used for safety
      #   monitoring and abuse detection. Hash a username or email address to avoid
      #   sending identifying information. A non-empty value takes precedence over the
      #   deprecated `user` parameter. If omitted, null, or empty, the API uses `user`
      #   when available.
      #   [Learn more](https://developers.openai.com/api/docs/guides/safety-best-practices#implement-safety-identifiers).
      #
      # @param size [String, Symbol, OpenAI::Models::ImageGenerateParams::Size, nil]
      #   Use `auto` (default) or a standard size such as `1024x1024`, `1536x1024` or
      #   `1024x1536`. Sunburst and Flare also support custom `WIDTHxHEIGHT` sizes such as
      #   `1536x864`. The deprecated `gpt-image-2` and `gpt-image-2-2026-04-21` models
      #   support custom sizes until their scheduled shutdown on February 10, 2027. Both
      #   edges must be multiples of 16 and at most 3840 pixels. The aspect ratio must be
      #   between 1:3 and 3:1, with 655,360 to 8,294,400 pixels in total. For GPT Image
      #   2.5, resolutions above `2560x1440` are experimental.
      #
      # @param style [Symbol, OpenAI::Models::ImageGenerateParams::Style, nil]
      #   Legacy style parameter for retired image models. Unsupported for GPT image
      #   models; describe the desired style in the prompt instead.
      #
      # @param svg [OpenAI::Models::ImageGenerateParams::Svg, nil]
      #   Selects the model and reasoning effort used to author SVG output. Requires
      #   output_format=svg and access to SVG model selection. When model selection is
      #   enabled, supply svg.model. When model selection is disabled, omit this object.
      #   The top-level model selects the image model that creates the reference image.
      #   SVG generation requires n=1 and does not support streaming, partial images,
      #   prompt_rewriter, or output_compression.
      #
      # @param user [String]
      #   Deprecated: use `safety_identifier` instead. This parameter remains accepted for
      #   backward compatibility and is used when `safety_identifier` is omitted, null, or
      #   empty.
      #   [Learn more](https://developers.openai.com/api/docs/guides/safety-best-practices#implement-safety-identifiers).
      #
      # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [OpenAI::Models::ImagesResponse]
      #
      # @see OpenAI::Models::ImageGenerateParams
      def generate(params)
        parsed, options = OpenAI::ImageGenerateParams.dump_request(params)
        if parsed[:stream]
          message = "Please use `#generate_stream_raw` for the streaming use case."
          raise ArgumentError.new(message)
        end

        @client.request(
          method: :post,
          path: "images/generations",
          body: parsed,
          model: OpenAI::ImagesResponse,
          security: {bearer_auth: true},
          options: options
        )
      end

      # See {OpenAI::Resources::Images#generate} for non-streaming counterpart.
      #
      # Creates an image given a prompt using a GPT Image model.
      # [Learn more](https://developers.openai.com/api/docs/guides/images-vision).
      #
      # @overload generate_stream_raw(prompt:, background: nil, complexity: nil, frame_count: nil, frame_duration_ms: nil, model: nil, moderation: nil, n: nil, output_compression: nil, output_format: nil, partial_images: nil, quality: nil, response_format: nil, safety_identifier: nil, size: nil, style: nil, svg: nil, user: nil, request_options: {})
      #
      # @param prompt [String]
      #   A text description of the desired image(s). The maximum length is 32000
      #   characters.
      #
      # @param background [Symbol, OpenAI::Models::ImageGenerateParams::Background, nil]
      #   Allows to set transparency for the background of the generated image(s). Must be
      #   one of `transparent`, `opaque`, or `auto` (default value). When `auto` is used,
      #   the model will automatically determine the best background for the image.
      #
      #   `gpt-image-2.5-sunburst` and `gpt-image-2.5-flare`, including their `2026-09-08`
      #   snapshots, support `opaque` and `transparent` backgrounds. Transparent
      #   backgrounds are available for supported GPT Image models. For `gpt-image-2` and
      #   `gpt-image-2-2026-04-21`, this support is in preview. When using `transparent`,
      #   set the output format to `png` or `webp`.
      #
      # @param complexity [Symbol, OpenAI::Models::ImageGenerateParams::Complexity, nil]
      #   Computation spent planning the image, independently of rendering quality. Uses
      #   the image model's configured default when omitted. For SVG output, controls the
      #   reference image, independently of the SVG author's reasoning.
      #
      # @param frame_count [Integer, nil]
      #   Number of frames for GIF output. Accepts integers from 2 through 16. Defaults to
      #   9 when omitted. Only supported with output_format=gif. The requested size must
      #   satisfy the selected model's GIF size limits. GIF output does not support
      #   streaming, partial images, masks, or custom output compression. Requires access
      #   to the GIF preview for the selected model.
      #
      # @param frame_duration_ms [Integer, nil]
      #   Requested delay per GIF frame, in milliseconds. Defaults to 200 when omitted.
      #   GIF output rounds to the nearest 10 ms and caps the encoded delay at 655,350 ms
      #   per frame. Only supported with output_format=gif.
      #
      # @param model [String, Symbol, OpenAI::Models::ImageModel, nil]
      #   Use `gpt-image-2.6-flare` for quick iterations or `gpt-image-2.6-sunburst` for
      #   fine detail. Specify the model explicitly.
      #
      # @param moderation [Symbol, OpenAI::Models::ImageGenerateParams::Moderation, nil]
      #   Control the content-moderation level for images generated by the GPT image
      #   models. Must be either `low` for less restrictive filtering or `auto` (default
      #   value).
      #
      # @param n [Integer, nil]
      #   The number of images to generate. Must be between 1 and 10.
      #
      # @param output_compression [Integer, nil]
      #   The compression level (0-100%) for the generated images. This parameter is only
      #   supported for the GPT image models with the `webp` or `jpeg` output formats, and
      #   defaults to 100.
      #
      # @param output_format [Symbol, OpenAI::Models::ImageGenerateParams::OutputFormat, nil]
      #   The format in which the generated images are returned. This parameter is only
      #   supported for the GPT image models.
      #
      # @param partial_images [Integer, nil]
      #   The number of partial images to generate. This parameter is used for streaming
      #   responses that return partial images. Value must be between 0 and 3. When set to
      #   0, the response will be a single image sent in one streaming event.
      #
      #   Note that the final image may be sent before the full number of partial images
      #   are generated if the full image is generated more quickly.
      #
      # @param quality [Symbol, OpenAI::Models::ImageGenerateParams::Quality, nil]
      #   Output quality defaults to `auto`. Choose `low`, `medium`, or `high`. GPT Image
      #   2.6 and 2.5 Sunburst and Flare also support `xhigh` and `max`.
      #
      # @param response_format [Symbol, OpenAI::Models::ImageGenerateParams::ResponseFormat, nil]
      #   Legacy response format parameter for retired image models. Unsupported for GPT
      #   image models, which always return base64-encoded images.
      #
      # @param safety_identifier [String, nil]
      #   A stable identifier for an end user in your organization, used for safety
      #   monitoring and abuse detection. Hash a username or email address to avoid
      #   sending identifying information. A non-empty value takes precedence over the
      #   deprecated `user` parameter. If omitted, null, or empty, the API uses `user`
      #   when available.
      #   [Learn more](https://developers.openai.com/api/docs/guides/safety-best-practices#implement-safety-identifiers).
      #
      # @param size [String, Symbol, OpenAI::Models::ImageGenerateParams::Size, nil]
      #   Use `auto` (default) or a standard size such as `1024x1024`, `1536x1024` or
      #   `1024x1536`. Sunburst and Flare also support custom `WIDTHxHEIGHT` sizes such as
      #   `1536x864`. The deprecated `gpt-image-2` and `gpt-image-2-2026-04-21` models
      #   support custom sizes until their scheduled shutdown on February 10, 2027. Both
      #   edges must be multiples of 16 and at most 3840 pixels. The aspect ratio must be
      #   between 1:3 and 3:1, with 655,360 to 8,294,400 pixels in total. For GPT Image
      #   2.5, resolutions above `2560x1440` are experimental.
      #
      # @param style [Symbol, OpenAI::Models::ImageGenerateParams::Style, nil]
      #   Legacy style parameter for retired image models. Unsupported for GPT image
      #   models; describe the desired style in the prompt instead.
      #
      # @param svg [OpenAI::Models::ImageGenerateParams::Svg, nil]
      #   Selects the model and reasoning effort used to author SVG output. Requires
      #   output_format=svg and access to SVG model selection. When model selection is
      #   enabled, supply svg.model. When model selection is disabled, omit this object.
      #   The top-level model selects the image model that creates the reference image.
      #   SVG generation requires n=1 and does not support streaming, partial images,
      #   prompt_rewriter, or output_compression.
      #
      # @param user [String]
      #   Deprecated: use `safety_identifier` instead. This parameter remains accepted for
      #   backward compatibility and is used when `safety_identifier` is omitted, null, or
      #   empty.
      #   [Learn more](https://developers.openai.com/api/docs/guides/safety-best-practices#implement-safety-identifiers).
      #
      # @param request_options [OpenAI::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [OpenAI::Internal::Stream<OpenAI::Models::ImageGenPartialImageEvent, OpenAI::Models::ImageGenCompletedEvent>]
      #
      # @see OpenAI::Models::ImageGenerateParams
      def generate_stream_raw(params)
        parsed, options = OpenAI::ImageGenerateParams.dump_request(params)
        unless parsed.fetch(:stream, true)
          message = "Please use `#generate` for the non-streaming use case."
          raise ArgumentError.new(message)
        end

        parsed.store(:stream, true)
        @client.request(
          method: :post,
          path: "images/generations",
          headers: {"accept" => "text/event-stream", "accept-encoding" => "identity"},
          body: parsed,
          stream: OpenAI::Internal::Stream,
          model: OpenAI::ImageGenStreamEvent,
          security: {bearer_auth: true},
          options: options
        )
      end

      # @api private
      #
      # @param client [OpenAI::Client]
      def initialize(client:)
        @client = client
      end
    end
  end
end
