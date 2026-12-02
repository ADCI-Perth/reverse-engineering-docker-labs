# re-base: shared CYB307 reverse-engineering command-line workbench (Kali).
# Builds for linux/amd64 and linux/arm64. Nothing here is amd64-only.
FROM kalilinux/kali-rolling

ARG TARGETARCH
ARG GEF_VERSION=2026.01
ARG CAPA_VERSION=10.0.0
ARG CAPA_RULES_TAG=v10.0.0
ARG FLOSS_VERSION=3.2.0
ARG VOLATILITY3_VERSION=2.28.2
ARG R2PIPE_VERSION=2.1.0
ARG PEFILE_VERSION=2024.8.26
ARG OLETOOLS_VERSION=0.60.2

ENV DEBIAN_FRONTEND=noninteractive \
    LANG=C.UTF-8 \
    VIRTUAL_ENV=/opt/re-venv \
    PATH=/opt/re-venv/bin:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin

# One apt layer. x86_64-linux-gnu-gcc: native gcc on amd64, cross package on arm64.
# aarch64-linux-gnu-gcc: cross package on amd64, native gcc on arm64.
RUN set -eux; \
    case "${TARGETARCH:-$(dpkg --print-architecture)}" in \
      amd64) CROSS="gcc-aarch64-linux-gnu libc6-dev-arm64-cross" ;; \
      arm64) CROSS="gcc-x86-64-linux-gnu libc6-dev-amd64-cross" ;; \
      *) echo "unsupported arch" >&2; exit 1 ;; \
    esac; \
    echo "wireshark-common wireshark-common/install-setuid boolean false" | debconf-set-selections; \
    apt-get update; \
    apt-get install -y --no-install-recommends \
      ca-certificates git curl sudo less procps \
      file xxd binutils gcc libc6-dev make \
      gdb gdb-multiarch qemu-user strace ltrace \
      radare2 binwalk upx-ucl yara \
      python3 python3-venv python3-pip \
      tshark tcpdump \
      $CROSS; \
    apt-get clean; rm -rf /var/lib/apt/lists/*

# Build guard: both compilers must exist on every architecture.
# (two calls: dash's `command -v a b` only reports the last name's status)
RUN command -v x86_64-linux-gnu-gcc && command -v aarch64-linux-gnu-gcc

# Python tools in a venv (Kali enforces PEP 668). capa/floss come from pip so they work on arm64.
# g++/python3-dev/cmake are build-only (binary2strings is compiled from source); purged afterwards.
RUN set -eux; \
    apt-get update; \
    apt-get install -y --no-install-recommends g++ python3-dev cmake; \
    python3 -m venv /opt/re-venv; \
    /opt/re-venv/bin/pip install --no-cache-dir \
      flare-capa==${CAPA_VERSION} \
      flare-floss==${FLOSS_VERSION} \
      volatility3==${VOLATILITY3_VERSION} \
      r2pipe==${R2PIPE_VERSION} \
      pefile==${PEFILE_VERSION} \
      oletools==${OLETOOLS_VERSION}; \
    apt-get purge -y --auto-remove g++ python3-dev cmake; \
    apt-get clean; rm -rf /var/lib/apt/lists/*

# capa rules (pinned to the capa release) and a shim so `capa <file>` just works.
RUN git clone --depth 1 --branch ${CAPA_RULES_TAG} https://github.com/mandiant/capa-rules /opt/capa-rules && \
    rm -rf /opt/capa-rules/.git && \
    mv /opt/re-venv/bin/capa /opt/re-venv/bin/capa.real && \
    printf '#!/bin/sh\nexec /opt/re-venv/bin/capa.real -r /opt/capa-rules "$@"\n' > /opt/re-venv/bin/capa && \
    chmod 0755 /opt/re-venv/bin/capa && \
    ln -s /opt/re-venv/bin/vol /usr/local/bin/vol && \
    ln -s /opt/re-venv/bin/floss /usr/local/bin/floss && \
    ln -s /opt/re-venv/bin/olevba /usr/local/bin/olevba && \
    ln -s /opt/re-venv/bin/capa /usr/local/bin/capa && \
    printf 'export PATH=/opt/re-venv/bin:$PATH\n' > /etc/profile.d/re-venv.sh

# GEF, pinned release tag.
RUN git clone --depth 1 --branch ${GEF_VERSION} https://github.com/hugsy/gef /opt/gef && \
    rm -rf /opt/gef/.git

# Student user and working directory.
RUN useradd -m -u 1000 -s /bin/bash analyst && \
    echo 'analyst ALL=(ALL) NOPASSWD:ALL' > /etc/sudoers.d/analyst && chmod 0440 /etc/sudoers.d/analyst && \
    mkdir -p /workspace && chown analyst:analyst /workspace
COPY --chown=analyst:analyst gdbinit /home/analyst/.gdbinit

# Wrapper scripts (re-*).
COPY bin/ /usr/local/bin/
RUN rm -f /usr/local/bin/.keep && \
    find /usr/local/bin -maxdepth 1 -name 're-*' -exec sed -i 's/\r$//' {} + -exec chmod 0755 {} +

USER analyst
WORKDIR /workspace
CMD ["bash", "-l"]

LABEL org.opencontainers.image.title="re-base" \
      org.opencontainers.image.description="CYB307 reverse-engineering command-line workbench (Kali)" \
      org.opencontainers.image.source="https://github.com/ADCI-Perth/reverse-engineering-docker-labs" \
      org.opencontainers.image.licenses="MIT"
