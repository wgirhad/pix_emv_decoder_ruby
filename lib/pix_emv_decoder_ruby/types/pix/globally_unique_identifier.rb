# frozen_string_literal: true

require_relative '../string'

module PixEmvDecoderRuby
  module Types
    module Pix
      class GloballyUniqueIdentifier < Types::String
        def key
          :globally_unique_identifier
        end

        def self.key_code
          'pix00'
        end
      end
    end

    register Pix::GloballyUniqueIdentifier
  end
end
