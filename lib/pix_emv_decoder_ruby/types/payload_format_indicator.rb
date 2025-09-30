# frozen_string_literal: true

module PixEmvDecoderRuby
  module Types
    class PayloadFormatIndicator < String
      def key
        :payload_format_indicator
      end

      def self.key_code
        '00'
      end
    end

    register PayloadFormatIndicator
  end
end
