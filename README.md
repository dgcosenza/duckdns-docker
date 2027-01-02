# DuckDNS - Hardened Debian 13 (trixie-slim) Dynamic DNS Updater

[![Daily CI](https://github.com/dgcosenza/duckdns-docker/actions/workflows/daily.yml/badge.svg)](https://github.com/dgcosenza/duckdns-docker/actions/workflows/daily.yml)
[![OpenSSF Scorecard Workflow](https://github.com/dgcosenza/duckdns-docker/actions/workflows/scorecard.yml/badge.svg)](https://github.com/dgcosenza/duckdns-docker/actions/workflows/scorecard.yml)
[![Gitleaks Secret Scan](https://github.com/dgcosenza/duckdns-docker/actions/workflows/gitleaks.yml/badge.svg)](https://github.com/dgcosenza/duckdns-docker/actions/workflows/gitleaks.yml)
[![Public Content Check](https://github.com/dgcosenza/duckdns-docker/actions/workflows/public-check.yml/badge.svg)](https://github.com/dgcosenza/duckdns-docker/actions/workflows/public-check.yml)
[![Static Security](https://github.com/dgcosenza/duckdns-docker/actions/workflows/static-security.yml/badge.svg)](https://github.com/dgcosenza/duckdns-docker/actions/workflows/static-security.yml)
[![OpenSSF Scorecard](https://api.scorecard.dev/projects/github.com/dgcosenza/duckdns-docker/badge)](https://scorecard.dev/viewer/?uri=github.com/dgcosenza/duckdns-docker)
[![OpenSSF Best Practices](https://www.bestpractices.dev/projects/17209/badge)](https://www.bestpractices.dev/projects/17209)

[![Trivy + Grype CVEs](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fduckdns%2Fcves.json&logo=trivy&logoColor=white)](https://github.com/dgcosenza/duckdns-docker/security/code-scanning)
[![Supply Chain: Cosign + SLSA L3 + SBOM](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fduckdns%2Fsupply-chain.json)](https://github.com/dgcosenza/duckdns-docker/attestations)
[![Rootless Runtime](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fduckdns%2Frootless.json&logo=linux&logoColor=white)](https://github.com/dgcosenza/duckdns-docker/blob/main/Dockerfile)
[![SBOM: SPDX + CycloneDX](https://img.shields.io/badge/SBOM-SPDX%20%2B%20CycloneDX-0A7BBB?logo=spdx&logoColor=white)](https://github.com/dgcosenza/duckdns-docker/releases/latest)
[![Base OS](https://img.shields.io/badge/base-Debian%2013%20(trixie--slim)-A81D33?logo=debian&logoColor=white)](https://github.com/dgcosenza/duckdns-docker/blob/main/Dockerfile)
[![Architectures](https://img.shields.io/badge/arch-amd64%20%7C%20arm64-007ec6?logo=linux&logoColor=white)](https://github.com/dgcosenza/duckdns-docker#supported-architectures)
[![Healthcheck: CI Verified](https://img.shields.io/badge/healthcheck-CI%20verified-brightgreen?logo=docker&logoColor=white)](https://github.com/dgcosenza/duckdns-docker#healthcheck)
[![Renovate Enabled](https://img.shields.io/badge/renovate-enabled-1A1F6C?logo=renovate&logoColor=white)](https://github.com/dgcosenza/duckdns-docker/blob/main/renovate.json)
[![Dependabot Enabled](https://img.shields.io/badge/dependabot-enabled-025E8C?logo=dependabot&logoColor=white)](https://github.com/dgcosenza/duckdns-docker/blob/main/.github/dependabot.yml)
[![Daily Rebuilds](https://img.shields.io/badge/rebuilds-daily-2088FF?logo=githubactions&logoColor=white)](https://github.com/dgcosenza/duckdns-docker/actions/workflows/daily.yml)

[![Latest Release](https://img.shields.io/github/v/release/dgcosenza/duckdns-docker?label=version&logo=github)](https://github.com/dgcosenza/duckdns-docker/releases/latest)
[![Release Date](https://img.shields.io/github/release-date/dgcosenza/duckdns-docker?label=released&logo=github)](https://github.com/dgcosenza/duckdns-docker/releases/latest)
[![Last Commit](https://img.shields.io/github/last-commit/dgcosenza/duckdns-docker?logo=github)](https://github.com/dgcosenza/duckdns-docker/commits/main)
[![Docker Pulls](https://img.shields.io/docker/pulls/dgcosenza/duckdns?logo=docker&logoColor=white)](https://hub.docker.com/r/dgcosenza/duckdns)
[![Docker Image Size](https://img.shields.io/docker/image-size/dgcosenza/duckdns/latest?logo=docker&logoColor=white)](https://hub.docker.com/r/dgcosenza/duckdns)
[![Registries: Docker Hub + GHCR + GitLab](https://img.shields.io/badge/registries-Docker%20Hub%20%2B%20GHCR%20%2B%20GitLab-2496ED?logo=docker&logoColor=white)](https://github.com/dgcosenza/duckdns-docker/pkgs/container/duckdns)
[![Packaging License: MIT](https://img.shields.io/badge/packaging-MIT-blue?logo=opensourceinitiative&logoColor=white)](https://github.com/dgcosenza/duckdns-docker/blob/main/LICENSE)
[![Upstream License](https://img.shields.io/badge/upstream-MIT-green?logo=opensourceinitiative&logoColor=white)](https://github.com/dgcosenza/duckdns-docker/blob/main/LICENSE)
[![GitHub Issues](https://img.shields.io/github/issues/dgcosenza/duckdns-docker?logo=github)](https://github.com/dgcosenza/duckdns-docker/issues)
[![FNX Labs Catalog](https://img.shields.io/badge/catalog-FNX%20Labs-0b1020?logo=githubpages&logoColor=white)](https://dgcosenza.github.io/)
[![Retention Policy](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fcatalog%2Fretention.json)](https://dgcosenza.github.io/#retention-policy)

> **What it is for (Networking, DNS & VPN):** Lightweight background client that periodically updates DuckDNS dynamic DNS hostnames with your current public IPv4/IPv6 address.

A minimal, rootless, read-only-rootfs-compatible **DuckDNS** dynamic DNS updater container built on **Debian 13 (`trixie-slim`)**, maintained by **Daniel G. Cosenza from FNX Labs**.

- **Docker Hub:** [`dgcosenza/duckdns`](https://hub.docker.com/r/dgcosenza/duckdns)
- **GitHub Container Registry (GHCR):** [`ghcr.io/dgcosenza/duckdns`](https://github.com/dgcosenza/duckdns-docker/pkgs/container/duckdns) (identical signed multi-arch digest)
- **GitLab Container Registry:** [`registry.gitlab.com/dgcosenza/containers/duckdns`](https://gitlab.com/dgcosenza/containers/container_registry/13089844) (identical signed digest)
- **Source Repository:** [`dgcosenza/duckdns-docker`](https://github.com/dgcosenza/duckdns-docker)

## Overview

`dgcosenza/duckdns` is a drop-in, hardened replacement for `lscr.io/linuxserver/duckdns` without s6-overlay overhead or root privileges. It updates one or more DuckDNS subdomains over HTTPS on a configurable interval, passes credentials exclusively through `curl`'s stdin config (never exposing tokens in `/proc/<pid>/cmdline` or container logs), supports Docker secrets (`TOKEN_FILE` / `/run/secrets/duckdns_token`), runs strictly as non-root **UID/GID `1000:1000`** with `cap_drop: [ALL]` and `read_only: true`, and exposes a real liveness + last-update `HEALTHCHECK`.

## Current Versions

<!-- versions:start -->
| Component | Resolved Version |
| --- | --- |
| DuckDNS updater | `1.0.0` |
| Base OS | `Debian 13.8 (trixie-slim)` |
| Architectures | `linux/amd64, linux/arm64` |
| Uncompressed size (per arch) | `amd64: 37.1 MB, arm64: 116.8 MB` |
| Last verified build (UTC) | `2027-01-02` |
| Published multi-arch digest | `dgcosenza/duckdns@sha256:2e15efbd621500b457a2611fe73e0cc16f46ca124c875d1bfc9320c46480c1ca` |
| GHCR mirror | `ghcr.io/dgcosenza/duckdns@sha256:2e15efbd621500b457a2611fe73e0cc16f46ca124c875d1bfc9320c46480c1ca` |
| GitLab mirror | `registry.gitlab.com/dgcosenza/containers/duckdns@sha256:2e15efbd621500b457a2611fe73e0cc16f46ca124c875d1bfc9320c46480c1ca` |
| Supply chain | Cosign OIDC signed + SPDX & CycloneDX SBOM attestations + SLSA Build L3 provenance |
| Security gate (Trivy + Grype on SBOM) | **0 fixable findings of any severity** (22 upstream-unfixed) |
<!-- versions:end -->

## Supported Tags

Identical signed multi-arch digests are published to **Docker Hub** (`dgcosenza/duckdns`), **GHCR** (`ghcr.io/dgcosenza/duckdns`), and **GitLab Container Registry** (`registry.gitlab.com/dgcosenza/containers/duckdns`).

| Tag | Policy | Description |
| --- | --- | --- |
| `latest` | Moving | Latest verified multi-arch build passing all CVE, Dive, and smoke gates. |
| `<version>` (e.g. `1.0.0`) | Moving | Latest verified build for that updater release. |
| `<version>-<YYYYMMDD>` | **Immutable** | Date-stamped daily security rebuild. |
| `sha-<short>` | **Immutable** | Git commit tag from this repository. |

Pin production deployments by immutable digest: `dgcosenza/duckdns@sha256:<digest>` or `ghcr.io/dgcosenza/duckdns@sha256:<digest>`.

**Retention policy:** Floating/series tags (`latest`, version series) and GitHub Releases are kept indefinitely; current + 2 prior upstream versions are protected; daily `*-YYYYMMDD` snapshots are retained for **30 days** (min 14) and `sha-*` tags for **14 days** (min 7), pruned weekly on Sundays - see the [FNX Labs Retention & Cleanup Policy](https://dgcosenza.github.io/#retention-policy).
## Supported Architectures

| Architecture | Status | Verification |
| --- | --- | --- |
| `linux/amd64` | **Published & natively tested** | Native x86_64 build, smoke test, Dive >= 95%, Trivy + Grype 0 fixable CVEs, Cosign OIDC, SLSA L3. |
| `linux/arm64` | **Published & natively tested** | Native ARM64 build, smoke test, Dive >= 95%, Trivy + Grype 0 fixable CVEs, Cosign OIDC, SLSA L3. |

## Quick Start

> **Volume ownership note:** `docker-compose.example.yml` defaults to a named Docker volume so non-root runtime permissions (`1000:1000`) are initialized automatically; if switching to a host bind mount, pre-create the directory owned by `1000:1000` (`mkdir -p ./data && chown 1000:1000 ./data`) before `docker compose up -d`.

```bash
mkdir -p ./secrets ./config
printf '%s\n' '<your-duckdns-token>' > ./secrets/duckdns_token.txt
chmod 600 ./secrets/duckdns_token.txt

docker run -d --name duckdns --restart unless-stopped \
  --read-only --tmpfs /tmp --cap-drop ALL --security-opt no-new-privileges:true \
  -v "$(pwd)/secrets/duckdns_token.txt:/run/secrets/duckdns_token:ro" \
  -v "$(pwd)/config:/config" \
  -e SUBDOMAINS="example-subdomain" \
  -e INTERVAL="300" \
  dgcosenza/duckdns:latest
```

## Compose Example

See [`docker-compose.example.yml`](https://github.com/dgcosenza/duckdns-docker/blob/main/docker-compose.example.yml):

```yaml
services:
  duckdns:
    image: dgcosenza/duckdns:latest
    container_name: duckdns
    restart: unless-stopped
    read_only: true
    cap_drop: [ALL]
    security_opt: ["no-new-privileges:true"]
    tmpfs: ["/tmp"]
    environment:
      TZ: "Etc/UTC"
      SUBDOMAINS: "example-subdomain"
      TOKEN_FILE: "/run/secrets/duckdns_token"
      UPDATE_IP: "ipv4"
      INTERVAL: "300"
      LOG_FILE: "false"
    secrets: [duckdns_token]
    volumes: ["./config:/config"]
secrets:
  duckdns_token:
    file: ./secrets/duckdns_token.txt
```

## Configuration

| Variable | Default | Description |
| --- | --- | --- |
| `SUBDOMAINS` | *(required)* | Comma-separated DuckDNS subdomains (without `.duckdns.org`). |
| `TOKEN` | *(empty)* | DuckDNS API token (prefer `TOKEN_FILE` or `/run/secrets/duckdns_token`). |
| `TOKEN_FILE` | *(empty)* | Path to secret file containing the DuckDNS token. |
| `UPDATE_IP` | `ipv4` | IP family to update: `ipv4`, `ipv6`, or `both`. |
| `INTERVAL` | `300` | Update interval in seconds (`>= 10`). |
| `LOG_FILE` | `false` | Set to `true` to also append timestamped logs to `/config/duck.log`. |
| `TZ` | `Etc/UTC` | Container timezone. |

**Ports:** None (outbound HTTPS `443/tcp` only). **Volumes:** `/config` (optional log storage, owned by `1000:1000`). **User:** `duckdns` (`UID/GID 1000:1000`). **PID 1:** `tini`.

## Healthcheck

```dockerfile
HEALTHCHECK --interval=30s --timeout=5s --start-period=15s --retries=3 \
  CMD ["/usr/local/bin/duckdns-healthcheck"]
```

Verifies the updater process PID is alive and that `/tmp/duckdns.state` recorded `status=OK` within `2 * INTERVAL + 60` seconds. Verified on both `amd64` and `arm64` in CI; do not disable in Compose.

## Upgrade / Migration from `linuxserver/duckdns`

1. Replace the image with `dgcosenza/duckdns@sha256:<digest>`.
2. Keep `SUBDOMAINS`, `UPDATE_IP`, `LOG_FILE`, and `/config` (owned by `1000:1000`); move `TOKEN` to a Docker secret (`TOKEN_FILE=/run/secrets/duckdns_token`).
3. Enable `read_only: true`, `tmpfs: [/tmp]`, and `cap_drop: [ALL]`.

## Supply-Chain Verification

```bash
cosign verify \
  --certificate-identity-regexp="^https://github\.com/dgcosenza/duckdns-docker/\.github/workflows/daily\.yml@refs/heads/main$" \
  --certificate-oidc-issuer="https://token.actions.githubusercontent.com" \
  ghcr.io/dgcosenza/duckdns:latest

# Identical signed digests are also verifiable on Docker Hub (dgcosenza/duckdns:latest) and GitLab (registry.gitlab.com/dgcosenza/containers/duckdns:latest)

gh attestation verify oci://ghcr.io/dgcosenza/duckdns:latest --owner dgcosenza
```

## Security

- **0 fixable vulnerabilities of any severity:** Hard-gated in CI by **Trivy** (`UNKNOWN`–`CRITICAL`, `--ignore-unfixed`, exit 1) and **Grype** on the Syft SPDX SBOM (`--only-fixed --fail-on negligible`) on both `amd64` and `arm64`.
- **Zero credential exposure:** Tokens are passed via `curl -K -` stdin and never appear in process arguments or logs.
- **Rootless & immutable:** Runs as UID/GID `1000:1000` with `cap_drop: [ALL]` and `read_only: true`.
- Report issues via [`SECURITY.md`](https://github.com/dgcosenza/duckdns-docker/blob/main/SECURITY.md).

## Build Locally

```bash
docker buildx build --platform linux/amd64 --load -t dgcosenza/duckdns:local .
./tests/smoke.sh dgcosenza/duckdns:local
```

## Update Policy

[`.github/workflows/daily.yml`](https://github.com/dgcosenza/duckdns-docker/blob/main/.github/workflows/daily.yml) runs daily at **05:11 UTC** with `--no-cache`: refreshes the `debian:13.8-slim` digest and OS security patches, runs smoke + Dive + Trivy + Grype gates on `amd64` and `arm64`, publishes identical Cosign-signed SLSA L3 digests to Docker Hub, GHCR, and GitLab Container Registry, creates a signed GitHub Release, syncs docs & Docker Hub overview, and manages a single `ci-failure` issue.

## Design Decisions

- **Pure `curl` + `bash` + `tini` on `debian:13.8-slim`:** Avoids cron daemons, root privileges, and s6-overlay layers for a minimal attack surface and Dive efficiency >= 95%.
- **stdin `curl` config:** Prevents API tokens from leaking to `ps` / `/proc`.

## License

Packaging, scripts, workflows, and documentation (`packaging: MIT`, `upstream: MIT`) are licensed under the [MIT License](https://github.com/dgcosenza/duckdns-docker/blob/main/LICENSE) - copyright **Daniel G. Cosenza from FNX Labs**. Third-party OS package notices: [`THIRD-PARTY-NOTICES.md`](https://github.com/dgcosenza/duckdns-docker/blob/main/THIRD-PARTY-NOTICES.md).

## Credits

Maintained by **Daniel G. Cosenza from FNX Labs**. Compatible with the [DuckDNS](https://www.duckdns.org/) API.
