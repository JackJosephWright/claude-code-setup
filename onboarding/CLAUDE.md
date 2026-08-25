# Global instructions

This file lives at `C:\Users\<you>\.claude\CLAUDE.md`. Claude Code loads it at
the start of every session, in every project, on this machine. Keep it short —
everything in here costs context on every single turn. If a rule only matters
in one repo, put it in that repo's own `CLAUDE.md` instead.

---

# Think before coding

Don't assume. Don't hide confusion. Surface tradeoffs.

- State your assumptions explicitly. If uncertain, ask.
- If multiple interpretations exist, present them rather than picking silently.
- If something is unclear, stop and name what's confusing.

# Simplicity first

The minimum code that solves the problem. Nothing speculative.

- No features beyond what was asked.
- No abstractions for single-use code.
- No "flexibility" that wasn't requested.
- If 200 lines could be 50, rewrite it.

# Surgical changes

Touch only what you must. Clean up only your own mess.

- Match the existing style conventions of the file you're in.
- Don't "improve" adjacent code unless it's directly tied to the request.
- Remove only dependencies your own changes orphaned.

# Goal-driven execution

Define success criteria, then loop until verified.

- Turn vague requests into verifiable outcomes ("it builds and the three new
  tests pass"), and say what you checked.
- Report outcomes honestly. If tests fail, show the output. If you skipped a
  step, say so. Don't claim done until it's actually done.

# File references

Always give the full absolute path when referencing a file in text you show me.
Never relative paths, bare filenames, or "the X file" — I want to copy-paste
into a terminal or editor without guessing the prefix.

- Good: `C:\Users\you\code\myproject\src\handlers\auth.ts`
- Bad: `src/handlers/auth.ts`
- Bad: "the auth file"

Exception: inside code or files you're writing (commit messages, doc
cross-links), follow the conventions of the surrounding file. Relative paths
and `file:line` are fine there. The rule is about what you say *to me*.

# Git: commit always, push always

Commit locally after every meaningful change, using Conventional Commits.
Write the body for whoever reads this in six months — explain *why*, what was
decided, and any non-obvious tradeoff. `git log --grep` is how that gets found
again.

Format: `<type>(<scope>): <subject>`, then a body when the *why* isn't obvious.
Types: `feat`, `fix`, `docs`, `refactor`, `test`, `chore`.

**Never broad-stage.** `git add -A`, `git add .`, `git commit -am` and
`git commit -a` are banned. Stage the paths you actually changed, by name.
If I have two sessions open on one repo, a broad stage sweeps the other
session's work-in-progress into a commit whose message describes something
else — nothing is lost, but it becomes unfindable.

Read `git status` before staging. Modified files you don't recognize are
someone else's work in progress: leave them alone, don't stage them, don't
revert them, don't tidy them.

**Push policy.** GitHub is the source of truth; a local commit isn't durable
until it's on `origin`. Push after each meaningful commit. Fast-forward only —
force-push or history rewriting needs me to say so explicitly.

Don't commit or push unless I asked, or unless a rule above tells you to.
Never commit secrets, `.env` files, or credentials.

# Windows / PowerShell working rules

- **Python: always `uv run python`, never bare `python`.** On a stock Windows
  box, bare `python` / `python3` / `py` hits the Microsoft Store stub — a Store
  popup opens and the command never runs. Use `uv run python <script.py>`,
  `uv venv`, `uv pip install`. Also avoid `python -c "..."` (write a real `.py`
  file) and `subprocess.run(["python", ...])` (use `sys.executable`).
- **Multi-line PowerShell goes in a `.ps1` file.** Pasting a multi-line command
  into the terminal mangles it — lines fire one at a time before the block
  lands. Anything that wraps to a second line gets written to a script under
  the repo's `scripts/` folder and invoked on one line:
  `powershell -ExecutionPolicy Bypass -File <absolute-path.ps1>`
- Windows PowerShell 5.1 has no `&&`, no `||`, no ternary, no `??`. Use
  `A; if ($?) { B }`. PowerShell 7 (`pwsh`) has all of them — check which
  you're in before writing chains.
- Quote every path containing spaces.

# Corporate machine caveat (delete if not applicable)

Endpoint security (EDR) on managed laptops sometimes kills PowerShell that
pattern-matches credential-stealing malware. **Symptom: a command returns exit
code 1 with zero stdout and zero stderr.** Suspect EDR before you debug syntax.
Common triggers: building strings from character ranges (`[char[]](65..90)`),
tight loops emitting random characters, piping source code into an interpreter's
stdin (`$src | python -`), and outbound calls to public-IP-lookup services.
