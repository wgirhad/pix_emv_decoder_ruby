# frozen_string_literal: true

module PixEmvDecoderRuby
  module Types
    class AdditionalDataFieldTemplate < Hash
      def key
        :additional_data_field_template
      end

      def self.key_code
        '62'
      end
    end

    register AdditionalDataFieldTemplate
  end
end
