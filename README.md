# SoulGeek

Lejátszási lista (YouTube, Spotify, Apple Music, szövegfájl) számait megkeresi a Soulseeken, és letölti a választott mappába, átnevezve és felcímkézve. Ami a Soulseeken nincs meg, azt a YouTube-ról is letöltheti, MP3 320-ba alakítva. Nem hivatalos program, a Soulseekhez és a YouTube-hoz nincs köze.

Finds the tracks of a playlist on Soulseek and downloads them to a folder you choose, renamed and tagged. Tracks that aren't on Soulseek can come from YouTube, converted to MP3 320. Unofficial, not affiliated with Soulseek or YouTube.

## Letöltés – Download

A legfrissebb változat: **[Releases → Latest](https://github.com/pntrmrtn/SoulGeek/releases/latest)**

- **Mac** (Apple Silicon, macOS 14+): `SoulGeek-x.y.dmg`
- **Windows** (10/11, 64 bit): `SoulGeek-x.y-win.zip`
- **Docker / Unraid**: `ghcr.io/pntrmrtn/soulgeek:latest` (lent / below)

## Docker / Unraid

Böngészőből kezelhető változat. – A version you use from the browser.

**Unraid, sablonnal – with the template:** Docker fül → alul a *Template repositories* mezőbe: `https://github.com/pntrmrtn/SoulGeek`, Save. Utána *Add Container* → Template: *SoulGeek*.
Docker tab → *Template repositories* at the bottom: `https://github.com/pntrmrtn/SoulGeek`, Save. Then *Add Container* → Template: *SoulGeek*.

**Kézzel – manually:**

| | Konténer – Container | Alapérték – Default |
|---|---|---|
| Kép – Image | | `ghcr.io/pntrmrtn/soulgeek:latest` |
| Webes felület – Web UI | `8080/tcp` | `8080` |
| Soulseek | `50300/tcp` | `50300` (a gazdagépen is ugyanez – same on the host) |
| Zene – Music | `/music` | `/mnt/user/music` |
| Beállítások – Config | `/config` | `/mnt/user/appdata/soulgeek` |
| `WEBUI_PASSWORD` | ha megadod, jelszót kér – asks for it if set | |
| `PUID` / `PGID` / `UMASK` | | `99` / `100` / `002` |

```
docker run -d --name soulgeek -p 8080:8080 -p 50300:50300 \
  -v /mnt/user/music:/music -v /mnt/user/appdata/soulgeek:/config \
  ghcr.io/pntrmrtn/soulgeek:latest
```

Utána: `http://<szerver>:8080`. A routeren az 50300-as TCP portot irányítsd a szerverre, különben kevesebb találat jön.
Then open `http://<server>:8080`. Forward TCP port 50300 to the server on your router, otherwise fewer results come in.

**Frissítés – Updates:** Unraid Docker fül → *Check for Updates* → *Apply Update*. A felület jobb alsó sarkában jelzi, ha van új változat. – The interface shows when a new version is out.

## Licenc – License

A letöltést a [Sockseek](https://github.com/fiso64/sockseek) motor végzi (GNU AGPL v3). – Downloads are handled by the Sockseek engine (GNU AGPL v3).
A YouTube-os letöltéshez: [yt-dlp](https://github.com/yt-dlp/yt-dlp) (Unlicense), [Deno](https://github.com/denoland/deno) (MIT) és [ffmpeg](https://ffmpeg.org) (GPL; a Docker-képben a [yt-dlp/FFmpeg-Builds](https://github.com/yt-dlp/FFmpeg-Builds) változata). – For YouTube downloads: yt-dlp, Deno and ffmpeg (the Docker image includes the yt-dlp/FFmpeg-Builds build).
Amit letöltesz, azért te felelsz. – You are responsible for what you download.
