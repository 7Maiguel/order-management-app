require 'rails_helper'

RSpec.describe CustomerService do
  let(:customer_id) { 1 }
  let(:customer) { double('Customer', orders_count: 5, update: true) }

  describe '#initialize' do
    context 'when customer exists' do
      before do
        allow(Customer).to receive(:find_by).with(id: customer_id).and_return(customer)
      end

      it 'sets @customer to the found customer' do
        service = CustomerService.new(customer_id)
        expect(service.instance_variable_get(:@customer)).to eq(customer)
      end
    end

    context 'when customer does not exist' do
      before do
        allow(Customer).to receive(:find_by).with(id: customer_id).and_return(nil)
      end

      it 'sets @customer to nil' do
        service = CustomerService.new(customer_id)
        expect(service.instance_variable_get(:@customer)).to be_nil
      end
    end
  end

  describe '#sync_orders' do
    context 'when customer exists' do
      before do
        allow(Customer).to receive(:find_by).with(id: customer_id).and_return(customer)
      end

      it 'increments orders_count by 1' do
        service = CustomerService.new(customer_id)
        expect(customer).to receive(:update).with(orders_count: 6)
        service.sync_orders
      end
    end

    context 'when customer does not exist' do
      before do
        allow(Customer).to receive(:find_by).with(id: customer_id).and_return(nil)
      end

      it 'does nothing' do
        service = CustomerService.new(customer_id)
        expect(customer).not_to receive(:update)
        service.sync_orders
      end
    end
  end
end