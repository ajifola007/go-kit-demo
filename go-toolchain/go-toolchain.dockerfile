# syntax=docker/dockerfile:1
FROM debian:trixie-slim AS build

ARG GO_VERSION=1.27.1
ARG TARGETARCH

RUN apt-get update \
 && apt-get install -y --no-install-recommends ca-certificates curl \
 && rm -rf /var/lib/apt/lists/*

RUN set -eux; \
    mkdir -p /out/usr/local; \
 curl -fsSL "https://dl.google.com/go/go${GO_VERSION}.linux-${TARGETARCH}.tar.gz" \
      | tar -xz -C /out/usr/local; \
    /out/usr/local/go/bin/go version | grep -q "go${GO_VERSION} "; \
    chown -R 0:0 /out

RUN mkdir -p /out/go/bin /out/go/pkg/mod \
 && chown -R 1000:1000 /out/go

FROM scratch
COPY --from=build /out/ /
ENV PATH="/usr/local/go/bin:${PATH}"