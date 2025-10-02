# frozen_string_literal: true

require_relative '../string'

module PixEmvDecoderRuby
  module Types
    module Pix
      class ChavePix < Types::String
        def key
          :chave_pix
        end

        def self.key_code
          'pix01'
        end
      end
    end

    register Pix::ChavePix
  end
end
