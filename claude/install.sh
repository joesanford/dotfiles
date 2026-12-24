#!/usr/bin/env bash
set -euo pipefail

kit="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
. "$kit/bin/_claude-dotfiles-common"
command -v jq >/dev/null || { echo "Needs jq." >&2; exit 1; }
stamp=$(date +%Y%m%d%H%M%S)
tilde='~'  # bash would expand a literal ~ in the substitutions below

# A config kept next to the kit (in dotfiles) is linked into place.
if [ -f "$kit/config" ] && [ "$(readlink -f "$CLAUDE_DOTFILES_CONFIG")" != "$kit/config" ]; then
  mkdir -p "$(dirname "$CLAUDE_DOTFILES_CONFIG")"
  [ -e "$CLAUDE_DOTFILES_CONFIG" ] && [ ! -L "$CLAUDE_DOTFILES_CONFIG" ] && mv "$CLAUDE_DOTFILES_CONFIG" "$CLAUDE_DOTFILES_CONFIG.bak.$stamp"
  ln -sfn "$kit/config" "$CLAUDE_DOTFILES_CONFIG"
  echo "Linked $CLAUDE_DOTFILES_CONFIG"
  . "$CLAUDE_DOTFILES_CONFIG"
elif [ ! -f "$CLAUDE_DOTFILES_CONFIG" ]; then
  mkdir -p "$(dirname "$CLAUDE_DOTFILES_CONFIG")"
  cp "$kit/config.example" "$CLAUDE_DOTFILES_CONFIG"
  echo "Created $CLAUDE_DOTFILES_CONFIG"
  . "$CLAUDE_DOTFILES_CONFIG"
fi
[ -n "$PROFILE_DIR" ] || { echo "Set PROFILE_DIR in $CLAUDE_DOTFILES_CONFIG" >&2; exit 1; }
if [ ! -e "$PROFILE_DIR/CLAUDE.md" ]; then
  mkdir -p "$PROFILE_DIR"
  cp -rn "$kit/templates/profile/." "$PROFILE_DIR/"
  echo "Copied templates to $PROFILE_DIR"
fi

mkdir -p "$HOME/.claude"
target="$HOME/.claude/CLAUDE.md"
line="@${PROFILE_DIR/#$HOME/$tilde}/CLAUDE.md"
if [ -f "$target" ] && grep -qxF "$line" "$target"; then
  :
elif [ -s "$target" ]; then
  cp "$target" "$target.bak.$stamp"
  { printf '%s\n\n' "$line"; cat "$target.bak.$stamp"; } > "$target.new"
  mv "$target.new" "$target"
  echo "Updated $target (backup: $target.bak.$stamp)"
else
  printf '%s\n' "$line" > "$target"
  echo "Created $target"
fi

mkdir -p "$HOME/.local/bin"
for f in "$kit"/bin/*; do
  name=$(basename "$f")
  [ "${name#_}" != "$name" ] && continue
  ln -sfn "$f" "$HOME/.local/bin/$name"
done

settings="$HOME/.claude/settings.json"
had_settings=1
[ -s "$settings" ] || { echo '{}' > "$settings"; had_settings=; }
hook="${kit/#$HOME/$tilde}/bin/claude-autosync"
new=$(jq --arg s "$hook start" --arg h "$hook hourly" '
  def strip: map(select(any(.hooks[]?; (.command // "") | test("claude-autosync|dotfiles-autosync")) | not));
  .hooks.SessionStart = ((.hooks.SessionStart // []) | strip) + [{hooks: [{type: "command", command: $s, timeout: 30}]}] |
  .hooks.UserPromptSubmit = ((.hooks.UserPromptSubmit // []) | strip) + [{hooks: [{type: "command", command: $h, timeout: 45}]}]
' "$settings")
if [ "$new" != "$(jq . "$settings")" ]; then
  [ -n "$had_settings" ] && cp "$settings" "$settings.bak.$stamp"
  printf '%s\n' "$new" > "$settings"
  echo "Added hooks to $settings"
fi

echo "Done. Run sync-check."
