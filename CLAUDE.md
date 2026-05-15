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
