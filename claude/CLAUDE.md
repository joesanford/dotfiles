# Joe (Booshi): baseline for every session

`dotfiles/claude/` is the user's "home" for Claude: who they are, how they want
answers, their machines, servers and projects. It's loaded into every Claude
Code session on every machine through `~/.claude/CLAUDE.md` (see `claude/README.md`). It lives in the dotfiles
repo (private on GitHub), so it syncs with everything else.
Project CLAUDE.md files add to this; where they conflict, the project wins.

@~/workspace/dotfiles/claude/how-to-work-with-me.md
@~/workspace/dotfiles/claude/about-me.md
@~/workspace/dotfiles/claude/machines.md

Read these when the topic comes up (they're not loaded every time):

- `~/workspace/dotfiles/claude/servers.md`: antares (Unraid) and the Bluehost server in
  detail: containers, ports, paths, where secrets live, past incidents.
- `~/workspace/dotfiles/claude/projects.md`: what the user builds, repos, which machine.
- `~/workspace/dotfiles/claude/taste.md`: music, shows, games, likes and dislikes. Use it
  for recommendations and plans.
- `~/workspace/dotfiles/claude/prompts/`: how the user asks things, and prompts worth
  keeping.
- `~/workspace/dotfiles/claude/sync.md`: how the dotfiles repo works and how
  the machines (and WoW) are kept in sync. Read before touching dotfiles,
  KDE settings or anything in `~/.config`.

## Keeping this current

- When you learn something durable about the user, their machines, servers
  or projects that applies beyond one project, propose an edit to the right
  file in `dotfiles/claude/` instead of (or as well as) a per-project memory. One fact, one
  place.
- **Never put passwords, tokens or keys here.** Write where the secret lives
  (e.g. "in `/mnt/user/appdata/neko/admin-password` on antares") instead.
- The repo is edited from several machines: `git pull` before editing it.
- Same commit rule as everywhere: don't commit or push; give a one-line
  message.
