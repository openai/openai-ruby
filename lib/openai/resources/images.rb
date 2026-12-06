# frozen_string_literal: true

module OpenAI
  module Resources
    # Given a prompt and/or an input image, the model will generate a new image.
    class Images
      # @deprecated
      #
      # This endpoint is retired and no longer available. Use the image edits endpoint
      # with a GPT Image model and a prompt to create a variation of an image. The
      # request and response schemas below describe the legacy contract.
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
      # @overload edit(image:, prompt:, background: nil, complexity: nil, frame_count: nil, frame_duration_ms: nil, input_fidelity: nil, markup: nil, mask: nil, model: nil, moderation: nil, n: nil, output_compression: nil, output_format: nil, partial_images: nil, quality: nil, response_format: nil, safety_identifier: nil, size: nil, svg: nil, user: nil, request_options: {})
      #
      # @param image [Pathname, StringIO, IO, String, OpenAI::FilePart, Array<Pathname, StringIO, IO, String, OpenAI::FilePart>]
      #   The image(s) to edit. Must be a supported image file or an array of images.
      #
      #   For the GPT image models (`gpt-image-1-mini`, `gpt-image-1.5`, `gpt-image-2`,
      #   `gpt-image-2-2026-04-21`, `gpt-image-2.5-sunburst`,
      #   `gpt-image-2.5-sunburst-2026-09-08`, `gpt-image-2.5-flare`, and
      #   `gpt-image-2.5-flare-2026-09-08`), each image should be a `png`, `webp`, or
      #   `jpg` file less than 50MB. You can provide up to 16 images.
      #   `chatgpt-image-latest` follows the same input constraints as GPT image models.
      #
      #   `String`, `StringIO`, and pathless `IO` inputs are sent with generic upload
      #   metadata. Use `OpenAI::FilePart` when you need to override the filename or
      #   content type.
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
      # @param input_fidelity [Symbol, OpenAI::Models::ImageEditParams::InputFidelity, nil]
      #   Control how much effort the model will exert to match the style and features,
      #   especially facial features, of input images. Supports `high` and `low` on
      #   `gpt-image-1.5`; `gpt-image-1-mini` supports only `low`. For `gpt-image-2`, omit
      #   this parameter. Defaults to `low` on supported models.
      #
      # @param markup [Pathname, StringIO, IO, String, OpenAI::FilePart]
      #   A transparent PNG overlaid on the first image to guide the edit. Must match that
      #   image's dimensions after orientation and contain transparent pixels. Supports
      #   GPT Image 2.5. Cannot be combined with mask.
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
      #   The GPT image model to use for image editing (`gpt-image-1-mini`,
      #   `gpt-image-1.5`, `gpt-image-2`, `gpt-image-2-2026-04-21`,
      #   `gpt-image-2.5-sunburst`, `gpt-image-2.5-sunburst-2026-09-08`,
      #   `gpt-image-2.5-flare`, `gpt-image-2.5-flare-2026-09-08`,
      #   `gpt-image-2.6-sunburst`, `gpt-image-2.6-flare`, or `chatgpt-image-latest`).
      #
      #   `gpt-image-1` was shut down on October 23, 2026. Use `gpt-image-2.5-sunburst` or
      #   `gpt-image-2.5-flare` instead.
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
      # @param quality [Symbol, OpenAI::Models::ImageEditParams::Quality, nil]
      #   The quality of the image that will be generated for GPT image models. The GPT
      #   image models support `low`, `medium`, and `high`. `gpt-image-2.5-sunburst` and
      #   `gpt-image-2.5-flare`, including their `2026-09-08` snapshots, also support
      #   `xhigh` and `max`. Defaults to `auto`.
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
      #   The size of the generated images. Defaults to `auto`. For `gpt-image-2`,
      #   `gpt-image-2-2026-04-21`, `gpt-image-2.5-sunburst`,
      #   `gpt-image-2.5-sunburst-2026-09-08`, `gpt-image-2.5-flare`, and
      #   `gpt-image-2.5-flare-2026-09-08`, arbitrary resolutions are supported as
      #   `WIDTHxHEIGHT` strings, for example `1536x864`. Width and height must both be
      #   divisible by 16 and the requested aspect ratio must be between 1:3 and 3:1.
      #   Resolutions above `2560x1440` are experimental, and the maximum supported
      #   resolution is `3840x2160`. The requested size must also satisfy the model's
      #   current pixel and edge limits. The standard sizes `1024x1024`, `1536x1024`, and
      #   `1024x1536` are supported by the GPT image models; `auto` is supported for
      #   models that allow automatic sizing.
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
        parsed, options = OpenAI::ImageEditParams.dump_request(params)
        if parsed[:stream]
          message = "Please use `#edit_stream_raw` for the streaming use case."
          raise ArgumentError.new(message)
        end

        parsed.delete(:safety_identifier) if parsed[:safety_identifier].nil?
        @client.request(
          method: :post,
          path: "images/edits",
          headers: {"content-type" => "multipart/form-data"},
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
      # @overload edit_stream_raw(image:, prompt:, background: nil, complexity: nil, frame_count: nil, frame_duration_ms: nil, input_fidelity: nil, markup: nil, mask: nil, model: nil, moderation: nil, n: nil, output_compression: nil, output_format: nil, partial_images: nil, quality: nil, response_format: nil, safety_identifier: nil, size: nil, svg: nil, user: nil, request_options: {})
      #
      # @param image [Pathname, StringIO, IO, String, OpenAI::FilePart, Array<Pathname, StringIO, IO, String, OpenAI::FilePart>]
      #   The image(s) to edit. Must be a supported image file or an array of images.
      #
      #   For the GPT image models (`gpt-image-1-mini`, `gpt-image-1.5`, `gpt-image-2`,
      #   `gpt-image-2-2026-04-21`, `gpt-image-2.5-sunburst`,
      #   `gpt-image-2.5-sunburst-2026-09-08`, `gpt-image-2.5-flare`, and
      #   `gpt-image-2.5-flare-2026-09-08`), each image should be a `png`, `webp`, or
      #   `jpg` file less than 50MB. You can provide up to 16 images.
      #   `chatgpt-image-latest` follows the same input constraints as GPT image models.
      #
      #   `String`, `StringIO`, and pathless `IO` inputs are sent with generic upload
      #   metadata. Use `OpenAI::FilePart` when you need to override the filename or
      #   content type.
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
      # @param input_fidelity [Symbol, OpenAI::Models::ImageEditParams::InputFidelity, nil]
      #   Control how much effort the model will exert to match the style and features,
      #   especially facial features, of input images. Supports `high` and `low` on
      #   `gpt-image-1.5`; `gpt-image-1-mini` supports only `low`. For `gpt-image-2`, omit
      #   this parameter. Defaults to `low` on supported models.
      #
      # @param markup [Pathname, StringIO, IO, String, OpenAI::FilePart]
      #   A transparent PNG overlaid on the first image to guide the edit. Must match that
      #   image's dimensions after orientation and contain transparent pixels. Supports
      #   GPT Image 2.5. Cannot be combined with mask.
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
      #   The GPT image model to use for image editing (`gpt-image-1-mini`,
      #   `gpt-image-1.5`, `gpt-image-2`, `gpt-image-2-2026-04-21`,
      #   `gpt-image-2.5-sunburst`, `gpt-image-2.5-sunburst-2026-09-08`,
      #   `gpt-image-2.5-flare`, `gpt-image-2.5-flare-2026-09-08`,
      #   `gpt-image-2.6-sunburst`, `gpt-image-2.6-flare`, or `chatgpt-image-latest`).
      #
      #   `gpt-image-1` was shut down on October 23, 2026. Use `gpt-image-2.5-sunburst` or
      #   `gpt-image-2.5-flare` instead.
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
      # @param quality [Symbol, OpenAI::Models::ImageEditParams::Quality, nil]
      #   The quality of the image that will be generated for GPT image models. The GPT
      #   image models support `low`, `medium`, and `high`. `gpt-image-2.5-sunburst` and
      #   `gpt-image-2.5-flare`, including their `2026-09-08` snapshots, also support
      #   `xhigh` and `max`. Defaults to `auto`.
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
      #   The size of the generated images. Defaults to `auto`. For `gpt-image-2`,
      #   `gpt-image-2-2026-04-21`, `gpt-image-2.5-sunburst`,
      #   `gpt-image-2.5-sunburst-2026-09-08`, `gpt-image-2.5-flare`, and
      #   `gpt-image-2.5-flare-2026-09-08`, arbitrary resolutions are supported as
      #   `WIDTHxHEIGHT` strings, for example `1536x864`. Width and height must both be
      #   divisible by 16 and the requested aspect ratio must be between 1:3 and 3:1.
      #   Resolutions above `2560x1440` are experimental, and the maximum supported
      #   resolution is `3840x2160`. The requested size must also satisfy the model's
      #   current pixel and edge limits. The standard sizes `1024x1024`, `1536x1024`, and
      #   `1024x1536` are supported by the GPT image models; `auto` is supported for
      #   models that allow automatic sizing.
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
          headers: {
            "content-type" => "multipart/form-data",
            "accept" => "text/event-stream",
            "accept-encoding" => "identity"
          },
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
      #   The GPT image model to use for image generation. Specify a model explicitly.
      #   Supported models include `gpt-image-1-mini`, `gpt-image-1.5`, `gpt-image-2`,
      #   `gpt-image-2-2026-04-21`, `gpt-image-2.5-sunburst`,
      #   `gpt-image-2.5-sunburst-2026-09-08`, `gpt-image-2.5-flare`,
      #   `gpt-image-2.5-flare-2026-09-08`, `gpt-image-2.6-sunburst`,
      #   `gpt-image-2.6-flare`, and `chatgpt-image-latest`.
      #
      #   `gpt-image-1` was shut down on October 23, 2026. Use `gpt-image-2.5-sunburst` or
      #   `gpt-image-2.5-flare` instead.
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
      #   The quality of the image that will be generated.
      #
      #   - `auto` (default value) will automatically select the best quality for the
      #     given model.
      #   - `high`, `medium` and `low` are supported for the GPT image models.
      #   - `gpt-image-2.5-sunburst` and `gpt-image-2.5-flare`, including their
      #     `2026-09-08` snapshots, also support `xhigh` and `max`.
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
      #   The size of the generated images. For `gpt-image-2`, `gpt-image-2-2026-04-21`,
      #   `gpt-image-2.5-sunburst`, `gpt-image-2.5-sunburst-2026-09-08`,
      #   `gpt-image-2.5-flare`, and `gpt-image-2.5-flare-2026-09-08`, arbitrary
      #   resolutions are supported as `WIDTHxHEIGHT` strings, for example `1536x864`.
      #   Width and height must both be divisible by 16 and the requested aspect ratio
      #   must be between 1:3 and 3:1. Resolutions above `2560x1440` are experimental, and
      #   the maximum supported resolution is `3840x2160`. The requested size must also
      #   satisfy the model's current pixel and edge limits. The standard sizes
      #   `1024x1024`, `1536x1024`, and `1024x1536` are supported by the GPT image models;
      #   `auto` is supported for models that allow automatic sizing.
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
      #   The GPT image model to use for image generation. Specify a model explicitly.
      #   Supported models include `gpt-image-1-mini`, `gpt-image-1.5`, `gpt-image-2`,
      #   `gpt-image-2-2026-04-21`, `gpt-image-2.5-sunburst`,
      #   `gpt-image-2.5-sunburst-2026-09-08`, `gpt-image-2.5-flare`,
      #   `gpt-image-2.5-flare-2026-09-08`, `gpt-image-2.6-sunburst`,
      #   `gpt-image-2.6-flare`, and `chatgpt-image-latest`.
      #
      #   `gpt-image-1` was shut down on October 23, 2026. Use `gpt-image-2.5-sunburst` or
      #   `gpt-image-2.5-flare` instead.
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
      #   The quality of the image that will be generated.
      #
      #   - `auto` (default value) will automatically select the best quality for the
      #     given model.
      #   - `high`, `medium` and `low` are supported for the GPT image models.
      #   - `gpt-image-2.5-sunburst` and `gpt-image-2.5-flare`, including their
      #     `2026-09-08` snapshots, also support `xhigh` and `max`.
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
      #   The size of the generated images. For `gpt-image-2`, `gpt-image-2-2026-04-21`,
      #   `gpt-image-2.5-sunburst`, `gpt-image-2.5-sunburst-2026-09-08`,
      #   `gpt-image-2.5-flare`, and `gpt-image-2.5-flare-2026-09-08`, arbitrary
      #   resolutions are supported as `WIDTHxHEIGHT` strings, for example `1536x864`.
      #   Width and height must both be divisible by 16 and the requested aspect ratio
      #   must be between 1:3 and 3:1. Resolutions above `2560x1440` are experimental, and
      #   the maximum supported resolution is `3840x2160`. The requested size must also
      #   satisfy the model's current pixel and edge limits. The standard sizes
      #   `1024x1024`, `1536x1024`, and `1024x1536` are supported by the GPT image models;
      #   `auto` is supported for models that allow automatic sizing.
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
