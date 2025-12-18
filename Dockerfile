FROM alpine:latest

RUN apk add --update --no-cache python3 \
    && mkdir /webserver

COPY entrypoint.sh /entrypoint.sh
WORKDIR /webserver

ENTRYPOINT ["/entrypoint.sh"]
