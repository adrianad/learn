#!/usr/bin/env bash
# Run once per machine, from inside the cloned repo.
# Links Claude Code's session store and Engram data for THIS path into the repo.
set -euo pipefail
REPO="$(cd "$(dirname "$0")" && pwd)"
ENC="$(printf '%s' "$REPO" | sed 's#[/.]#-#g')"
CLAUDE="${CLAUDE_CONFIG_DIR:-$HOME/.claude}"

link() { # link <target-in-repo> <link-path>
  local target="$1" path="$2"
  mkdir -p "$(dirname "$path")"
  if [ -L "$path" ]; then ln -sfn "$target" "$path"
  elif [ -e "$path" ]; then
    if [ -z "$(ls -A "$path")" ]; then rmdir "$path"; ln -s "$target" "$path"
    else echo "ERROR: $path exists and is not empty/symlink. Move it away first." >&2; exit 1; fi
  else ln -s "$target" "$path"; fi
  echo "linked $path -> $target"
}

link "$REPO/sessions" "$CLAUDE/projects/$ENC"
link "$REPO/engram"   "$CLAUDE/learning"
echo "Done. Now run: cd $REPO && claude --continue   (or claude --resume)"
