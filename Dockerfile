# syntax=docker/dockerfile:1.7

ARG DEBIAN_BASE=debian:13.8-slim@sha256:8aa5a7bf5a1955bddbe7d74fcdd0b91ab30e74362a8b73af672b0481b35b44a0
ARG DOSBOX_X_VERSION=2026.12.01
ARG DOSBOX_X_SHA256=992444184a171980e7d9b729a6446bacd1ad42003f0314c18587c1fabf6007fe
ARG NOVNC_VERSION=1.7.0
ARG NOVNC_SHA256=b1003a11b6e6e8d8f7f5e5586daae7f8ca651d8aee0aa155ff9ac841c48f52c6

# ---- Builder stage: compile official DOSBox-X SDL2 release natively ----
FROM ${DEBIAN_BASE} AS builder
SHELL ["/bin/bash", "-o", "pipefail", "-c"]

ARG TARGETARCH
ARG DOSBOX_X_VERSION
ARG DOSBOX_X_SHA256
ARG DEBIAN_FRONTEND=noninteractive

WORKDIR /tmp/src
RUN set -eux; \
    apt-get update; \
    apt-get -y upgrade; \
    apt-get install -y --no-install-recommends \
      autoconf automake ca-certificates curl g++ gcc libfluidsynth-dev \
      libfreetype-dev libgl-dev libglu1-mesa-dev libncurses-dev libpcap-dev \
      libpng-dev libsdl2-dev libsdl2-net-dev libslirp-dev libtool libx11-dev \
      libxkbfile-dev libxrandr-dev make nasm pkg-config zlib1g-dev; \
    curl -fsSLo /tmp/dosbox-x.tar.gz \
      "https://github.com/joncampbell123/dosbox-x/archive/refs/tags/dosbox-x-v${DOSBOX_X_VERSION}.tar.gz"; \
    echo "${DOSBOX_X_SHA256}  /tmp/dosbox-x.tar.gz" | sha256sum -c -; \
    mkdir -p /staging; \
    tar -xzf /tmp/dosbox-x.tar.gz --strip-components=1 -C /tmp/src; \
    ./autogen.sh; \
    ./configure \
      --prefix=/usr \
      --enable-sdl2 \
      --disable-debug \
      --disable-avcodec; \
    make -j"$(nproc)"; \
    make install DESTDIR=/staging; \
    strip /staging/usr/bin/dosbox-x; \
    rm -rf /tmp/src /tmp/dosbox-x.tar.gz

# ---- Runtime rootfs stage ----
FROM ${DEBIAN_BASE} AS runtime-root
SHELL ["/bin/bash", "-o", "pipefail", "-c"]

ARG NOVNC_VERSION
ARG NOVNC_SHA256
ARG DEBIAN_FRONTEND=noninteractive

