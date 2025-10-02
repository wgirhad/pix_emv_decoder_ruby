# frozen_string_literal: true

Gem::Specification.new do |s|
  s.name        = 'pix_emv_decoder_ruby'
  s.version     = '0.0.1'
  s.summary     = 'Decodes pix emv strings'
  s.description = 'Enables decoding emv strings from pix (copia e cola)'
  s.authors     = ['Willian Girhad']
  s.email       = 'wgirhad@gmail.com'
  s.license     = 'MIT'
  s.homepage    =
    'https://rubygems.org/gems/pix_emv_decoder_ruby'
  s.required_ruby_version = '>= 3.1.0'
  s.files = Dir[
    'lib/**/*',
    'README*', 'LICENSE*', 'CHANGELOG*'
  ]
  s.require_paths = ['lib']
  s.metadata['rubygems_mfa_required'] = 'true'
end
