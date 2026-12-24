# claude/

My baseline for Claude: who I am, how I want answers, my machines, servers,
projects and taste. It lives in dotfiles so it syncs with everything else,
and it's loaded into every Claude Code session on every machine.

| File | Loaded |
|---|---|
| `CLAUDE.md` | Entry point, every session |
| `how-to-work-with-me.md` | Every session |
| `about-me.md` | Every session |
| `machines.md` | Every session |
| `servers.md` | When antares or Bluehost come up |
| `projects.md` | When projects come up |
| `sync.md` | Before touching dotfiles, `~/.config` or WoW sync |
| `taste.md` | For recommendations and plans |
| `prompts/` | How I ask, saved prompts |

The always-loaded files are kept short on purpose, since they cost context in
every session. Detail goes in the on-demand files.

## Set up a machine

This folder is both the profile and the kit that loads it. `provision.sh`
runs `install.sh`, or run it alone:

```sh
~/workspace/dotfiles/claude/install.sh
```

It:

- links `config` to `~/.config/claude-dotfiles/config` (`config.example` is
  the blank version);
- makes `~/.claude/CLAUDE.md` import `CLAUDE.md` here;
- links `bin/claude-autosync` and `bin/sync-check` into `~/.local/bin`;
- adds two hooks to `~/.claude/settings.json`: **SessionStart** pulls
  `REPOS` here; **UserPromptSubmit**, once a session is `INTERVAL` (1h) past
  its last check, pulls here and over SSH on every online machine in
  `HOSTS`. Fast-forward only; uncommitted changes are never touched. Silent
  unless something changed or a pull failed.

`sync-check [host]`: read-only report of repo state, the `check_*` functions
in `config`, and package differences with another machine.

`templates/profile/` is a blank profile, for starting someone else's.

## Phone (aldebaran)

The Claude iPhone app can't read files on disk, so the phone gets these files
from GitHub:

1. On claude.ai, make a Project called "Home".
2. In the Project's knowledge, add files from GitHub: the dotfiles repo, the
   `claude/` folder.
3. Chat in that Project from the phone. Press sync in the Project after
   pushing changes.

## Rules

- No passwords, tokens or keys: only where they live. The dotfiles repo must
  stay private on GitHub, since these files name hosts, IPs and paths.
- `git pull` before editing.
