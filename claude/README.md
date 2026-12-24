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

This is my filled-in profile for
[claude-dotfiles](https://github.com/joesanford/claude-dotfiles), which
supplies the installer, hooks and `sync-check`. `provision.sh` clones it and
runs its `install.sh`. To do only this part:

```sh
git clone git@github.com:joesanford/claude-dotfiles.git ~/workspace/claude/dotfiles
mkdir -p ~/.config/claude-dotfiles && ln -sfn ~/workspace/dotfiles/claude-dotfiles/config ~/.config/claude-dotfiles/config
~/workspace/claude/dotfiles/install.sh
```

After that, the hooks keep both repos pulled on every machine.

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
