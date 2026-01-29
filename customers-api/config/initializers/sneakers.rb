require 'sneakers'

connection_string = ENV['RABBITMQ_URL'] || 
                    "amqp://#{ENV['RABBITMQ_USER']}:#{ENV['RABBITMQ_PASSWORD']}@#{ENV['RABBITMQ_HOST']}:5672"

Sneakers.configure(connection: Bunny.new(connection_string))