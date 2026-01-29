class OrderPublisher
  def self.publish(order)
    channel = $rabbitmq_connection.create_channel

    queue = channel.queue("orders", durable: false)

    channel.default_exchange.publish({customer_id: order.customer_id}.to_json, routing_key: queue.name)
    channel.close

  rescue StandardError => e
    Rails.logger.error("Failed to publish order #{order.id} to RabbitMQ: #{e.message}")
  end
end