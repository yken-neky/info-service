FROM golang:1.24.2-alpine AS builder

# ENV http_proxy="http://172.28.117.128:3128"
# ENV https_proxy="http://172.28.117.128:3128"

WORKDIR /

COPY . .

RUN go build -o info-service
################################### Deploy ###########################################
FROM alpine:3.19

WORKDIR /opt/

COPY --from=builder /info-service /opt/

RUN chmod +x /opt/info-service

ENV GIN_MODE=release \
    CONFIG_FILE=/opt/config/config.json

EXPOSE 8080

CMD /opt/info-service --config=$CONFIG_FILE
