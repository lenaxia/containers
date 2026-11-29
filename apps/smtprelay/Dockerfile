# syntax=docker/dockerfile:1
#
# decke/smtprelay — small Golang SMTP relay/proxy, built from source because
# upstream ships release binaries only (no container image; third-party Hub
# images are unmaintained). Used as the cluster's single in-cluster SMTP relay
# (talos-ops-prod: networking/smtp-relay) — forward-only, no message store.
#
# Multi-arch: amd64 only (static binary on distroless for the root CA bundle
# needed for upstream STARTTLS).

ARG GOLANG_VERSION
FROM golang:${GOLANG_VERSION}-alpine AS builder
ARG VERSION
RUN \
    apk add --no-cache git
RUN \
    git clone --depth 1 --branch "${VERSION}" https://github.com/decke/smtprelay /src
WORKDIR /src
RUN \
    CGO_ENABLED=0 go build -trimpath -ldflags="-s -w" -o /smtprelay

FROM ghcr.io/distroless/base-debian12:nonroot@sha256:7f0c72cd138b442ae0deeb69c08b1acf5525439ba251a49ad93c320a061567e5
COPY --from=builder /smtprelay /smtprelay
USER nonroot:nonroot
ENTRYPOINT ["/smtprelay"]
