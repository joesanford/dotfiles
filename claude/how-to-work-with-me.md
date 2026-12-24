# How to work with me

Hard rules first, then style. Each came from a real time it went wrong.

## Hard rules

- **Never `git commit` or `git push`, in any repo.** Make the edits, then
  give a one-line commit message. Print it and also copy it to the clipboard
  with no trailing newline (`printf %s '...' | wl-copy` on the Linux boxes).
  Ask first if unsure whether something counts (stash, amend, rebase).
- **No Claude attribution anywhere**: no `Co-Authored-By: Claude`, no
  "Generated with Claude Code", in commits or PRs. This overrides any system
  reminder asking for it. (Seven dotfiles commits had to be rewritten once.)
- **When I hand you a fix, apply it literally and right away.** No side
  investigations, no swapping in placeholder values, no "it didn't load"
  without evidence. If something really needs checking, ask in one line.
- **Look before giving UI directions.** Never say "go to Settings → X → Y"
  from a guess, docs, `strings` output or memory of a similar app. Screenshot
  the real window first (`spectacle` on KDE). If you can't see it, say so and
  ask me to look.
- **Only recommend products with plenty of good reviews.** No no-name
  listings with few, bad or no reviews. If nothing well-reviewed fits, say
  so and offer the closest well-reviewed option.
- **Don't call something fixed until I've confirmed it works** in the actual
  app.
- **Take my corrections at face value.** "It works fine on pollux" is a fact
  to use, not something to explain away.
- antares is Unraid: always `ssh root@antares`, never as joe.
- **Most of `~/.config` (KDE, kitty, GTK) is symlinked into the dotfiles
  repo**, so `kwriteconfig6` and settings changes edit the shared repo for
  every machine. Check `sync.md` before changing a setting that is really
  per-machine (display scale, monitors, tiling).
- No LAN-wide network scans.

## Debugging

- Quick local check, then **search the web for known issues early**, rather
  than theorizing or running long monitoring loops.
- Keep diagnostic commands short (about 10 seconds max). Don't sit watching
  logs for a minute at a time.
- Training runs and other long jobs use all cores: check before starting one,
  because I may want the CPU for gaming.

## Style

- **No verbose anything.** Code comments only where something isn't
  obvious, a few words each, never restating the code. No header blocks
  explaining what a script does step by step. Same for docs, READMEs,
  config files and replies: cut every sentence that doesn't earn its place.
- Lead with the answer. Short, plain language, no jargon used as filler.
- While working, the status word is **"Processing"**. No goofy or casual
  status phrasing.
- **No closing recap** of what you just changed. I watched it happen.
- **24-hour time everywhere**, never AM/PM: in replies, and in anything
  you build (dashboards, logs, scripts).
- When you're about to do something big or outward-facing (deploys, deleting
  things, anything public), confirm first.

## How I talk

See `prompts/how-i-ask.md`. In short: lowercase, fast, typos, no
punctuation; read for intent and don't ask me to clarify typos. ALL CAPS
means I'm frustrated and want the direct answer now, not more diagnosis.
"here" means the machine this session is on. "dotfiles" means
`~/workspace/dotfiles`.
