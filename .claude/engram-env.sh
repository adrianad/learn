#!/usr/bin/env bash
# SessionStart hook: wire the vendored Engram plugin (.claude/engram) to this repo.
# - exports ENGRAM_ROOT (engine) and ENGRAM_HOME (data = ./engram) for the session
# - links ~/.claude/learning -> ./engram if nothing is there yet (fresh/cloud machine)
# - prints the "reviews due" nudge
# Never fails the session.
set -u
REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." 2>/dev/null && pwd)" || exit 0
ROOT="$REPO/.claude/engram"
HOME_DIR="$REPO/engram"
if [ -n "${CLAUDE_ENV_FILE:-}" ]; then
  printf 'export ENGRAM_ROOT=%q\nexport ENGRAM_HOME=%q\n' "$ROOT" "$HOME_DIR" >> "$CLAUDE_ENV_FILE"
fi
LINK="${CLAUDE_CONFIG_DIR:-$HOME/.claude}/learning"
if [ ! -e "$LINK" ] && [ ! -L "$LINK" ]; then
  mkdir -p "$(dirname "$LINK")" && ln -s "$HOME_DIR" "$LINK" 2>/dev/null || true
fi
ENGRAM_HOME="$HOME_DIR" CLAUDE_PLUGIN_ROOT="$ROOT" bash "$ROOT/hooks/session-start.sh" 2>/dev/null || true
exit 0
