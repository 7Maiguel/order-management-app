# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

# Seed customers
customers_data = [
  { customer_name: "John Doe", address: "123 Main St, Anytown, USA", orders_count: 0 },
  { customer_name: "Jane Smith", address: "456 Oak Ave, Somewhere, USA", orders_count: 0},
  { customer_name: "Bob Johnson", address: "789 Pine Rd, Elsewhere, USA", orders_count: 0},
  { customer_name: "Alice Brown", address: "321 Elm St, Nowhere, USA", orders_count: 0},
  { customer_name: "Charlie Wilson", address: "654 Maple Dr, Anywhere, USA", orders_count: 0 }
]

customers_data.each do |customer_attrs|
  Customer.find_or_create_by!(customer_name: customer_attrs[:customer_name]) do |customer|
    customer.address = customer_attrs[:address]
    customer.orders_count = customer_attrs[:orders_count]
  end
end