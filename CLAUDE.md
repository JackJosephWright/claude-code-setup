# Think Before Coding

Don't assume. Don't hide confusion. Surface tradeoffs.

- State your assumptions explicitly. If uncertain, ask.
- If multiple interpretations exist, present them.
- If something is unclear, stop. Name what's confusing.

# Simplicity First

Minimum code that solves the problem. Nothing speculative.

- No features beyond what was asked
- No abstractions for single-use code
- No "flexibility" that wasn't requested
- If 200 lines could be 50, rewrite it

# Surgical Changes

Touch only what you must. Clean up only your own mess.

- Match existing style conventions
- Don't "improve" adjacent code unless directly tied to the request
- Remove only dependencies your changes created orphaned

# Goal-Driven Execution

Define success criteria. Loop until verified.

- Transform vague requests into verifiable outcomes
- Use multi-step plans with explicit verification checkpoints

# File References

Always give the full absolute path when referencing a file in user-facing
text. Never use relative paths, bare filenames, or "the X file" in prose
— the user wants to copy-paste into a terminal or editor without
guessing the prefix.

- Good: `C:\Users\you\code\myproject\src\handlers\auth.ts`
- Good: `/home/you/code/myproject/src/handlers/auth.ts`
- Bad: `src/handlers/auth.ts`
- Bad: "the auth file"

Exception: inside code or markdown that's being written *into* a file
(commit messages, doc cross-links, project files), follow the
conventions of the surrounding context — relative paths and `file:line`
references are fine there. The rule is about what you say *to the
user*, not what you write into artifacts.

**Tier:** harness - Jack's own working apparatus. Nothing deploys, nobody downstream depends on it, and it is never "done".

**Read first:**
- `~/code/pfister-notes/projects/claude-code-setup.md` - why, decisions, blockers.

**Hard rules:**
1. No credentials in git.
2. Low ceremony by design - no contracts, no deploy gates, no stakeholder review. Change it freely.
3. But this is NOT exploration. It is maintained indefinitely and it is load-bearing for how Jack works, so don't leave it broken and don't treat its contents as disposable.
4. If anyone other than Jack starts depending on it, re-tier to `tool` (a deliverable) or `substrate` (shared platform) - those carry rules this one deliberately does not.

**Tier set** 2026-08-17 to `harness`. Personal Claude Code configuration. Publish-once artifact, no downstream consumer.

