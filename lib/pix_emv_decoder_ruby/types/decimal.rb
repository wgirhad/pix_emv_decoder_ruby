# frozen_string_literal: true

require 'bigdecimal'

module PixEmvDecoderRuby
  module Types
    class Decimal < Type
      def value
        @value ||= BigDecimal(@raw_value)
      end
    end
  end
end
