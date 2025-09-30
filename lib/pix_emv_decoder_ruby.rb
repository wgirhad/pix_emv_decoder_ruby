# frozen_string_literal: true

require_relative 'pix_emv_decoder_ruby/types'
require_relative 'pix_emv_decoder_ruby/decoder'

Dir.glob("#{__dir__}/pix_emv_decoder_ruby/types/**/*.rb").each do |file|
  require file
end

module PixEmvDecoderRuby
  module_function

  def decode(...)
    Decoder.new.decode(...)
  end
end
