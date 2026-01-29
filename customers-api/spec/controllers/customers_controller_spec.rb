require 'rails_helper'

RSpec.describe CustomersController, type: :controller do
  describe 'GET #show' do
    let!(:customer) { Customer.create!(customer_name: 'John Doe', address: '123 Main St', orders_count: 5) }

    context 'when customer exists' do
      it 'renders the customer as JSON' do
        get :show, params: { id: customer.id }
        
        expect(JSON.parse(response.body)["customer_name"]).to eq('John Doe')
        expect(JSON.parse(response.body)["address"]).to eq('123 Main St')

        expect(response).to have_http_status(:ok)
        expect(response.content_type).to include('application/json')
      end
    end

    context 'when customer does not exist' do
      it 'returns not found status' do
        get :show, params: { id: 999 }

        expect(response).to have_http_status(:not_found)
      end
    end
  end
end