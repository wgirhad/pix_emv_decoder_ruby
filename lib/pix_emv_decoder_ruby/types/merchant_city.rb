# frozen_string_literal: true

module PixEmvDecoderRuby
  module Types
    class MerchantCity < String
      def key
        :merchant_city
      end

      def self.key_code
        '60'
      end
    end

    register MerchantCity
  end
end
