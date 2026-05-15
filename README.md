# claude-code-setup

My personal Claude Code configuration — engineering principles, status
line, and the memory-system discipline I've converged on after months
of daily use.

Nothing here is exotic. The value is the *philosophy*: keep CLAUDE.md
short and load-bearing, lean hard on the four-type memory system, and
prune ruthlessly so the context stays signal-rich.

## What's in here

```
.
├── CLAUDE.md                 # Global instructions — engineering principles
├── settings.json             # Claude Code settings (theme, statusline, perms)
├── statusline-command.sh     # Two-line statusline: CTX% + branch, model + cost
└── memory-examples/          # How I organize the auto-memory store
    ├── README.md             # Four memory types + pruning discipline
    ├── MEMORY.md.example     # The index file shape
    ├── user_role.example.md
    ├── feedback_testing.example.md
    ├── project_migration.example.md
    └── reference_linear.example.md
```

## Installation

This is one user's setup, not a tool. To adopt it:

1. **Engineering principles** — copy `CLAUDE.md` to `~/.claude/CLAUDE.md`
   (it becomes Claude's global instructions for every project on your
   machine).

2. **Settings** — merge `settings.json` into `~/.claude/settings.json`.
   The interesting bits are `permissions.defaultMode: "auto"` (fewer
   permission prompts) and the statusline wiring.

3. **Status line** — copy `statusline-command.sh` to
   `~/.claude/statusline-command.sh` and `chmod +x` it. You'll get a
   two-line bar showing context %, git branch, model, and cost per
   turn.

4. **Memory** — there's nothing to install. Claude Code's auto-memory
   feature creates `~/.claude/projects/<encoded-cwd>/memory/` on its
   own. Read `memory-examples/README.md` for the discipline I use to
   keep it useful.

## The CLAUDE.md philosophy

Five short sections, no clever tricks:

- **Think Before Coding** — surface assumptions, don't hide confusion
- **Simplicity First** — minimum code that solves the problem
- **Surgical Changes** — touch only what you must
- **Goal-Driven Execution** — define success, loop until verified
- **File References** — always absolute paths in user-facing text

The file-references rule is the one I keep being grateful I added.
Without it Claude defaults to relative paths in chat output ("edit
`src/foo.ts`") and I lose seconds re-grounding every time. Absolute
paths in *prose* (not in code or commit messages) means copy-paste
just works.

## The memory philosophy

Claude Code's auto-memory writes to a file-based store across
conversations. Out of the box it'll save anything plausibly useful,
which means it bloats fast.

The discipline that keeps it useful:

- **Four types, named in the filename.** `user_*`, `feedback_*`,
  `project_*`, `reference_*`. Glance at a filename, know what's
  inside.
- **Save validations, not just corrections.** "Yes, exactly that"
  matters as much as "no, don't do that."
- **Always include Why and How-to-apply.** Memories without the *why*
  rot into cargo-cult rules nobody can edge-case.
- **Prune monthly.** A stale project memory is worse than no memory.

Full details in `memory-examples/README.md`.

## License

MIT.
