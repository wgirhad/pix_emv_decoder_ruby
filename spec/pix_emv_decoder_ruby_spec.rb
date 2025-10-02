# frozen_string_literal: true

RSpec.describe PixEmvDecoderRuby do
  describe '#decode' do
    subject(:result) { described_class.decode(payload) }

    context 'when emv represents a static payment' do
      let(:payload) do
        '00020126550014br.gov.bcb.pix0117wgirhad@gmail.com0212awesome test5204000053039865406420.695802BR5914Willian Girhad6009Sao Paulo622805247aec6590a492461a8bb140fe630445CE'
      end
      let(:expected_response) do
        {
          payload_format_indicator: '01',
          merchant_account_information: {
            globally_unique_identifier: 'br.gov.bcb.pix',
            chave_pix: 'wgirhad@gmail.com',
            informacoes_adicionais: 'awesome test'
          },
          merchant_category_code: '0000',
          transaction_currency: :brl,
          transaction_amount: BigDecimal('420.69'),
          country_code: 'BR',
          merchant_name: 'Willian Girhad',
          merchant_city: 'Sao Paulo',
          additional_data_field_template: {
            reference_label: '7aec6590a492461a8bb140fe'
          },
          crc: '45CE'
        }
      end

      it 'decodes properly as expected' do
        expect(result).to eq(expected_response)
      end
    end

    context 'when emv represents a dynamic payment' do
      let(:payload) do
        '00020126660014br.gov.bcb.pix2544coolbank.net/pix/v1/7aec6590a492461a8bb140fe5204000053039865802BR5903PIX6009Sao Paulo62070503***63041D24'
      end
      let(:expected_response) do
        {
          payload_format_indicator: '01',
          merchant_account_information: {
            globally_unique_identifier: 'br.gov.bcb.pix',
            url: 'coolbank.net/pix/v1/7aec6590a492461a8bb140fe'
          },
          merchant_category_code: '0000',
          transaction_currency: :brl,
          country_code: 'BR',
          merchant_name: 'PIX',
          merchant_city: 'Sao Paulo',
          additional_data_field_template: {
            reference_label: '***'
          },
          crc: '1D24'
        }
      end

      it 'decodes properly as expected' do
        expect(result).to eq(expected_response)
      end
    end
  end
end
