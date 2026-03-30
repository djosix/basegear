FROM alpine:latest

RUN apk add --no-cache \
    bash \
    openssh-client \
    git \
    openssl \
    curl \
    jq \
    yq \
    zip \
    tzdata \
    python3 \
    py3-pip
