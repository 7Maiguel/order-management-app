require 'rails_helper'

RSpec.describe CustomerService do
  let(:customer_id) { 123 }
  let(:service) { CustomerService.new(customer_id) }

  describe '#fetch_customer_details' do
    context 'when the request is successful' do
      let(:response_body) { '{"customer_name": "John Doe"}' }
      let(:response) { double('response', success?: true, body: response_body, status: 200) }

      before do
        allow(Faraday).to receive(:get).and_return(response)
      end

      it 'returns the parsed JSON' do
        expect(service.fetch_customer_details).to eq({ 'customer_name' => 'John Doe' })
      end
    end

    context 'when the request fails' do
      let(:response) { double('response', success?: false, body: 'Not Found', status: 404) }

      before do
        allow(Faraday).to receive(:get).and_return(response)
      end

      it 'raises an error with status and body' do
        expect { service.fetch_customer_details }.to raise_error("Error fetching customer: HTTP 404 - Not Found")
      end
    end

    context 'when Faraday raises an error' do
      let(:error) { Faraday::Error.new('Connection failed') }

      before do
        allow(Faraday).to receive(:get).and_raise(error)
        allow(Rails.logger).to receive(:error)
      end

      it 'logs the error and re-raises it' do
        expect(Rails.logger).to receive(:error).with("Error fetching customers: Connection failed")
        expect { service.fetch_customer_details }.to raise_error(error)
      end
    end
  end
end