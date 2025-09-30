# frozen_string_literal: true

module PixEmvDecoderRuby
  module Types
    class Crc < String
      def key
        :crc
      end

      def self.key_code
        '63'
      end
    end

    register Crc
  end
end
