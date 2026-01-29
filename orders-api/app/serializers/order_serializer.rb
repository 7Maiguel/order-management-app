class OrderSerializer < ActiveModel::Serializer
  attributes :id, :customer_id, :price, :product_name, :quantity, :status
  
  attribute :customer_details, if: -> { instance_options[:is_create_action] }
end
