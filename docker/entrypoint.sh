#!/bin/sh
# Az Unraid szokása szerint a fájlok a PUID/PGID felhasználóé lesznek (alapból nobody:users, 99:100).
set -e
umask "${UMASK:-002}"
mkdir -p /config /music
if [ "$(id -u)" = "0" ]; then
  chown -R "${PUID:-99}:${PGID:-100}" /config 2>/dev/null || true
  # a zenei mappának csak a teteje (a tartalmát nem bántjuk)
  chown "${PUID:-99}:${PGID:-100}" /music 2>/dev/null || true
  exec setpriv --reuid="${PUID:-99}" --regid="${PGID:-100}" --clear-groups env HOME=/config dotnet /app/SoulGeek.Server.dll
fi
exec env HOME=/config dotnet /app/SoulGeek.Server.dll
