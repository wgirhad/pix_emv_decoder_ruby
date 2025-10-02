# frozen_string_literal: true

require_relative '../string'

module PixEmvDecoderRuby
  module Types
    module Pix
      class InformacoesAdicionais < Types::String
        def key
          :informacoes_adicionais
        end

        def self.key_code
          'pix02'
        end
      end
    end

    register Pix::InformacoesAdicionais
  end
end
