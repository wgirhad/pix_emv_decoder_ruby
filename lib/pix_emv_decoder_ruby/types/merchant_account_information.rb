# frozen_string_literal: true

module PixEmvDecoderRuby
  module Types
    class MerchantAccountInformation < Hash
      def key
        :merchant_account_information
      end

      def value
        @value ||= PixEmvDecoderRuby.decode(@raw_value, base:)
      end

      def self.key_code
        '26'
      end

      private

      def base
        case @raw_value
        when /^0014br.gov.bcb.pix/i then 'pix'
        else @raw_key
        end
      end
    end

    register MerchantAccountInformation
  end
end
