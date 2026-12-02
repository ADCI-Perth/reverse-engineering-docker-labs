# syntax=docker/dockerfile:1
# re-ghidra: Ghidra on a browser desktop (KasmVNC) for CYB307.
# Open http://localhost:3070 (compose maps host 3070 -> container 3000).
# Builds for linux/amd64 and linux/arm64. Ghidra ships no Linux arm64 natives, so on arm64
# the decompiler/sleigh natives are compiled from the release itself in the "natives" stage.

# Ghidra 12.2 (released 2026-10-22). SHA256 from the GitHub release page.
ARG GHIDRA_VERSION=12.2
ARG GHIDRA_ZIP=ghidra_12.2_PUBLIC_20261016.zip
ARG GHIDRA_SHA256=2c2cd776db3c1f6a097ba418922378ac3649cadd5e844a6f5f088ae628a7be67
# Ghidra 12.x needs JDK 25 (application.java.min=25).
ARG JDK_PACKAGE=temurin-25-jdk

# ---- download + verify Ghidra (architecture-independent, runs on the build host's arch)
FROM --platform=$BUILDPLATFORM debian:bookworm-slim AS ghidra
ARG GHIDRA_VERSION
ARG GHIDRA_ZIP
ARG GHIDRA_SHA256
RUN set -eux; \
    apt-get update; \
    apt-get install -y --no-install-recommends ca-certificates curl unzip; \
    curl -fsSL -o /tmp/ghidra.zip \
      "https://github.com/NationalSecurityAgency/ghidra/releases/download/Ghidra_${GHIDRA_VERSION}_build/${GHIDRA_ZIP}"; \
    echo "${GHIDRA_SHA256}  /tmp/ghidra.zip" | sha256sum -c -; \
    unzip -q /tmp/ghidra.zip -d /tmp/unz; \
    mv /tmp/unz/ghidra_* /opt/ghidra; \
    # source archives are not needed to run Ghidra
    find /opt/ghidra -name '*-src.zip' -delete; \
    rm -rf /tmp/ghidra.zip /tmp/unz /var/lib/apt/lists/*

# ---- runtime base: KasmVNC desktop + Temurin JDK (Adoptium publishes amd64 and arm64 for bookworm)
FROM lscr.io/linuxserver/baseimage-kasmvnc:debianbookworm AS base
ARG JDK_PACKAGE
RUN set -eux; \
    apt-get update; \
    apt-get install -y --no-install-recommends ca-certificates curl gnupg; \
    curl -fsSL https://packages.adoptium.net/artifactory/api/gpg/key/public \
      | gpg --dearmor -o /usr/share/keyrings/adoptium.gpg; \
    echo "deb [signed-by=/usr/share/keyrings/adoptium.gpg] https://packages.adoptium.net/artifactory/deb bookworm main" \
      > /etc/apt/sources.list.d/adoptium.list; \
    apt-get update; \
    # the JDK's postinst registers man pages via update-alternatives; the base image lacks man1
    mkdir -p /usr/share/man/man1; \
    apt-get install -y --no-install-recommends "${JDK_PACKAGE}" \
      fontconfig fonts-dejavu-core libxtst6 libxi6 libxrender1; \
    apt-get clean; rm -rf /var/lib/apt/lists/*

# ---- arm64 only: build Linux arm64 natives from the release. A no-op on amd64.
# Results land in /natives/<module path>/os/linux_arm_64 and are copied over /opt/ghidra.
FROM base AS natives
ARG TARGETARCH
# Parallel compile jobs. Gradle defaults to one per CPU, which runs out of memory on small
# builders (e.g. a 2 GB Docker Desktop VM emulating arm64 under QEMU).
ARG NATIVE_BUILD_WORKERS=2
RUN --mount=type=bind,from=ghidra,source=/opt/ghidra,target=/opt/ghidra,rw \
    set -eux; \
    mkdir -p /natives; \
    if [ "${TARGETARCH}" = "arm64" ]; then \
      apt-get update; \
      apt-get install -y --no-install-recommends gcc g++ make; \
      cd /opt/ghidra/support/gradle; \
      ./gradlew --no-daemon --max-workers="${NATIVE_BUILD_WORKERS}" \
        -Dorg.gradle.jvmargs=-Xmx768m buildNatives; \
      cd /opt/ghidra; \
      # The release ships no linux_arm_64 dirs, so every one present now was just built.
      # Accept both <module>/build/os/linux_arm_64 and <module>/os/linux_arm_64.
      found=0; \
      for d in $(find . -type d -path '*/os/linux_arm_64'); do \
        mod="${d%/os/linux_arm_64}"; \
        mod="${mod%/build}"; \
        mkdir -p "/natives/${mod}/os/linux_arm_64"; \
        cp -a "$d/." "/natives/${mod}/os/linux_arm_64/"; \
        found=1; \
      done; \
      [ "$found" = 1 ]; \
      find /natives -type f; \
      test -x /natives/Ghidra/Features/Decompiler/os/linux_arm_64/decompile; \
      test -x /natives/Ghidra/Features/Decompiler/os/linux_arm_64/sleigh; \
    fi

# Export-only stage for checking the natives (docker buildx build --target natives-export
# -o type=local,dest=DIR). Not part of the final image.
FROM scratch AS natives-export
COPY --from=natives /natives/ /

# ---- final image
FROM base
LABEL org.opencontainers.image.title="re-ghidra" \
      org.opencontainers.image.description="CYB307 Ghidra in the browser (KasmVNC)" \
      org.opencontainers.image.source="https://github.com/ADCI-Perth/reverse-engineering-docker-labs" \
      org.opencontainers.image.licenses="MIT"
# PUID/PGID 1000: the desktop user "abc" matches the workbench's uid 1000 on /workspace.
# START_DOCKER=false: the base image can run Docker-in-Docker; we never want it.
ENV TITLE="CYB307 Ghidra" \
    PUID=1000 \
    PGID=1000 \
    START_DOCKER=false
COPY --from=ghidra /opt/ghidra /opt/ghidra
COPY --from=natives /natives/ /opt/ghidra/
COPY root/ /
# The base openbox config maximises every window. With no taskbar, Ghidra's CodeBrowser then hides
# the Project window (where File > New Project lives), so let windows open at their normal size.
# root/defaults/menu.xml adds a "Ghidra" item to the right-click menu to relaunch it if closed.
RUN set -eux; \
    sed -i 's#<application class="\*"><maximized>yes</maximized></application>##' /etc/xdg/openbox/rc.xml; \
    if grep -q '<maximized>yes</maximized>' /etc/xdg/openbox/rc.xml; then exit 1; fi; \
    ln -s /opt/ghidra/ghidraRun /usr/local/bin/ghidraRun; \
    ln -s /opt/ghidra/support/analyzeHeadless /usr/local/bin/analyzeHeadless; \
    chmod 0755 /defaults/autostart; \
    mkdir -p /workspace; \
    chown 1000:1000 /workspace
# Student binaries are mounted at /workspace (shared with the re-base workbench).
# KasmVNC serves http on 3000 (and https on 3001).
EXPOSE 3000
