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
