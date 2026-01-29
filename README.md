# Order Management App

This repository contains two microservices built with Ruby on Rails: **Orders API** and **Customers API**. They use PostgreSQL for data storage and RabbitMQ for message queuing.

![order management app](orders_management_app.png)

## Prerequisites

- Ruby 4.0.0
- Rails ~> 8.1.2
- PostgreSQL
- RabbitMQ

### Installing Prerequisites

1. **Ruby**: Install Ruby 4.0.0 using [rbenv](https://github.com/rbenv/rbenv) or [rvm](https://rvm.io/).
2. **Rails**: Install Rails with `gem install rails -v 8.1.2`.
3. **PostgreSQL**: Install PostgreSQL on your system (or use the [Docker image](https://hub.docker.com/_/postgres)). 
4. **RabbitMQ**: Install RabbitMQ on your system (or use the [Docker image](https://hub.docker.com/_/rabbitmq/)).

## Installation and Setup

1. Navigate to the microservice directory:
   ```bash
   cd orders-api  # or cd customers-api
   ```

2. Run the setup script (installs dependencies and prepares the database):
   ```bash
   ./bin/setup
   ```
   This script performs:
   - `bundle install` (if not already done)
   - `rails db:prepare` (creates and migrates the database)

## Database Migration

The setup script handles database preparation. If you need to run migrations manually:

```bash
cd <microservice-directory>
rails db:create
rails db:migrate
```

## Running the Server

For each microservice, start the server:

```bash
cd <microservice-directory>
rails server
```

- Default port: 3000
- To run on a different port: `rails server -p 3001`

Ensure PostgreSQL and RabbitMQ are running before starting the servers.

## Running Background Workers

The Customers API includes a background worker that processes order events from RabbitMQ to keep customer order data synchronized.

To run `order_event_worker.rb`:

```bash
cd customers-api
WORKERS=OrderEventWorker rake sneakers:run
```

This worker should be started after the Customers API server is running and RabbitMQ is available. It listens for messages on the 'orders' queue and triggers order synchronization for customers when order events occur, ensuring data consistency across microservices.

## Running Tests

Both microservices use RSpec for testing. To run tests:

```bash
cd <microservice-directory>
rspec
```

## Docker Support

Each microservice includes a Dockerfile for containerized deployment.

To build and run a microservice with Docker:

```bash
cd <microservice-directory>
docker build -t <microservice-name> .
docker run -p 3000:3000 <microservice-name>
```

Note: You may need to configure database and RabbitMQ connections for Docker environments (e.g., using environment variables or Docker Compose).