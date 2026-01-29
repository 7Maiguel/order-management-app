require 'rails_helper'

RSpec.describe OrderPublisher do
  let(:order) { double('order', id: 456, customer_id: 123) }
  let(:connection) { double('connection') }
  let(:channel) { double('channel') }
  let(:queue) { double('queue', name: 'orders') }
  let(:exchange) { double('exchange') }

  before do
    $rabbitmq_connection = connection
    allow(connection).to receive(:create_channel).and_return(channel)
    allow(channel).to receive(:queue).with('orders', durable: false).and_return(queue)
    allow(channel).to receive(:default_exchange).and_return(exchange)
    allow(channel).to receive(:close)
  end

  describe '#publish' do
    context 'when publishing succeeds' do
      before do
        allow(exchange).to receive(:publish)
      end

      it 'creates a channel' do
        expect(connection).to receive(:create_channel)
        OrderPublisher.publish(order)
      end

      it 'declares the queue' do
        expect(channel).to receive(:queue).with('orders', durable: false)
        OrderPublisher.publish(order)
      end

      it 'publishes the message to the exchange' do
        expect(exchange).to receive(:publish).with('{"customer_id":123}', routing_key: 'orders')
        OrderPublisher.publish(order)
      end

      it 'closes the channel' do
        expect(channel).to receive(:close)
        OrderPublisher.publish(order)
      end
    end

    context 'when an error occurs' do
      let(:error) { StandardError.new('RabbitMQ error') }

      before do
        allow(channel).to receive(:queue).and_raise(error)
        allow(Rails.logger).to receive(:error)
      end

      it 'logs the error' do
        expect(Rails.logger).to receive(:error).with("Failed to publish order 456 to RabbitMQ: RabbitMQ error")
        OrderPublisher.publish(order)
      end

      it 'does not re-raise the error' do
        expect { OrderPublisher.publish(order) }.not_to raise_error
      end
    end
  end
end