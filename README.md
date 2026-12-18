# learn

Claude Code learning sessions + Engram progress, synced between machines.

- `sessions/` – Claude Code transcripts + memory (linked into `~/.claude/projects/<this path>`)
- `engram/`   – Engram graphs, receipts, schedule (linked to `~/.claude/learning`)
- `.claude/settings.json` – hooks: `git pull` on session start, commit + push on session end

## New machine
    git clone git@github.com:adrianad/learn.git && cd learn
    ./setup.sh
    claude --continue      # or: claude --resume

Don't run sessions on two machines at the same time.

## Engram skills (vendored)
`/learn`, `/review`, `/coach` and the three Engram subagents ship with this repo, so they
work on any machine or cloud session without installing the plugin.

- `.claude/engram/` – copy of [nagisanzenin/engram](https://github.com/nagisanzenin/engram) v1.15.1 (`0590eb8`): skills, agents, `scripts/engram.py`, gold set
- `.claude/skills/*`, `.claude/agents/*` – symlinks into `.claude/engram/`
- `.claude/engram-env.sh` – SessionStart hook: exports `ENGRAM_ROOT`/`ENGRAM_HOME`, links `~/.claude/learning` → `engram/` if missing, prints due reviews

Update: re-copy `skills agents scripts/engram.py hooks/session-start.sh gold experiments` from a fresh engram clone.
If the engram plugin is also installed globally, the skills show up twice; uninstall one.
