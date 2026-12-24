# Projects

Repos are on GitHub under `joesanford` and checked out in `~/workspace` on
whichever machine is in use. Each repo's own CLAUDE.md has the details; this
is the map.

| Project | Repo | What | Where |
|---|---|---|---|
| Booshi Broadcasting Service (BBS) | `booshi-broadcasting-service` | Discord Activity watch party: Vite/TS client, Node server, neko, Jellyfin. `bbs.booshi.net` | pollux + tau-ceti, deploys to Bluehost |
| Golf Haus | `golf-haus-score-app` | Multi-tenant golf scoring, pairings and betting. Next.js 16, Prisma 7, Neon, Pusher, Vercel. `golfha.us` | pollux |
| caddy | `caddy` | The Bluehost server's Caddy config | pollux |
| tally-light | `tally-light` | Stream tally light (poller runs on antares) | pollux |
| dotfiles | `dotfiles` (private) | zsh/tmux/vim/kitty/KDE configs, provisioning, sync scripts, and this Claude baseline in `claude/` | all |
| claude-dotfiles | `claude-dotfiles` (public) | Shareable kit behind `claude/`: profile templates, installer, `claude-autosync` hooks, `sync-check` | all |
| cv | `cv` | LaTeX resume (moderncv) | pollux |
| NES Ice Hockey lineup lab | `nes-ice-hockey-sim` | Which skater sizes win, from the real ROM in an emulator (Python, 6502). Report published as an artifact | tau-ceti |
| NES Golf RL | `nes-golf` | PPO agent learning NES Golf. Paused 2026-09-27 | tau-ceti |
| WoW ClaudeSync | (addon, not a repo) | Lua addon that dumps character state to `SavedVariables/ClaudeSync.lua` so Claude can answer quest/gear questions | WoW: Forever install |

## CLAUDE.md files

- Global: `~/.claude/CLAUDE.md` on each machine just imports `dotfiles/claude/CLAUDE.md`.
- Per project: `CLAUDE.md` at each repo root (BBS, Golf Haus with
  `AGENTS.md`, nes-ice-hockey-sim).
- Per-machine auto-memory: `~/.claude/projects/*/memory/`. Facts there
  that apply across machines should move into `dotfiles/claude/`.
