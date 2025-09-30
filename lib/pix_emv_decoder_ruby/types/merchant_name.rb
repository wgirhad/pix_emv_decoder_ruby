# frozen_string_literal: true

module PixEmvDecoderRuby
  module Types
    class MerchantName < String
      def key
        :merchant_name
      end

      def self.key_code
        '59'
      end
    end

    register MerchantName
  end
end
