# frozen_string_literal: true

module BenchmarkHTTPRequest
  def self.consume(socket)
    remaining = nil
    while (line = socket.gets) && line != "\r\n"
      next unless line.match?(/\Acontent-length:/i)
      return false if remaining

      digits = line[/\Acontent-length:[ \t]*(\d+)[ \t]*\r\n\z/i, 1]
      return false unless digits
      remaining = Integer(digits, 10)
    end

    return false unless line && remaining

    # A loopback peer controls the declared size. Reuse a small buffer even for large requests.
    buffer = String.new
    while remaining.positive?
      return false unless socket.read([remaining, 16 * 1024].min, buffer)
      remaining -= buffer.bytesize
    end

    true
  end
end
