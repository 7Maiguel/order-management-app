require 'bunny'

connection_string = ENV['RABBITMQ_URL'] || 
                    "amqp://#{ENV['RABBITMQ_USER']}:#{ENV['RABBITMQ_PASSWORD']}@#{ENV['RABBITMQ_HOST']}:5672"

$rabbitmq_connection = Bunny.new(connection_string)
$rabbitmq_connection.start