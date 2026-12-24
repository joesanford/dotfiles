# Machines, network and servers

Machines are named after stars. Everything is on Tailscale (tailnet owned by
the user's account); use the Tailscale IPs or `.local` names.

| Name | What | Tailscale | Notes |
|---|---|---|---|
| **tau-ceti** | Desktop, CachyOS, KDE Plasma 6 (Wayland) | 100.96.9.40 | Main gaming and streaming box |
| **pollux** | Laptop, Framework 13 Pro, CachyOS, KDE | 100.99.57.119 | `pollux.local` |
| **antares** | Home server, **Unraid** | 100.81.51.26 | LAN 192.168.4.88, `ssh root@antares` |
| **Bluehost VPS** | Debian 13 server | 100.91.85.6 (`watch-party-server`) | `ssh joe@hnf.rej.mybluehost.me` |
| **aldebaran** | iPhone | (shows as `iphone182`) | Claude app only, no shell |
| **altair** | Bambu P1S 3D printer | none | LAN 192.168.4.101, LAN mode from OrcaSlicer |
| macbook-pro | Old Mac | offline since mid-2026 | |

## tau-ceti

- AMD Ryzen 7 9800X3D (8c/16t), 32 GB RAM, **Radeon RX 9070-series (Navi
  48), 16 GB VRAM**, plus the iGPU (Radeon 610M).
- Disks: 1 TB WD SN850X, 1 TB Samsung 970 EVO, 2 TB Samsung 870 EVO.
- Displays: LG ultrawide 3840×1600 @ 144 Hz (DP-3, scale 1, priority 1,
  at 0,1440), Dell S2725DSM 2560×1440 @ 144 Hz portrait to its right (DP-2,
  scale 1, priority 2, at 3840,945) and a second S2725DSM landscape centered
  above the ultrawide (DP-1, scale 1, priority 3, at 640,0).
  The portrait Dell's top sits 495 px above the ultrawide's, tuned by eye so
  windows line up across the physical bezels. KDE's display page can't type
  exact positions; use `kscreen-doctor output.DP-3.position.0,1440` etc.
- Games through Steam/Proton (CS2, Civ VI) and WoW: Forever under Wine.
- Xwayland scale set to 1 (2026-11-26) so X11 games see the real 3840×1600
  instead of 6528×2720. Note `kwinrc` is shared through dotfiles.
- Wake-on-LAN: `wake tau-ceti` (wired enp10s0, MAC 30:56:0f:24:b5:86).
- **Claude speaks its replies here.** `bin/claude-speak` runs on Stop and
  PreToolUse (Piper, `en_US-amy-medium`; speed is `--length-scale`, lower is
  faster). Controls: `tts stop|pause|resume|mute|unmute`. `provision.sh`
  installs it, the model and the hooks; pollux hasn't been provisioned yet.
- **Audio**: Arctis 7 is the Discord/default mic. Scarlett 2i2 4th Gen
  (USB port, plus its own 5V supply in the 5V DC port) with a Shure MV7X
  on input 2; keep 48V off (it buzzes). The UGREEN 2-in-7-out USB switch
  (Genesys hub chips) drops the Scarlett under load; direct to the PC it's
  stable (2026-12-18). Ordered (2026-12-20): Plugable
  USB3-SWITCH2 (no hub chip, button on the unit) feeding a Plugable
  USB3-HUB7C (VIA VL817, powered). Verify with `lsusb` and a load test.

## pollux

- AMD Ryzen AI 7 350 (Radeon 860M), 32 GB RAM, 1 TB WD SN850X.
- Wi-Fi is MediaTek MT7925 (`mt7925e`): keep power save off on the `tubies`
  profile (`nmcli connection modify tubies wifi.powersave 2`).
- Known issue: a single USB-C cable to the ultrawide (video + the monitor's
  USB hub) drops mouse/keyboard. That's an open AMD Ryzen AI 300 USB4 bug.
  The fix is a separate USB cable, as tau-ceti uses. The monitor hub is also
  a KVM shared with tau-ceti.
- OrcaSlicer (flatpak) for the printer.

## antares (summary; details in `servers.md`)

Unraid on a Ryzen 7 3700X, 32 GB RAM, Intel Arc A310 (Jellyfin QuickSync).
~18 TB array plus a 466 GB cache pool. Runs Jellyfin, the *arr stack behind
gluetun/ProtonVPN, qBittorrent, Seerr, BlueBubbles (macOS VM for iMessage),
Home Assistant, neko, mediamtx, Grafana/telegraf, duckdns, the BBS SOCKS
proxy and the tally-light poller.

## Bluehost VPS (summary; details in `servers.md`)

4 vCPU, 8 GB RAM, 99 GB disk. Docker: shared Caddy (config in
`~/workspace/caddy`), the Booshi Broadcasting Service app, coturn and a
yt-dlp PO-token provider. Deploy as `joe`, not root.

## Network and domains

- Home LAN 192.168.4.0/22 on an **eero** mesh; Wi-Fi SSID `tubies`.
  DHCP reservations are made in the eero app.
- Domain **booshi.net** (DNS on Cloudflare): `bbs.booshi.net` (BBS app),
  `requests.booshi.net` (Seerr), `torrents.booshi.net` (qBittorrent behind
  basic auth), `wp.booshi.net`. All are served by the Bluehost Caddy,
  proxying to antares over Tailscale where needed.
- **golfha.us** / `dev.golfha.us`: Golf Haus on Vercel.
- Seedbox on Feral Hosting (`aphrodite.feralhosting.com`).
