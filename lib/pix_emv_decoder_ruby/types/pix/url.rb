# frozen_string_literal: true

require_relative '../string'

module PixEmvDecoderRuby
  module Types
    module Pix
      class Url < Types::String
        def key
          :url
        end

        def self.key_code
          'pix25'
        end
      end
    end

    register Pix::Url
  end
end
