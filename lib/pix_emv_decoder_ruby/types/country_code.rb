# frozen_string_literal: true

module PixEmvDecoderRuby
  module Types
    class CountryCode < String
      def key
        :country_code
      end

      def self.key_code
        '58'
      end
    end

    register CountryCode
  end
end
