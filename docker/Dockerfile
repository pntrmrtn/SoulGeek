# SoulGeek – webes változat (Docker, Unraid)
# A szerver kész csomagját (server.tar.gz) a GitHub-kiadásból veszi, a Sockseek letöltőmotort és az ffmpeg-et
# (YouTube-ról letöltött hang MP3-ba alakításához) a saját oldalukról. A yt-dlp és a Deno első használatkor a /config/tools mappába töltődik.
FROM mcr.microsoft.com/dotnet/aspnet:8.0

ARG VERSION=dev
ARG ENGINE_VER=3.0.6

LABEL org.opencontainers.image.title="SoulGeek" \
      org.opencontainers.image.description="Lejátszási listák letöltése Soulseekről, böngészőből kezelhető felülettel" \
      org.opencontainers.image.version="${VERSION}" \
      org.opencontainers.image.licenses="AGPL-3.0-only (Sockseek motor)"

RUN apt-get update \
 && apt-get install -y --no-install-recommends curl ca-certificates tzdata xz-utils \
 && rm -rf /var/lib/apt/lists/*

WORKDIR /app
COPY server.tar.gz /tmp/server.tar.gz
COPY entrypoint.sh /entrypoint.sh
RUN set -eux; \
    tar -xzf /tmp/server.tar.gz -C /app; rm /tmp/server.tar.gz; \
    mkdir -p /tmp/engine; \
    curl -fsSL "https://github.com/fiso64/sockseek/releases/download/v${ENGINE_VER}/sockseek_${ENGINE_VER}_linux-x64.tar.gz" | tar -xz -C /tmp/engine; \
    cp "$(find /tmp/engine -type f -name sockseek | head -n 1)" /app/sockseek; \
    lic="$(find /tmp/engine -type f -name LICENSE | head -n 1)"; if [ -n "$lic" ]; then cp "$lic" /app/Sockseek-LICENSE.txt; fi; \
    rm -rf /tmp/engine; \
    mkdir -p /tmp/ff; \
    curl -fsSL "https://github.com/yt-dlp/FFmpeg-Builds/releases/download/latest/ffmpeg-master-latest-linux64-gpl.tar.xz" | tar -xJ -C /tmp/ff; \
    cp "$(find /tmp/ff -type f -name ffmpeg | head -n 1)" /usr/local/bin/ffmpeg; \
    cp "$(find /tmp/ff -type f -name ffprobe | head -n 1)" /usr/local/bin/ffprobe; \
    chmod +x /usr/local/bin/ffmpeg /usr/local/bin/ffprobe; \
    rm -rf /tmp/ff; \
    chmod +x /app/sockseek /entrypoint.sh

ENV SOULGEEK_CONFIG=/config \
    SOULGEEK_MUSIC=/music \
    SOULGEEK_ENGINE=/app/sockseek \
    SOULGEEK_UPNP=0 \
    ASPNETCORE_URLS=http://+:8080 \
    DOTNET_RUNNING_IN_CONTAINER=true \
    PUID=99 PGID=100 UMASK=002

EXPOSE 8080 50300
VOLUME ["/config", "/music"]
HEALTHCHECK --interval=60s --timeout=5s --start-period=20s CMD curl -fs http://localhost:8080/api/ping || exit 1
ENTRYPOINT ["/entrypoint.sh"]
