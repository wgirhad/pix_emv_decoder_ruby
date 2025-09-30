# PixEmvDecoderRuby

[![Gem Version](https://badge.fury.io/rb/pix_emv_decoder_ruby.svg)](https://rubygems.org/gems/pix_emv_decoder_ruby)

A simple Ruby library for decoding **PIX EMV QR Codes** (both static and dynamic).
It parses the `copia e cola` string into a Ruby hash with meaningful keys like merchant name, PIX key, transaction amount, etc.

---

## Installation

Add this line to your application's Gemfile:

```ruby
gem "pix_emv_decoder_ruby"
```

And then execute:

```bash
bundle install
```

Or install it yourself:

```bash
gem install pix_emv_decoder_ruby
```

---

## Usage

Require the gem:

```ruby
require "pix_emv_decoder_ruby"
```

Decode a PIX EMV payload:

```ruby
payload = "00020126550014br.gov.bcb.pix0117wgirhad@gmail.com0212awesome test5204000053039865406420.695802BR5914Willian Girhad6009Sao Paulo622805247aec6590a492461a8bb140fe630445CE"

decoded = PixEmvDecoderRuby.decode(payload)

puts decoded
# {
#   payload_format_indicator: "01",
#   merchant_account_information: {
#     globally_unique_identifier: "br.gov.bcb.pix",
#     chave_pix: "wgirhad@gmail.com",
#     informacoes_adicionais: "awesome test"
#   },
#   merchant_category_code: "0000",
#   transaction_currency: :brl,
#   transaction_amount: BigDecimal("420.69"),
#   country_code: "BR",
#   merchant_name: "Willian Girhad",
#   merchant_city: "Sao Paulo",
#   additional_data_field_template: {
#     reference_label: "7aec6590a492461a8bb140fe"
#   },
#   crc: "45CE"
# }
```

### Dynamic QR Code Example

```ruby
payload = "00020126660014br.gov.bcb.pix2544coolbank.net/pix/v1/7aec6590a492461a8bb140fe5204000053039865802BR5903PIX6009Sao Paulo62070503***63041D24"

decoded = PixEmvDecoderRuby.decode(payload)

puts decoded
# {
#   payload_format_indicator: "01",
#   merchant_account_information: {
#     globally_unique_identifier: "br.gov.bcb.pix",
#     url: "coolbank.net/pix/v1/7aec6590a492461a8bb140fe"
#   },
#   merchant_category_code: "0000",
#   transaction_currency: :brl,
#   country_code: "BR",
#   merchant_name: "PIX",
#   merchant_city: "Sao Paulo",
#   additional_data_field_template: {
#     reference_label: "***"
#   },
#   crc: "1D24"
# }
```

---

## Features

- ✅ Supports **Static** and **Dynamic** PIX QR Codes
- ✅ Returns a clean, Ruby-style hash
- ✅ Parses `transaction_amount` as `BigDecimal` when available
- ✅ Provides merchant info, PIX key/URL, CRC, and more

---

## Development

Clone the repository and run the tests:

```bash
git clone https://github.com/wgirhad/pix_emv_decoder_ruby.git
cd pix_emv_decoder_ruby
bundle install
bundle exec rspec
```

---

## Contributing

Bug reports and pull requests are welcome on [GitHub](https://github.com/wgirhad/pix_emv_decoder_ruby).
This project is intended to be a safe, welcoming space for collaboration.

---

## License

The gem is available as open source under the terms of the [MIT License](LICENSE).
