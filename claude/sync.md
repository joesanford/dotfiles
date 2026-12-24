# Keeping the machines in sync

## Dotfiles

- `~/workspace/dotfiles` (private), on every machine.
- `provision.sh` symlinks files and installs packages; everything it handles
  is in the arrays at its top. To track a file, add it to an array and move
  it into the repo.
- Symlinked, so apps and `kwriteconfig6` writing `~/.config` edit the repo
  directly.
- KDE sometimes replaces a symlink with a real file on save; `sync-check`
  catches it.

## Per-machine values in shared files

Flag these in diffs and ask which machine wins:

- `kwinrc` `[Xwayland] Scale`: tau-ceti 1, pollux 1.7.
- `kwinrc` `[Tiling][…][<monitor UUID>]`: per-monitor layouts.
- Panels: not shared as files any more (they're tied to screen numbers).
  `kde/topbar.ini` is the one top-bar template; `kde-topbars apply` builds
  it on every screen (weather on the primary only), `kde-topbars capture`
  saves the current primary bar as the new template. Each machine's
  `plasma-org.kde.plasma.desktop-appletsrc` and `plasmashellrc` are local.
- `kwinrc` `[NightColor]`: toggled around a KWin bug.

Possible fix (not done): shared KDE defaults via `XDG_CONFIG_DIRS`, local
`~/.config` files for overrides.

## Workflow

`git pull` → change → review diff → commit message for the user → other
machine pulls (apps restart; `plasmashell --replace` for panels).

## Tools

- `sync-check [host]`, `claude-autosync` (hooks): from
  `dotfiles/claude/bin/` (`claude/install.sh` links them and adds the
  hooks). Config: `dotfiles/claude/config`, linked to
  `~/.config/claude-dotfiles/config`.
- `wow-sync`: pulls WoW: Forever `Interface`, `WTF`, `Fonts` and WowUp's
  addon list from tau-ceti, then restores this machine's graphics cvars from
  `~/.config/wow-sync/<hostname>-graphics.txt` (`cvar<TAB>value`, `-`
  deletes). One-way: changes made on pollux get overwritten.
- `wake <host>`: Wake-on-LAN.

## Known drift (2026-11-26)

- Uncommitted KDE/GTK changes on both machines; 6 old stashes on tau-ceti.
- tau-ceti has leftover GNOME and Hyprland. pollux has gamescope, Lutris,
  Slack, Zed, TeX Live, RuneLite.
- Top-level `README.md` has an unresolved stash conflict.
