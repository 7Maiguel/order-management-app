class OrdersController < ApplicationController
  def index
    if params[:customer_id]
      @orders = Order.where(customer_id: params[:customer_id])
    else
      @orders = Order.all
    end
    render json: @orders
  end

  def create
    @order = Order.new(order_params)
    if @order.save
      render json: @order, is_create_action: true, status: :created
    else
      render json: @order.errors, status: :unprocessable_entity
    end
  end

  private

  def order_params
    params.require(:order).permit(:customer_id, :product_name, :quantity, :price, :status)
  end
end
