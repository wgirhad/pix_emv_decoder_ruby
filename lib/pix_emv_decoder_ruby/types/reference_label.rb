# frozen_string_literal: true

module PixEmvDecoderRuby
  module Types
    class ReferenceLabel < String
      def key
        :reference_label
      end

      def self.key_code
        '6205'
      end
    end

    register ReferenceLabel
  end
end
