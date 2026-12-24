# Keeping the machines in sync

## How my dotfiles work

- Repo and where it's cloned:
- How files get into place (symlinks? copies? a tool like stow or chezmoi?):
- How to track a new file:
- Which apps rewrite their own config (and might replace a symlink with a
  real file):

## Per-machine settings in shared files

- 

## Tools

- `sync-check [host]`: read-only drift report (repos, your `check_*`
  functions, package differences with another machine).
- `claude-autosync`: Claude Code hooks. Pulls your repos at session start;
  once a session passes `INTERVAL`, the next prompt pulls them on every
  online machine in `HOSTS`. Fast-forward only, never touches uncommitted
  changes, silent when nothing changed.
