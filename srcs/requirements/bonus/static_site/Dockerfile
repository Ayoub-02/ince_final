FROM debian:bullseye

RUN apt-get update && apt-get install -y python3 && rm -rf /var/lib/apt/lists/*

WORKDIR /var/www/static_site

COPY conf/index.html /var/www/static_site/

EXPOSE 3000

CMD ["python3", "-m", "http.server", "3000"]
