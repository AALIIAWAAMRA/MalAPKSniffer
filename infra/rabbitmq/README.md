# RabbitMQ

The runtime queue topology is declared programmatically by `libs/common/common/messaging/rabbit.py`.

- Exchange: `malapksniffer.events` (topic)
- Dead-letter exchange: `malapksniffer.dlx`
- Dead-letter queue: `malapksniffer.deadletter`

Each consumer queue is declared durable and configured with DLX routing.
