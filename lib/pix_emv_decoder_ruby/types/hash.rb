# frozen_string_literal: true

module PixEmvDecoderRuby
  module Types
    class Hash < Type
      def value
        @value ||= PixEmvDecoderRuby.decode(@raw_value, base: @raw_key)
      end
    end
  end
end
