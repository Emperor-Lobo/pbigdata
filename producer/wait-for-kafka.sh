#!/bin/sh

echo "Waiting for Kafka to be ready..."

while ! nc -z kafka 9092; do
  echo "Kafka not ready yet..."
  sleep 2
done

echo "Kafka is ready!"
exec "$@"
