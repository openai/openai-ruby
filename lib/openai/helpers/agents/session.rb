# frozen_string_literal: true

module OpenAI
  module Models
    module Beta
      class AgentSession
        # Read the explicit selection without replacing the hash and strings
        # returned by [] and to_h.
        # @return [OpenAI::Models::Beta::AgentSessionAccessPrograms, nil]
        def access_programs
          programs = self[:access_programs]
          return programs if programs.is_a?(AgentSessionAccessPrograms)
          return unless programs.is_a?(Hash)
          return unless programs[:cyber].is_a?(String) || programs[:cyber].is_a?(Symbol)

          OpenAI::Internal::Type::Converter.coerce(AgentSessionAccessPrograms, programs)
        end
      end
    end
  end
end
