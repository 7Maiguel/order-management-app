class CustomerService
  def initialize(customer_id)
    @customer = Customer.find_by(id: customer_id)
  end

  def sync_orders
    if @customer
      @customer.update(orders_count: @customer.orders_count + 1)
    end
  end
end