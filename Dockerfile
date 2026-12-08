FROM ubuntu:latest

ARG ARCH=x86_64-unknown-linux-gnu
ARG VERSION=latest

WORKDIR /app

RUN apt-get update && apt-get install -y wget

RUN cd /app && \
    if [ "${VERSION}" = "latest" ]; then \
        URL=https://github.com/pferreir/esmart-mqtt/releases/latest/download/esmart_mqtt-${ARCH}.tar.gz; \
    else \
        URL=https://github.com/pferreir/esmart-mqtt/releases/download/${VERSION}/esmart_mqtt-${ARCH}.tar.gz; \
    fi && \
    wget "${URL}" && \
    tar zxvf esmart_mqtt-${ARCH}.tar.gz && \
    chmod +x esmart_mqtt && \
    rm *.tar.gz

CMD ["/app/esmart_mqtt"]

