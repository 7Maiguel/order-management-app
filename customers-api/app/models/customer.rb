class Customer < ApplicationRecord
  attribute :orders_count, :integer, default: 0

  validates :customer_name, :address, presence: true
end
