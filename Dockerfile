FROM alpine:latest

RUN apk add --no-cache \
    openssh-client \
    git \
    openssl \
    curl \
    jq \
    zip \
    tzdata \
    python3 \
    py3-pip
