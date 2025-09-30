# frozen_string_literal: true

require_relative 'types/type'
require_relative 'types/string'
require_relative 'types/hash'
require_relative 'types/decimal'

module PixEmvDecoderRuby
  module Types
    module_function

    def fetch(key)
      types.fetch(key, Types::String)
    end

    def register(type)
      types[type.key_code] = type
    end

    def types
      @types ||= {}
    end
  end
end
