# frozen_string_literal: true

module PixEmvDecoderRuby
  class Decoder
    def decode(emv, base: '')
      result = {}
      pointer = 0

      while true
        pointer, key, value = pick_next(pointer, emv, base)

        break if key.nil?

        result[key] = value
      end

      result
    end

    private

    def pick_next(pointer, emv, base)
      rest = emv[pointer..]

      return nil if rest.empty?

      key = rest[0...2]
      length = rest[2...4].to_i
      rest = rest[4...]
      value = rest[0...length]
      pointer = pointer + length + 4
      type_key = "#{base}#{key}"

      result = Types.fetch(type_key).new(type_key, value)

      [pointer, result.key, result.value]
    end
  end
end
