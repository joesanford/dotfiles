# Servers in detail

No secrets in this file; it says where they live.

## antares (Unraid)

- `ssh root@antares` (LAN 192.168.4.88, Tailscale 100.81.51.26). Logging in
  as joe is denied.
- Containers are Unraid templates in
  `/boot/config/plugins/dockerMan/templates-user/my-<name>.xml`. Unraid
  removes custom Docker networks, so apps reach each other at 192.168.4.88.
- **Storage**: array disk1-4 (~18 TB) plus a 466 GB cache pool. The `media`
  share is cache then array (`/boot/config/shares/media.cfg`), the cache
  keeps 50 GB free, and the mover runs every 3 h. Share changes need an array
  stop/start. A full cache breaks Jellyfin (5xx) and pauses the BlueBubbles
  macOS VM; only a container restart resumes it.
- **Media**: `/mnt/user/media`, mounted as `/data` in the *arr apps:
  downloads in `/data/torrents/{movies,tv}`, libraries `/data/movies` and
  `/data/tv` (hardlinks). Jellyfin sees `/data/movies` and `/data/tvshows`.
- **Download stack**: gluetun (ProtonVPN WireGuard, port forwarding) with
  qBittorrent inside it (WebUI on 8080, password in
  `/mnt/user/appdata/qbittorrent/webui-password`); prowlarr 9696 (with
  FlareSolverr 8191), sonarr 8989, radarr 7878, bazarr 6767, seerr 5055.
  `arr-autoimport` (script in `/mnt/user/appdata/arr-autoimport/`) imports
  torrents added without a category every 2 min.
- **Never push a multi-season pack through Sonarr's grab**: it once mapped a
  12-season pack to S01 and deleted all the data. Add it to qBittorrent under
  `/data/torrents/tv` and use manual import with `importMode: copy`.
- **Jellyfin**: `http://100.81.51.26:8096`. Radarr and Sonarr trigger a
  library refresh on import.
- **neko** (shared Firefox for BBS): `http://100.81.51.26:8090`, passwords in
  `/mnt/user/appdata/neko/{user,admin}-password`.
- **watch-party-proxy**: SOCKS5 proxy for BBS, password in
  `/mnt/user/appdata/watch-party-proxy/password`.
- Also: BlueBubbles (macOS VM, disk in `appdata/docker-osx`), Home Assistant,
  mediamtx, Grafana + telegraf + HDDTemp, duckdns, tally-light-poller.
- Docker health checks need `/run/user/0`, which is lost on reboot unless
  it's created in `/boot/config/go`.

## Bluehost VPS

- `ssh joe@hnf.rej.mybluehost.me` (hostname `hal-server-881234`, Debian 13,
  Tailscale 100.91.85.6). joe is in the docker group; deploy as joe.
- **Disk was 100% full on 2026-11-26** (868 MB free of 99 GB). Check
  `docker system df` and logs before deploying.
- Caddy (`caddy-caddy-1`) fronts everything; config lives in
  `~/workspace/caddy` (`sites/*.caddy`).
- **BBS** in `/opt/watch-party` (Compose project keeps the old name):
  `watch-party-app-1`, `watch-party-browser-turn-1` (coturn),
  `watch-party-pot-provider-1`. Secrets in `/opt/watch-party/.env` and
  `/opt/watch-party/data/config/cookies.txt`.
- Before any deploy: `git fetch`, and the local tree must be at or ahead of
  `origin/main`. A stale deploy from pollux once rolled the server back.
