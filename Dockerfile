# syntax=docker/dockerfile:1.7

ARG DEBIAN_BASE=debian:13.8-slim@sha256:8aa5a7bf5a1955bddbe7d74fcdd0b91ab30e74362a8b73af672b0481b35b44a0
ARG DUCKDNS_VERSION=1.0.0

FROM ${DEBIAN_BASE} AS runtime-root

ARG DUCKDNS_VERSION
ARG BUILD_DATE=unknown
ARG IMAGE_REVISION=""
ARG IMAGE_SOURCE="https://github.com/dgcosenza/duckdns-docker"
ARG DEBIAN_FRONTEND=noninteractive

RUN apt-get update \
    && apt-get -y upgrade \
    && apt-get install -y --no-install-recommends \
        ca-certificates \
        curl \
        tini \
        tzdata \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/* \
    && groupadd --gid 1000 duckdns \
    && useradd --uid 1000 --gid 1000 --home-dir /config --shell /usr/sbin/nologin --create-home duckdns \
    && mkdir -p /config /tmp \
    && chown -R 1000:1000 /config

COPY --chmod=0755 scripts/entrypoint.sh /usr/local/bin/duckdns-entrypoint
COPY --chmod=0755 scripts/healthcheck.sh /usr/local/bin/duckdns-healthcheck

# ---- Final stage: flattened rootfs (zero base-upgrade waste in Dive) ----
FROM scratch AS runtime

ARG DUCKDNS_VERSION
ARG BUILD_DATE=unknown
ARG IMAGE_REVISION=""
ARG IMAGE_SOURCE="https://github.com/dgcosenza/duckdns-docker"

# hadolint ignore=DL3067
COPY --from=runtime-root / /

ENV PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin

ENV TZ=Etc/UTC \
    SUBDOMAINS="" \
    UPDATE_IP="ipv4" \
    INTERVAL="300" \
    LOG_FILE="false" \
    DUCKDNS_API_URL="https://www.duckdns.org/update"

VOLUME ["/config"]

USER 1000:1000

HEALTHCHECK --interval=30s --timeout=5s --start-period=15s --retries=3 \
    CMD ["/usr/local/bin/duckdns-healthcheck"]

ENTRYPOINT ["/usr/bin/tini", "--", "/usr/local/bin/duckdns-entrypoint"]

LABEL org.opencontainers.image.title="DuckDNS Updater (Debian 13)" \
      org.opencontainers.image.description="Hardened, rootless multi-arch DuckDNS dynamic DNS updater on Debian 13 (trixie-slim), maintained by Daniel G. Cosenza from FNX Labs." \
      org.opencontainers.image.url="https://hub.docker.com/r/dgcosenza/duckdns" \
      org.opencontainers.image.source="${IMAGE_SOURCE}" \
      org.opencontainers.image.documentation="${IMAGE_SOURCE}#readme" \
      org.opencontainers.image.version="${DUCKDNS_VERSION}" \
      org.opencontainers.image.revision="${IMAGE_REVISION}" \
      org.opencontainers.image.created="${BUILD_DATE}" \
      org.opencontainers.image.licenses="MIT" \
      org.opencontainers.image.vendor="Daniel G. Cosenza from FNX Labs" \
      org.opencontainers.image.authors="Daniel G. Cosenza from FNX Labs" \
      io.github.dgcosenza.duckdns.upstream_version="${DUCKDNS_VERSION}"
