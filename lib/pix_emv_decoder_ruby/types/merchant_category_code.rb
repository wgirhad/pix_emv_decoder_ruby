# frozen_string_literal: true

module PixEmvDecoderRuby
  module Types
    class MerchantCategoryCode < String
      def key
        :merchant_category_code
      end

      def self.key_code
        '52'
      end
    end

    register MerchantCategoryCode
  end
end
