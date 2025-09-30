# frozen_string_literal: true

module PixEmvDecoderRuby
  module Types
    class Type
      def initialize(raw_key, raw_value)
        @raw_key = raw_key
        @raw_value = raw_value
      end

      def key
        @raw_key
      end

      def value
        @raw_value
      end
    end
  end
end
