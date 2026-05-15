# Memory system

Claude Code has a built-in auto-memory feature: a file-based store at
`~/.claude/projects/<encoded-cwd>/memory/` that Claude reads on every
turn and writes to when it learns something worth remembering across
conversations.

The feature is provided by Claude Code. What this directory documents
is the **discipline** I use on top of it — how I organize, name, and
prune entries so the store stays useful instead of bloating into noise.

## File layout

```
~/.claude/projects/<encoded-cwd>/memory/
├── MEMORY.md             # one-line index, always loaded into context
├── user_role.md          # who I am, role, expertise
├── feedback_*.md         # corrections + validated approaches
├── project_*.md          # current initiatives, deadlines, who's doing what
└── reference_*.md        # pointers to external systems (Linear, Slack, dashboards)
```

`MEMORY.md` is an index, not a memory — every line is `- [Title](file.md) — one-line hook`.
Keep it under ~150 chars per line so it fits in the context window.

## The four types

| Type | Captures | Example |
|------|----------|---------|
| **user** | Role, expertise, preferences | "Senior Go dev, new to React side of this repo" |
| **feedback** | Corrections AND validated approaches | "Integration tests must hit real DB, not mocks (prior incident)" |
| **project** | Initiatives, deadlines, motivations | "Auth rewrite is compliance-driven, not tech-debt" |
| **reference** | Where to look in external systems | "Pipeline bugs tracked in Linear project INGEST" |

The non-obvious one is **feedback**. It's tempting to only save
corrections ("don't do X"). Save validations too ("yes, exactly that")
— otherwise Claude learns to avoid past mistakes but drifts away from
approaches you've already endorsed.

## Frontmatter shape

```markdown
---
name: short-kebab-case-slug
description: one-line summary used to decide relevance in future conversations
metadata:
  type: feedback   # user | feedback | project | reference
---

Lead with the rule or fact.

**Why:** the reason — often a past incident or strong preference.
**How to apply:** when/where this guidance should kick in.

Link related memories with [[their-name]].
```

The `Why:` and `How to apply:` lines matter — they let Claude judge
edge cases instead of blindly applying the rule.

## What NOT to save

These don't belong in memory even if you're tempted:

- Code patterns, conventions, file paths — derivable from the repo
- Git history, who-changed-what — `git log` / `git blame` are authoritative
- Debugging fixes — the fix is in the code; the commit message has the context
- Anything already in `CLAUDE.md`
- Ephemeral task state — that's what TodoWrite / plans are for

When someone asks Claude to "save a summary of what we just did," push
back: ask what was *surprising* or *non-obvious*. That's the part worth
keeping.

## Pruning

Memories rot. Project files go stale when the project ships; references
break when a dashboard moves. Two habits keep the store healthy:

1. When Claude recalls a memory that turns out wrong, update or delete
   it in the same turn — don't just route around it.
2. Periodically (~monthly) skim `MEMORY.md` and ask "still true?" for
   each line. Anything stale, fix the entry or remove it.

## Examples

See the sibling files in this directory:

- `user_role.example.md` — a user memory
- `feedback_testing.example.md` — a feedback memory with Why/How-to-apply
- `project_migration.example.md` — a project memory with a deadline
- `reference_linear.example.md` — a pointer to an external system
