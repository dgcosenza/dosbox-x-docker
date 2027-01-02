# DOSBox-X - Hardened Debian 13 (trixie-slim) Container Image

[![Daily CI](https://github.com/dgcosenza/dosbox-x-docker/actions/workflows/daily.yml/badge.svg)](https://github.com/dgcosenza/dosbox-x-docker/actions/workflows/daily.yml)
[![OpenSSF Scorecard Workflow](https://github.com/dgcosenza/dosbox-x-docker/actions/workflows/scorecard.yml/badge.svg)](https://github.com/dgcosenza/dosbox-x-docker/actions/workflows/scorecard.yml)
[![Gitleaks Secret Scan](https://github.com/dgcosenza/dosbox-x-docker/actions/workflows/gitleaks.yml/badge.svg)](https://github.com/dgcosenza/dosbox-x-docker/actions/workflows/gitleaks.yml)
[![Public Content Check](https://github.com/dgcosenza/dosbox-x-docker/actions/workflows/public-check.yml/badge.svg)](https://github.com/dgcosenza/dosbox-x-docker/actions/workflows/public-check.yml)
[![Static Security](https://github.com/dgcosenza/dosbox-x-docker/actions/workflows/static-security.yml/badge.svg)](https://github.com/dgcosenza/dosbox-x-docker/actions/workflows/static-security.yml)
[![OpenSSF Scorecard](https://api.scorecard.dev/projects/github.com/dgcosenza/dosbox-x-docker/badge)](https://scorecard.dev/viewer/?uri=github.com/dgcosenza/dosbox-x-docker)
[![OpenSSF Best Practices](https://www.bestpractices.dev/projects/18115/badge)](https://www.bestpractices.dev/projects/18115)

[![Trivy + Grype CVEs](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fdosbox-x%2Fcves.json&logo=trivy&logoColor=white)](https://github.com/dgcosenza/dosbox-x-docker/security/code-scanning)
[![Supply Chain: Cosign + SLSA L3 + SBOM](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fdosbox-x%2Fsupply-chain.json)](https://github.com/dgcosenza/dosbox-x-docker/attestations)
[![Rootless Runtime](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fdosbox-x%2Frootless.json&logo=linux&logoColor=white)](https://github.com/dgcosenza/dosbox-x-docker/blob/main/Dockerfile)
[![SBOM: SPDX + CycloneDX](https://img.shields.io/badge/SBOM-SPDX%20%2B%20CycloneDX-0A7BBB?logo=spdx&logoColor=white)](https://github.com/dgcosenza/dosbox-x-docker/releases/latest)
[![Base OS](https://img.shields.io/badge/base-Debian%2013%20(trixie--slim)-A81D33?logo=debian&logoColor=white)](https://github.com/dgcosenza/dosbox-x-docker/blob/main/Dockerfile)
[![Architectures](https://img.shields.io/badge/arch-amd64%20%7C%20arm64-007ec6?logo=linux&logoColor=white)](https://github.com/dgcosenza/dosbox-x-docker#supported-architectures)
[![Healthcheck: CI Verified](https://img.shields.io/badge/healthcheck-CI%20verified-brightgreen?logo=docker&logoColor=white)](https://github.com/dgcosenza/dosbox-x-docker#healthcheck)
[![Renovate Enabled](https://img.shields.io/badge/renovate-enabled-1A1F6C?logo=renovate&logoColor=white)](https://github.com/dgcosenza/dosbox-x-docker/blob/main/renovate.json)
[![Dependabot Enabled](https://img.shields.io/badge/dependabot-enabled-025E8C?logo=dependabot&logoColor=white)](https://github.com/dgcosenza/dosbox-x-docker/blob/main/.github/dependabot.yml)
[![Daily Rebuilds](https://img.shields.io/badge/rebuilds-daily-2088FF?logo=githubactions&logoColor=white)](https://github.com/dgcosenza/dosbox-x-docker/actions/workflows/daily.yml)

[![Latest Release](https://img.shields.io/github/v/release/dgcosenza/dosbox-x-docker?label=version&logo=github)](https://github.com/dgcosenza/dosbox-x-docker/releases/latest)
[![Release Date](https://img.shields.io/github/release-date/dgcosenza/dosbox-x-docker?label=released&logo=github)](https://github.com/dgcosenza/dosbox-x-docker/releases/latest)
[![Last Commit](https://img.shields.io/github/last-commit/dgcosenza/dosbox-x-docker?logo=github)](https://github.com/dgcosenza/dosbox-x-docker/commits/main)
[![Docker Pulls](https://img.shields.io/docker/pulls/dgcosenza/dosbox-x?logo=docker&logoColor=white)](https://hub.docker.com/r/dgcosenza/dosbox-x)
[![Docker Image Size](https://img.shields.io/docker/image-size/dgcosenza/dosbox-x/latest?logo=docker&logoColor=white)](https://hub.docker.com/r/dgcosenza/dosbox-x)
[![Registries: Docker Hub + GHCR + GitLab](https://img.shields.io/badge/registries-Docker%20Hub%20%2B%20GHCR%20%2B%20GitLab-2496ED?logo=docker&logoColor=white)](https://github.com/dgcosenza/dosbox-x-docker/pkgs/container/dosbox-x)
[![Packaging License: MIT](https://img.shields.io/badge/packaging-MIT-blue?logo=opensourceinitiative&logoColor=white)](https://github.com/dgcosenza/dosbox-x-docker/blob/main/LICENSE)
[![Upstream License](https://img.shields.io/badge/upstream-GPL--2.0--or--later-green?logo=opensourceinitiative&logoColor=white)](https://dosbox-x.com/)
[![GitHub Issues](https://img.shields.io/github/issues/dgcosenza/dosbox-x-docker?logo=github)](https://github.com/dgcosenza/dosbox-x-docker/issues)
[![FNX Labs Catalog](https://img.shields.io/badge/catalog-FNX%20Labs-0b1020?logo=githubpages&logoColor=white)](https://dgcosenza.github.io/)
[![Retention Policy](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fcatalog%2Fretention.json)](https://dgcosenza.github.io/#retention-policy)

> **What it is for (Gaming & Retro):** Full-featured DOSBox-X x86 emulator supporting MS-DOS, Windows 3.x, Windows 95/98, PC-98, and printing, accessible from any web browser via noVNC.

A hardened multi-arch **DOSBox-X** browser-accessible Web Desktop container built on **Debian 13 (`trixie-slim`)** with TigerVNC, Openbox, SHA-256-verified static noVNC `1.7.0`, and NGINX HTTP/HTTPS reverse proxy. Maintained by **Daniel G. Cosenza from FNX Labs**.

- **Docker Hub:** [`dgcosenza/dosbox-x`](https://hub.docker.com/r/dgcosenza/dosbox-x)
- **GitHub Container Registry (GHCR):** [`ghcr.io/dgcosenza/dosbox-x`](https://github.com/dgcosenza/dosbox-x-docker/pkgs/container/dosbox-x) (identical signed multi-arch digest)
- **GitLab Container Registry:** [`registry.gitlab.com/dgcosenza/containers/dosbox-x`](https://gitlab.com/dgcosenza/containers/container_registry) (identical signed digest)
- **Source Repository:** [`dgcosenza/dosbox-x-docker`](https://github.com/dgcosenza/dosbox-x-docker)

## Overview

`dgcosenza/dosbox-x` packages **DOSBox-X** (`2026.12.01`) on **Debian 13 (`trixie-slim`)** inside a hardened browser-accessible TigerVNC + Openbox + noVNC `1.7.0` + NGINX (`:3000` HTTP / `:3001` HTTPS) desktop, automatically mounting `/dos` as drive `C:` on startup.

## Current Versions

<!-- versions:start -->
| Component | Resolved Version |
| --- | --- |
| DOSBox-X | `2027.01.01-ai` |
| Base OS | `Debian 13.8 (trixie-slim)` |
| Architectures | `linux/amd64, linux/arm64` |
| Uncompressed size (per arch) | `amd64: 270.9 MB, arm64: 727.2 MB` |
| Last verified build (UTC) | `2027-01-02` |
| Published multi-arch digest | `dgcosenza/dosbox-x@sha256:cb76620b3b587ab76ad711575ccd41adc90f8f01bf2d66b6c8abea40d4d4f31d` |
| GHCR mirror | `ghcr.io/dgcosenza/dosbox-x@sha256:cb76620b3b587ab76ad711575ccd41adc90f8f01bf2d66b6c8abea40d4d4f31d` |
| GitLab mirror | `registry.gitlab.com/dgcosenza/containers/dosbox-x@sha256:cb76620b3b587ab76ad711575ccd41adc90f8f01bf2d66b6c8abea40d4d4f31d` |
| Supply chain | Cosign OIDC signed + SPDX & CycloneDX SBOM attestations + SLSA Build L3 provenance |
| Security gate (Trivy + Grype on SBOM) | **0 fixable findings of any severity** (58 upstream-unfixed) |

**Recent upstream changes:**
- Upstream dosbox-x updated from 2026.12.01 to 2027.01.01-ai.
<!-- versions:end -->

## Supported Tags

Identical signed multi-arch digests are published to **Docker Hub** (`dgcosenza/dosbox-x`), **GHCR** (`ghcr.io/dgcosenza/dosbox-x`), and **GitLab Container Registry** (`registry.gitlab.com/dgcosenza/containers/dosbox-x`).

| Tag | Policy | Description |
| --- | --- | --- |
| `latest` | Moving | Latest verified multi-arch build passing all CVE, Dive, and smoke gates. |
| `<version>` (e.g. `2026.12.01`) | Moving | Latest verified build for that upstream release. |
| `<version>-<YYYYMMDD>` | **Immutable** | Date-stamped daily security rebuild. |
| `sha-<short>` | **Immutable** | Git commit tag from this repository. |

Pin production deployments by immutable digest: `dgcosenza/dosbox-x@sha256:<digest>` or `ghcr.io/dgcosenza/dosbox-x@sha256:<digest>`.

**Retention policy:** Floating/series tags (`latest`, version series) and GitHub Releases are kept indefinitely; current + 2 prior upstream versions are protected; daily `*-YYYYMMDD` snapshots are retained for **30 days** (min 14) and `sha-*` tags for **14 days** (min 7), pruned weekly on Sundays - see the [FNX Labs Retention & Cleanup Policy](https://dgcosenza.github.io/#retention-policy).
## Supported Architectures

| Architecture | Status | Verification |
| --- | --- | --- |
| `linux/amd64` | **Published & natively tested** | Native x86_64 build, smoke test, Dive >= 95%, Trivy + Grype 0 fixable CVEs, Cosign OIDC, SLSA L3. |
| `linux/arm64` | **Published & natively tested** | Native ARM64 build, smoke test, Dive >= 95%, Trivy + Grype 0 fixable CVEs, Cosign OIDC, SLSA L3. |

## Quick Start

> **Volume ownership note:** `docker-compose.example.yml` defaults to a named Docker volume so non-root runtime permissions (`1000:1000`) are initialized automatically; if switching to a host bind mount, pre-create the directory owned by `1000:1000` before `docker compose up -d`.

```bash
docker run -d --name dosbox-x --restart unless-stopped \
  --security-opt no-new-privileges:true --shm-size 1g \
  -p 127.0.0.1:3000:3000 -p 127.0.0.1:3001:3001 \
  -e PUID=1000 -e PGID=1000 -e TZ=Etc/UTC \
  -v dosbox_x_config:/config \
  dgcosenza/dosbox-x:latest
```

## Compose Example

See [`docker-compose.example.yml`](https://github.com/dgcosenza/dosbox-x-docker/blob/main/docker-compose.example.yml):

```yaml
services:
  dosbox-x:
    image: dgcosenza/dosbox-x:latest
    container_name: dosbox-x
    restart: unless-stopped
    shm_size: "1gb"
    security_opt:
      - no-new-privileges:true
    ports:
      - "127.0.0.1:3000:3000"
      - "127.0.0.1:3001:3001"
    environment:
      PUID: "1000"
      PGID: "1000"
      TZ: "Etc/UTC"
      TITLE: "DOSBox-X"
      CUSTOM_USER: "admin"
      PASSWORD_FILE: "/run/secrets/dosbox_x_password"
    secrets:
      - dosbox_x_password
    volumes:
      - dosbox_x_config:/config
      - dosbox_x_dos:/dos
secrets:
  dosbox_x_password:
    file: ./secrets/dosbox_x_password.txt
volumes:
  dosbox_x_config:
  dosbox_x_dos:
```

## Configuration

| Variable | Default | Description |
| --- | --- | --- |
| `PUID` / `PGID` | `1000` / `1000` | UID and GID mapped to the desktop user `abc`. |
| `CUSTOM_USER` | `abc` | Username when HTTP Basic Authentication is enabled. |
| `PASSWORD` / `PASSWORD_FILE` | *(empty)* | Optional password or Docker secret path enabling HTTP Basic Auth on `:3000` / `:3001`. |
| `SCREEN_WIDTH` / `SCREEN_HEIGHT` | `1440` / `900` | Initial virtual display geometry (`AcceptSetDesktopSize=1` resizes dynamically). |
| `TITLE` | `DOSBox-X` | Browser tab title in the noVNC web client. |
| `TZ` | `Etc/UTC` | Container timezone. |

**Ports:** `3000/tcp` (HTTP noVNC), `3001/tcp` (HTTPS noVNC). **Volumes:** `/config`, `/dos`. **User:** `abc` (`PUID:PGID`, default `1000:1000` via `setpriv`). **PID 1:** `tini`.

## Healthcheck

```dockerfile
HEALTHCHECK --interval=30s --timeout=10s --start-period=60s --retries=3 \
  CMD ["sh", "-c", "curl -sk -o /dev/null -w '%{http_code}' --max-time 5 https://127.0.0.1:3001/ | grep -qE '^(200|301|302|401)$'"]
```

Probes `https://127.0.0.1:3001/` and verifies TLS + NGINX + noVNC readiness (`200` or `401` when Basic Auth is active).

## Web Desktop Architecture & Authentication

1. Connect over HTTPS at `https://127.0.0.1:3001/` (or place behind a TLS reverse proxy on `:3000`).
2. Provide `PASSWORD_FILE=/run/secrets/...` to enforce bcrypt HTTP Basic Authentication via NGINX.

## Supply-Chain Verification

```bash
cosign verify \
  --certificate-identity-regexp="^https://github\.com/dgcosenza/dosbox-x-docker/\.github/workflows/daily\.yml@refs/heads/main$" \
  --certificate-oidc-issuer="https://token.actions.githubusercontent.com" \
  ghcr.io/dgcosenza/dosbox-x:latest

# Identical signed digests are also verifiable on Docker Hub (dgcosenza/dosbox-x:latest) and GitLab (registry.gitlab.com/dgcosenza/containers/dosbox-x:latest)

gh attestation verify oci://ghcr.io/dgcosenza/dosbox-x:latest --owner dgcosenza
```

## Security

- **0 fixable vulnerabilities of any severity:** Hard-gated in CI by **Trivy** (`UNKNOWN`–`CRITICAL`, `--ignore-unfixed`, exit 1) and **Grype** on the Syft SPDX SBOM (`--only-fixed --fail-on negligible`) on both `amd64` and `arm64`.
- **Hardened runtime:** Runs under `tini` PID 1 with least-privilege capabilities and `no-new-privileges:true`.
- Report issues via [`SECURITY.md`](https://github.com/dgcosenza/dosbox-x-docker/blob/main/SECURITY.md).

## Build Locally

```bash
docker buildx build --platform linux/amd64 --load -t dgcosenza/dosbox-x:local .
./tests/smoke.sh dgcosenza/dosbox-x:local
```

## Update Policy

[`.github/workflows/daily.yml`](https://github.com/dgcosenza/dosbox-x-docker/blob/main/.github/workflows/daily.yml) runs daily at **05:56 UTC** with `--no-cache`: refreshes the `debian:13.8-slim` digest and OS security patches, runs smoke + Dive + Trivy + Grype gates on `amd64` and `arm64`, publishes identical Cosign-signed SLSA L3 digests to Docker Hub, GHCR, and GitLab Container Registry, creates a signed GitHub Release, syncs docs & Docker Hub overview, and manages a single `ci-failure` issue.

## Design Decisions

- **Auto-mounted `C:` drive & X11 keyboard scancode compatibility:** Pre-seeds `usescancodes=false` and `mount c /dos` in `/config/dosbox.conf` for TigerVNC keyboard compatibility.
- **Non-root execution:** Runs as `abc` (`1000:1000`).

## License

Packaging, scripts, workflows, and documentation (`packaging: MIT`, `upstream: GPL-2.0-or-later`) are licensed under the [MIT License](https://github.com/dgcosenza/dosbox-x-docker/blob/main/LICENSE) - copyright **Daniel G. Cosenza from FNX Labs**. Third-party upstream notices: [`THIRD-PARTY-NOTICES.md`](https://github.com/dgcosenza/dosbox-x-docker/blob/main/THIRD-PARTY-NOTICES.md).

## Credits

Maintained by **Daniel G. Cosenza from FNX Labs**. Upstream project: [dosbox-staging/dosbox-staging](https://dosbox-x.com/).