RUN set -eux; \
    apt-get update; \
    apt-get -y upgrade; \
    apt-get install -y --no-install-recommends \
      apache2-utils ca-certificates curl dbus-x11 fonts-noto-color-emoji \
      fonts-noto-core libegl1 libfluidsynth3 libfreetype6 libgl1 \
      libgl1-mesa-dri libglu1-mesa libncurses6 libpcap0.8t64 libpng16-16t64 \
      libsdl2-2.0-0 libsdl2-net-2.0-0 libslirp0 libx11-6 libxkbfile1 \
      libxrandr2 mesa-va-drivers nginx-light openbox openssl passwd procps \
      tigervnc-standalone-server tini tzdata util-linux websockify xclip \
      xdg-utils zlib1g; \
    curl -fsSLo /tmp/novnc.tar.gz \
      "https://github.com/novnc/noVNC/archive/refs/tags/v${NOVNC_VERSION}.tar.gz"; \
    echo "${NOVNC_SHA256}  /tmp/novnc.tar.gz" | sha256sum -c -; \
    mkdir -p /tmp/novnc-src /usr/share/novnc; \
    tar -xzf /tmp/novnc.tar.gz --strip-components=1 -C /tmp/novnc-src; \
    cp -a /tmp/novnc-src/app /tmp/novnc-src/core /tmp/novnc-src/vendor \
      /tmp/novnc-src/vnc.html /tmp/novnc-src/vnc_lite.html /tmp/novnc-src/LICENSE.txt \
      /usr/share/novnc/; \
    rm -rf /tmp/novnc.tar.gz /tmp/novnc-src; \
    groupadd --gid 1000 abc; \
    useradd --uid 1000 --gid 1000 --create-home --home-dir /config \
      --shell /bin/bash --comment 'DOSBox-X desktop user' abc; \
    mkdir -p /defaults /config /dos /run/firefox-web /var/log/nginx /var/lib/nginx; \
    chown -R abc:abc /config /dos /run/firefox-web /var/log/nginx /var/lib/nginx; \
    apt-get clean; \
    rm -rf /var/lib/apt/lists/* /tmp/* /var/tmp/*

COPY --from=builder /staging/usr/ /usr/
COPY defaults/ /defaults/
COPY --chmod=0755 scripts/docker-entrypoint.sh /usr/local/bin/docker-entrypoint.sh
COPY --chmod=0755 scripts/healthcheck.sh /usr/local/bin/healthcheck.sh

RUN set -eux; \
    if ldd /usr/bin/dosbox-x | grep 'not found'; then exit 1; fi; \
    VER_OUT="$(/usr/bin/dosbox-x -version 2>&1 || true)"; \
    echo "$VER_OUT"; \
    case "$VER_OUT" in *"DOSBox-X version"*) ;; *) exit 1 ;; esac

# ---- Final stage: flattened rootfs (zero base-upgrade waste in Dive) ----
FROM scratch AS runtime

ARG DOSBOX_X_VERSION
ARG BUILD_DATE=unknown
ARG IMAGE_REVISION=""
ARG IMAGE_SOURCE="https://github.com/dgcosenza/dosbox-x-docker"

# hadolint ignore=DL3067
COPY --from=runtime-root / /

ENV PUID=1000 \
    PGID=1000 \
    TZ=Etc/UTC \
    HOME=/config \
    DISPLAY=:1 \
    TITLE="DOSBox-X" \
    SCREEN_WIDTH=1440 \
    SCREEN_HEIGHT=900 \
    SCREEN_DEPTH=24 \
    PATH="/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin"

EXPOSE 3000 3001
VOLUME ["/config", "/dos"]

HEALTHCHECK --interval=30s --timeout=10s --start-period=60s --retries=3 \
    CMD ["/usr/local/bin/healthcheck.sh"]

ENTRYPOINT ["/usr/bin/tini", "--", "/usr/local/bin/docker-entrypoint.sh"]

LABEL org.opencontainers.image.title="DOSBox-X Web Desktop (Debian 13)" \
      org.opencontainers.image.description="Hardened multi-arch Debian 13 (trixie-slim) web-accessible DOSBox-X desktop using TigerVNC, noVNC, and HTTPS NGINX proxy, maintained by Daniel G. Cosenza from FNX Labs." \
      org.opencontainers.image.url="https://hub.docker.com/r/dgcosenza/dosbox-x" \
      org.opencontainers.image.source="${IMAGE_SOURCE}" \
      org.opencontainers.image.documentation="${IMAGE_SOURCE}#readme" \
      org.opencontainers.image.version="${DOSBOX_X_VERSION}" \
      org.opencontainers.image.revision="${IMAGE_REVISION}" \
      org.opencontainers.image.created="${BUILD_DATE}" \
      org.opencontainers.image.licenses="GPL-2.0-or-later AND MIT" \
      org.opencontainers.image.vendor="Daniel G. Cosenza from FNX Labs" \
      org.opencontainers.image.authors="Daniel G. Cosenza from FNX Labs" \
      io.github.dgcosenza.dosbox_x.upstream_version="${DOSBOX_X_VERSION}"
