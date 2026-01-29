require 'rails_helper'

RSpec.describe Order, type: :model do
  let(:valid_attributes) do
    {
      customer_id: 1,
      product_name: 'Test Product',
      quantity: 2,
      price: 10.0,
      status: 'pending'
    }
  end

  describe 'validations' do
    it 'is valid with valid attributes' do
      order = Order.new(valid_attributes)
      expect(order).to be_valid
    end

    it 'is invalid without customer_id' do
      order = Order.new(valid_attributes.except(:customer_id))
      expect(order).not_to be_valid
      expect(order.errors[:customer_id]).to include("can't be blank")
    end

    it 'is invalid without product_name' do
      order = Order.new(valid_attributes.except(:product_name))
      expect(order).not_to be_valid
      expect(order.errors[:product_name]).to include("can't be blank")
    end

    it 'is invalid without quantity' do
      order = Order.new(valid_attributes.except(:quantity))
      expect(order).not_to be_valid
      expect(order.errors[:quantity]).to include("can't be blank")
    end

    it 'is invalid without price' do
      order = Order.new(valid_attributes.except(:price))
      expect(order).not_to be_valid
      expect(order.errors[:price]).to include("can't be blank")
    end

    it 'is invalid without status' do
      order = Order.new(valid_attributes.except(:status))
      expect(order).not_to be_valid
      expect(order.errors[:status]).to include("can't be blank")
    end

    it 'is invalid with non-integer quantity' do
      order = Order.new(valid_attributes.merge(quantity: 1.5))
      expect(order).not_to be_valid
      expect(order.errors[:quantity]).to include('must be an integer')
    end

    it 'is invalid with quantity less than or equal to 0' do
      order = Order.new(valid_attributes.merge(quantity: 0))
      expect(order).not_to be_valid
      expect(order.errors[:quantity]).to include('must be greater than 0')

      order = Order.new(valid_attributes.merge(quantity: -1))
      expect(order).not_to be_valid
      expect(order.errors[:quantity]).to include('must be greater than 0')
    end

    it 'is invalid with price less than or equal to 0' do
      order = Order.new(valid_attributes.merge(price: 0))
      expect(order).not_to be_valid
      expect(order.errors[:price]).to include('must be greater than 0')

      order = Order.new(valid_attributes.merge(price: -1.0))
      expect(order).not_to be_valid
      expect(order.errors[:price]).to include('must be greater than 0')
    end
  end

  describe 'callbacks' do
    let(:customer_service) { instance_double('CustomerService') }
    let(:customer_details) { { customer_name: 'John Doe', address: '321 St' } }

    before do
      allow(CustomerService).to receive(:new).with(1).and_return(customer_service)
      allow(customer_service).to receive(:fetch_customer_details).and_return(customer_details)
      allow(OrderPublisher).to receive(:publish)
    end

    describe '#search_customer' do
      it 'sets customer_details before saving' do
        order = Order.new(valid_attributes)
        order.save

        expect(order.customer_details).to eq(customer_details)
      end
    end

    describe '#notify_order_creation' do
      it 'publishes the order after saving' do
        order = Order.new(valid_attributes)
        order.save

        expect(OrderPublisher).to have_received(:publish).with(order)
      end
    end
  end

  describe 'attr_accessor' do
    it 'allows setting and getting customer_details' do
      order = Order.new
      details = { name: 'Jane Doe' }
      order.customer_details = details
      expect(order.customer_details).to eq(details)
    end
  end
end