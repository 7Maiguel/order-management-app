class CustomersController < ApplicationController
  def show
    @customer = Customer.find_by(id: params[:id])
    if @customer
      render json: @customer
    else
      render json: { error: 'Customer not found' }, status: :not_found
    end
  end
end
