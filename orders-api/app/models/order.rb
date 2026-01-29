class Order < ApplicationRecord
  attr_accessor :customer_details

  before_save :search_customer
  after_save :notify_order_creation

  validates :customer_id, :product_name, :quantity, :price, :status, presence: true
  validates :quantity, numericality: { only_integer: true, greater_than: 0 }
  validates :price, numericality: { greater_than: 0 }

  private

  def search_customer
    customer_details = CustomerService.new(self.customer_id).fetch_customer_details
    self.customer_details = customer_details
  end

  def notify_order_creation
    OrderPublisher.publish(self)
  end
end