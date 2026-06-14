FROM alpine:3.16

RUN apk update && apk add --no-cache wget tar

WORKDIR /app

RUN wget https://github.com/portainer/portainer/releases/download/2.18.4/portainer-2.18.4-linux-amd64.tar.gz

RUN tar -xvf portainer-2.18.4-linux-amd64.tar.gz && rm portainer-2.18.4-linux-amd64.tar.gz

CMD ["/app/portainer/portainer"]
