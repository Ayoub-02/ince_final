FROM debian:bullseye

# Install Redis server
RUN apt-get update && apt-get install -y redis-server && rm -rf /var/lib/apt/lists/*

RUN echo "bind 0.0.0.0" >> /etc/redis/redis.conf && \
    echo "maxmemory 256mb" >> /etc/redis/redis.conf && \
    echo "maxmemory-policy allkeys-lru" >> /etc/redis/redis.conf && \
    sed -i "s|daemonize yes|daemonize no|g" /etc/redis/redis.conf

CMD ["redis-server", "/etc/redis/redis.conf", "--protected-mode", "no"]
