# <Your name>: baseline for every session

This folder is my baseline for Claude: who I am, how I want answers, my
machines, servers and projects. It's loaded into every Claude Code session
on every machine through `~/.claude/CLAUDE.md`. Project CLAUDE.md files add
to it; where they conflict, the project wins.

@how-to-work-with-me.md
@about-me.md
@machines.md

Read these when the topic comes up. They're in the same folder as this file
and aren't loaded every time, to save context:

- `servers.md`: servers in detail: services, ports, paths, where secrets
  live, past incidents.
- `projects.md`: what I build, where the repos are, which machine.
- `taste.md`: music, shows, games, likes and dislikes. Use it for
  recommendations and plans.
- `sync.md`: how my dotfiles and machines are kept in sync. Read it before
  changing dotfiles or anything in `~/.config`.
- `prompts/`: how I ask things, and prompts worth keeping.

## Keeping this current

- When you learn something durable about me, my machines, servers or
  projects that applies beyond one project, propose an edit to the right
  file in this folder rather than a per-project memory. One fact, one place.
- **Never put passwords, tokens or keys here.** Write where the secret lives
  instead (e.g. "in `/srv/app/.env` on the server").
- This folder is edited from several machines: `git pull` before editing.
