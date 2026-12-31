# syntax=docker/dockerfile:1

FROM docker.io/library/alpine:3.22
ARG TARGETARCH
ARG KUBECTL_VERSION
ARG PSQL_VERSION
ARG GH_VERSION
ARG CURL_VERSION
ARG JQ_VERSION
ARG OPENSSL_VERSION
USER root
RUN \
    apk add --no-cache \
        ca-certificates \
        curl=="${CURL_VERSION}" \
        jq=="${JQ_VERSION}" \
        openssl=="${OPENSSL_VERSION}" \
        postgresql17-client=="${PSQL_VERSION}" \
    && curl -fsSL -o /tmp/kubectl "https://dl.k8s.io/release/v${KUBECTL_VERSION}/bin/linux/${TARGETARCH}/kubectl" \
    && curl -fsSL -o /tmp/kubectl.sha256 "https://dl.k8s.io/release/v${KUBECTL_VERSION}/bin/linux/${TARGETARCH}/kubectl.sha256" \
    && echo "$(cat /tmp/kubectl.sha256)  /tmp/kubectl" | sha256sum -c - \
    && install -m0755 /tmp/kubectl /usr/local/bin/kubectl \
    && curl -fsSL -o /tmp/gh.tar.gz "https://github.com/cli/cli/releases/download/v${GH_VERSION}/gh_${GH_VERSION}_linux_${TARGETARCH}.tar.gz" \
    && curl -fsSL -o /tmp/gh.checksums "https://github.com/cli/cli/releases/download/v${GH_VERSION}/gh_${GH_VERSION}_checksums.txt" \
    && echo "$(grep "gh_${GH_VERSION}_linux_${TARGETARCH}.tar.gz" /tmp/gh.checksums | awk '{print $1}')  /tmp/gh.tar.gz" | sha256sum -c - \
    && tar -xzf /tmp/gh.tar.gz -C /tmp \
    && install -m0755 "/tmp/gh_${GH_VERSION}_linux_${TARGETARCH}/bin/gh" /usr/local/bin/gh \
    && rm -rf /tmp/*
ENV GH_CONFIG_DIR=/tmp/gh-config
USER 1001:1001
