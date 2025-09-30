# frozen_string_literal: true

module PixEmvDecoderRuby
  module Types
    class PointOfInitialMethod < String
      def key
        :point_of_initial_method
      end

      def self.key_code
        '01'
      end
    end

    register PointOfInitialMethod
  end
end
