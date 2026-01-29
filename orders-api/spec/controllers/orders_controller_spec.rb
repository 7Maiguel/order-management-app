require 'rails_helper'

RSpec.describe OrdersController, type: :controller do
  before do
    allow_any_instance_of(Order).to receive(:search_customer)
    allow_any_instance_of(Order).to receive(:notify_order_creation)
  end

  describe 'GET #index' do
    let!(:order1) { Order.create!(customer_id: 1, product_name: 'Product A', quantity: 2, price: 10.0, status: 'pending') }
    let!(:order2) { Order.create!(customer_id: 1, product_name: 'Product B', quantity: 1, price: 20.0, status: 'shipped') }
    let!(:order3) { Order.create!(customer_id: 2, product_name: 'Product C', quantity: 3, price: 15.0, status: 'pending') }

    context 'without customer_id parameter' do
      it 'returns all orders' do
        get :index

        expect(response).to have_http_status(:ok)
        expect(response.content_type).to include('application/json')

        orders = JSON.parse(response.body)
        expect(orders.size).to eq(3)
        expect(orders.map { |o| o['id'] }).to include(order1.id, order2.id, order3.id)
      end
    end

    context 'with customer_id parameter' do
      it 'returns orders for the specified customer' do
        get :index, params: { customer_id: 1 }

        expect(response).to have_http_status(:ok)
        expect(response.content_type).to include('application/json')

        orders = JSON.parse(response.body)
        expect(orders.size).to eq(2)
        expect(orders.map { |o| o['id'] }).to include(order1.id, order2.id)
      end

      it 'returns empty array if no orders for customer' do
        get :index, params: { customer_id: 999 }

        expect(response).to have_http_status(:ok)
        expect(response.content_type).to include('application/json')

        orders = JSON.parse(response.body)
        expect(orders).to be_empty
      end
    end
  end

  describe 'POST #create' do
    context 'with valid parameters' do
      let(:valid_params) do
        {
          order: {
            customer_id: 1,
            product_name: 'New Product',
            quantity: 5,
            price: 25.0,
            status: 'pending'
          }
        }
      end

      it 'creates a new order' do
        post :create, params: valid_params
        
        expect(Order.count).to eq(1)
      end

      it 'renders the created order as JSON with created status' do
        post :create, params: valid_params

        expect(response).to have_http_status(:created)
        expect(response.content_type).to include('application/json')

        order = JSON.parse(response.body)
        expect(order['customer_id']).to eq(1)
        expect(order['product_name']).to eq('New Product')
        expect(order['quantity']).to eq(5)
        expect(order['price']).to eq(25.0)
        expect(order['status']).to eq('pending')
      end
    end

    context 'with invalid parameters' do
      let(:invalid_params) do
        {
          order: {
            customer_id: nil,
            product_name: '',
            status: 'invalid'
          }
        }
      end

      it 'does not create a new order' do
        post :create, params: invalid_params
        
        expect(Order.count).to eq(0)
      end

      it 'renders errors as JSON with unprocessable_entity status' do
        post :create, params: invalid_params

        expect(response).to have_http_status(:unprocessable_content)
        expect(response.content_type).to include('application/json')
      end
    end
  end
end