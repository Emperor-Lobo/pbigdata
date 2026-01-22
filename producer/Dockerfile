FROM python:3.11-slim

WORKDIR /app

RUN apt-get update && apt-get install -y netcat-openbsd \
    && pip install --no-cache-dir requests kafka-python \
    && apt-get clean

COPY weather_producer.py .
COPY wait-for-kafka.sh .

RUN chmod +x wait-for-kafka.sh

CMD ["./wait-for-kafka.sh", "python", "weather_producer.py"]
