require 'rails_helper'

RSpec.describe Customer, type: :model do
  describe 'validations' do
    it 'is valid with valid attributes' do
      customer = Customer.new(customer_name: 'John Doe', address: '123 Main St')
      expect(customer).to be_valid
    end

    it 'is invalid without customer_name' do
      customer = Customer.new(address: '123 Main St')
      expect(customer).not_to be_valid
      expect(customer.errors[:customer_name]).to include("can't be blank")
    end

    it 'is invalid without address' do
      customer = Customer.new(customer_name: 'John Doe')
      expect(customer).not_to be_valid
      expect(customer.errors[:address]).to include("can't be blank")
    end

    it 'is invalid without both customer_name and address' do
      customer = Customer.new
      expect(customer).not_to be_valid
      expect(customer.errors[:customer_name]).to include("can't be blank")
      expect(customer.errors[:address]).to include("can't be blank")
    end
  end

  describe 'attributes' do
    it 'has a default orders_count of 0' do
      customer = Customer.new(customer_name: 'John Doe', address: '123 Main St')
      expect(customer.orders_count).to eq(0)
    end

    it 'allows setting orders_count' do
      customer = Customer.new(customer_name: 'John Doe', address: '123 Main St', orders_count: 5)
      expect(customer.orders_count).to eq(5)
    end
  end

  describe 'creation' do
    it 'can be created with valid attributes' do
      customer = Customer.create!(customer_name: 'Jane Doe', address: '456 Elm St')
      expect(customer.persisted?).to be true
      expect(customer.customer_name).to eq('Jane Doe')
      expect(customer.address).to eq('456 Elm St')
      expect(customer.orders_count).to eq(0)
    end
  end
end