# frozen_string_literal: true

module PixEmvDecoderRuby
  module Types
    class TransactionAmount < Decimal
      def key
        :transaction_amount
      end

      def self.key_code
        '54'
      end
    end

    register TransactionAmount
  end
end
