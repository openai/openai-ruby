# frozen_string_literal: true

module OpenAI
  module Internal
    # @api private
    module VideoReplay
      MAX_AUDIO_URL_BYTES = 50 * 1024 * 1024
      MAX_FRAME_BYTES = 50 * 1024 * 1024

      def self.metadata(item, input_type, metadata_type)
        output = item.output
        if output.is_a?(String)
          raise ArgumentError, "Only hosted metadata can contain a diagnostic." unless item.execution.to_s == "server"
          validate_diagnostic!(output)
        else
          values = output.to_h.slice(*metadata_type.known_fields.keys)
          unless %i[duration_seconds height width has_audio].all? { |key| !values[key].nil? }
            raise ArgumentError, "Video metadata is incomplete."
          end

          validate_dimensions!(values)

          duration, fps = values.values_at(:duration_seconds, :source_fps)
          unless valid_time?(duration) && duration.positive?
            raise ArgumentError, "Video duration must be positive."
          end

          if fps.nil?
            raise ArgumentError, "Client video metadata requires source_fps." unless item.execution.to_s == "server"
          elsif !valid_time?(fps) || !fps.positive?
            raise ArgumentError, "Video source_fps must be positive."
          end

          output = metadata_type.new(**values)
        end

        result_input(item, input_type, output)
      end

      def self.call_input(item, input_type, execution: item.execution)
        validate_id!(item.call_id)
        source, other = case execution.to_s
        when "server"
          [item.file_id, item.video_id]
        when "client"
          [item.video_id, item.file_id]
        else
          raise ArgumentError, "Video execution must be server or client."
        end

        unless source.is_a?(String) && source.bytesize.between?(1, 64)
          raise ArgumentError, "Video source IDs must contain 1 to 64 UTF-8 bytes."
        end

        raise ArgumentError, "Video calls require exactly one source." unless other.nil?

        input_type.new(**input_fields(item, input_type), execution: execution)
      end

      def self.read_call(item, input_type)
        raise ArgumentError, "Only completed video reads can be replayed." unless item.status.to_s == "completed"

        start, finish, compression = item.start_seconds, item.end_seconds, item.compression
        unless valid_time?(start) && valid_time?(finish) && start < finish
          raise ArgumentError, "Video reads require a finite interval with 0 <= start_seconds < end_seconds."
        end

        unless compression.nil? || (valid_time?(compression) && compression <= 1)
          raise ArgumentError, "Video compression must be between 0 and 1."
        end

        modalities = item.modalities
        unless modalities.is_a?(Array) && modalities.length.between?(1, 2)
          raise ArgumentError, "Video reads require audio, frames or both."
        end

        kinds = modalities.map(&:to_s)
        unless kinds.uniq == kinds && (kinds - %w[audio frames]).empty?
          raise ArgumentError, "Video modalities must be audio or frames without duplicates."
        end

        if kinds.include?("frames") && item.frames.nil?
          raise ArgumentError, "Frame reads require frame options."
        end

        validate_frame_options!(item.frames) unless item.frames.nil?
        # Completed replay requires a mode, even when the output omits it.
        execution = item.execution || (item.file_id.nil? ? :client : :server)
        call_input(item, input_type, execution: execution)
      end

      def self.validate_dimensions!(fields)
        return if fields.values_at(:width, :height).all? { |n| n.is_a?(Integer) && n.between?(1, 4_294_967_295) }

        raise ArgumentError, "Video dimensions must be positive 32-bit integers."
      end

      def self.validate_frame_options!(frames)
        fps, size, crop = frames.to_h.values_at(:fps, :size, :crop)
        raise ArgumentError, "Video frame rate must be positive." unless valid_time?(fps) && fps.positive?

        validate_dimensions!(size.to_h) unless size.nil?
        return if crop.nil?

        fields = crop.to_h
        validate_dimensions!(fields)
        offsets = [fields[:x], fields.fetch(:y_) { fields[:y] }]
        return if offsets.all? { |n| n.is_a?(Integer) && n.between?(0, 4_294_967_295) }

        raise ArgumentError, "Video crop offsets must be nonnegative 32-bit integers."
      end

      def self.read(item, input_type, media_type)
        raise ArgumentError, "Only completed video results can be replayed." unless item.status.to_s == "completed"
        unless %w[client server].include?(item.execution.to_s)
          raise ArgumentError, "Video execution must be server or client."
        end

        output = item.output
        if output.is_a?(String)
          validate_diagnostic!(output)
        else
          media = output.to_h.slice(:audio, :frames, :prompt_cache_breakpoint)
          if (breakpoint = media[:prompt_cache_breakpoint])
            media[:prompt_cache_breakpoint] = media_type::PromptCacheBreakpoint.new(
              **breakpoint.to_h.slice(:mode, :ttl)
            )
          end

          audio, frames = media.values_at(:audio, :frames)
          if output.nil? || (item.execution.to_s == "server" && !audio && !frames&.any?)
            raise ArgumentError, "Video result has no replayable media."
          end

          if audio
            formats = item.execution.to_s == "server" ? %w[audio/pcm] : %w[
              audio/wav
              audio/wave
              audio/x-wav
              audio/mp4
              audio/m4a
              audio/x-m4a
            ]
            values = audio.to_h.slice(:start_seconds, :audio_url)
            url = values[:audio_url]
            unless valid_time?(values[:start_seconds]) &&
                url.is_a?(String) &&
                url.bytesize <= MAX_AUDIO_URL_BYTES &&
                inline_url?(url, formats)
              raise ArgumentError, "Video audio requires the original inline data URL and a nonnegative start time."
            end

            media[:audio] = media_type::Audio.new(**values)
          end

          if frames
            raise ArgumentError, "A video result allows at most 16,384 frames." if frames.length > 16_384

            previous = nil
            media[:frames] = frames.map do |frame|
              values = frame.to_h.slice(:timestamp_seconds, :image_url)
              timestamp = values[:timestamp_seconds]
              unless valid_time?(timestamp) && (previous.nil? || timestamp > previous)
                raise ArgumentError, "Video frame timestamps must be nonnegative and strictly increasing."
              end

              unless inline_url?(values[:image_url], %w[image/jpeg image/png])
                raise ArgumentError, "Video frames require the original inline data URL."
              end

              previous = timestamp
              media_type::Frame.new(**values)
            end
          end

          output = media_type.new(**media)
        end

        result_input(item, input_type, output)
      end

      def self.result_input(item, input_type, output)
        validate_id!(item.call_id)
        input_type.new(**input_fields(item, input_type), output: output)
      end

      def self.input_fields(item, input_type)
        fields = item.to_h.slice(*input_type.known_fields.keys)
        if (agent = fields[:agent])
          fields[:agent] = input_type::Agent.new(**agent.to_h.slice(:agent_name))
        end

        fields
      end

      def self.validate_id!(id)
        return if id.is_a?(String) && id.length.between?(1, 64)

        raise ArgumentError, "Video call IDs must contain 1 to 64 characters."
      end

      def self.validate_diagnostic!(text)
        raise ArgumentError, "Video diagnostics require 1 to 2,000 characters." unless text.length.between?(1, 2000)
      end

      def self.inline_url?(url, formats)
        return false unless url.is_a?(String)

        header, _, data = url.partition(",")
        # Video results allow parameters before and after the base64 marker.
        mime = header[/\A[[:space:]]*data:([^;,]+)(?:;[^;,=]+=[^;,]*)*;(?i:base64)(?:;[^;,=]+=[^;,]*)*\z/, 1]
        return false unless formats.include?(mime)

        # Count non-alphabet bytes instead of building a regexp backtracking
        # stack proportional to the entire encoded frame or audio payload.
        data = data.ascii_only? ? data.delete(" \t\r\n\f\v") : data.gsub(/[[:space:]]/, "")
        return false if data.empty? || !(data.bytesize % 4).zero?

        padding = data.end_with?("==") ? 2 : (data.end_with?("=") ? 1 : 0)
        return false unless data.count("^A-Za-z0-9+/") == padding

        # Measure frames and PCM16 samples without decoding their payloads.
        decoded_bytes = (data.bytesize / 4 * 3) - padding
        return decoded_bytes <= MAX_FRAME_BYTES if mime.start_with?("image/")

        mime != "audio/pcm" || decoded_bytes.even?
      end

      def self.valid_time?(value)
        value.is_a?(Numeric) && value.real? && value.finite? && value >= 0
      end

      private_class_method(
        :inline_url?,
        :result_input,
        :input_fields,
        :validate_dimensions!,
        :validate_frame_options!,
        :validate_id!,
        :validate_diagnostic!,
        :valid_time?
      )
    end
  end

  module Models
    module Responses
      class ResponseVideoMetadataCall < OpenAI::Internal::Type::BaseModel
        # @return [OpenAI::Models::Responses::ResponseVideoMetadataCallInput] The call to replay before its tool result.
        def to_input_item
          OpenAI::Internal::VideoReplay.call_input(self, ResponseVideoMetadataCallInput)
        end
      end

      class ResponseVideoReadCall < OpenAI::Internal::Type::BaseModel
        # @return [OpenAI::Models::Responses::ResponseVideoReadCallInput] The call to replay before its tool result.
        def to_input_item
          OpenAI::Internal::VideoReplay.read_call(self, ResponseVideoReadCallInput)
        end
      end

      class ResponseVideoMetadataCallOutput < OpenAI::Internal::Type::BaseModel
        # @return [OpenAI::Models::Responses::ResponseVideoMetadataCallOutputInput] The result to replay after its matching call.
        def to_input_item
          OpenAI::Internal::VideoReplay.metadata(self, ResponseVideoMetadataCallOutputInput, ResponseVideoMetadataInput)
        end
      end

      class ResponseVideoReadCallOutput < OpenAI::Internal::Type::BaseModel
        # @return [OpenAI::Models::Responses::ResponseVideoReadCallOutputInput] The result to replay after its matching call.
        def to_input_item
          OpenAI::Internal::VideoReplay.read(self, ResponseVideoReadCallOutputInput, ResponseVideoMediaInput)
        end
      end
    end

    module Beta
      class BetaResponseVideoMetadataCall < OpenAI::Internal::Type::BaseModel
        # @return [OpenAI::Models::Beta::BetaResponseVideoMetadataCallInput] The call to replay before its tool result.
        def to_input_item
          OpenAI::Internal::VideoReplay.call_input(self, BetaResponseVideoMetadataCallInput)
        end
      end

      class BetaResponseVideoReadCall < OpenAI::Internal::Type::BaseModel
        # @return [OpenAI::Models::Beta::BetaResponseVideoReadCallInput] The call to replay before its tool result.
        def to_input_item
          OpenAI::Internal::VideoReplay.read_call(self, BetaResponseVideoReadCallInput)
        end
      end

      class BetaResponseVideoMetadataCallOutput < OpenAI::Internal::Type::BaseModel
        # @return [OpenAI::Models::Beta::BetaResponseVideoMetadataCallOutputInput] The result to replay after its matching call.
        def to_input_item
          OpenAI::Internal::VideoReplay.metadata(
            self,
            BetaResponseVideoMetadataCallOutputInput,
            BetaResponseVideoMetadataInput
          )
        end
      end

      class BetaResponseVideoReadCallOutput < OpenAI::Internal::Type::BaseModel
        # @return [OpenAI::Models::Beta::BetaResponseVideoReadCallOutputInput] The result to replay after its matching call.
        def to_input_item
          OpenAI::Internal::VideoReplay.read(self, BetaResponseVideoReadCallOutputInput, BetaResponseVideoMediaInput)
        end
      end
    end
  end
end
