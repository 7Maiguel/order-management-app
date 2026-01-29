class OrderEventWorker
  include Sneakers::Worker
  from_queue :orders, durable: false

  def work(msg)
    begin
      event = JSON.parse(msg)
      CustomerService.new(event["customer_id"]).sync_orders
      ack!

    rescue JSON::ParserError => e
      Rails.logger.error "Sneakers: Invalid JSON received - #{e.message}"
      reject!
    
    rescue StandardError => e
      Rails.logger.error "Sneakers Error: #{e.message}"
      requeue!
    end
  end
end