# Claude Code on Windows — setup guide

Everything you need to go from a clean Windows laptop to running Claude Code
in PowerShell, with your work on GitHub and background agents working.

Follow it in order. Steps 1–4 are one-time. Step 5 onward is daily use.

Written against Claude Code 2.1.x on Windows 11.

---

## 0. Before you start

Two things that will save you an hour:

- **Use Windows Terminal**, not the old `cmd.exe` or the blue PowerShell
  window. Claude Code's interface needs a modern terminal. Windows Terminal
  ships with Windows 11; otherwise get it from the Microsoft Store.
- **You do not need local admin** for any of this. Every tool below installs
  per-user. If something demands admin, you've picked the wrong installer.

Open Windows Terminal and check which shell you're in:

    $PSVersionTable.PSVersion

`5.1.x` is Windows PowerShell (built in, fine to start with). `7.x` is
PowerShell 7 and is better — see step 1.

---

## 1. Install the base tools

All of these use `winget`, which is built into Windows 11. Run them one at a
time in PowerShell.

    winget install --id Microsoft.PowerShell -e
    winget install --id Git.Git -e
    winget install --id GitHub.cli -e
    winget install --id OpenJS.NodeJS.LTS -e
    winget install --id astral-sh.uv -e

What each one is for:

| Tool | Why you need it |
|---|---|
| **PowerShell 7** (`pwsh`) | Modern shell. Supports `&&` and friends. Set it as your Windows Terminal default. |
| **Git** | Version control. Claude Code leans on it constantly. |
| **GitHub CLI** (`gh`) | Authenticates you to GitHub and creates repos from the terminal. |
| **Node.js LTS** | Not required by Claude Code itself, but most tooling assumes it. |
| **uv** | Python runner. On Windows, bare `python` opens a Microsoft Store popup instead of running — `uv` is the fix. |

**Close and reopen your terminal** so the new PATH entries take effect, then
verify:

    git --version; gh --version; node --version; uv --version

If any of them says "not recognized", the PATH didn't refresh — reopen the
terminal again, or reboot.

---

## 2. Get on GitHub

### 2a. Create the account

Go to <https://github.com> and sign up. Use an email you'll keep. Turn on
two-factor authentication when it offers — it is far less painful to do now
than to be forced into later.

### 2b. Authenticate the CLI

    gh auth login

Answer the prompts:

- **What account?** → `GitHub.com`
- **Preferred protocol?** → `HTTPS`
- **Authenticate Git with your GitHub credentials?** → `Yes` ← *this is the
  important one; it stops Git asking for a password on every push*
- **How to authenticate?** → `Login with a web browser`

It shows an eight-character code, then opens your browser. Paste the code,
approve, come back. Verify:

    gh auth status

### 2c. Tell Git who you are

Every commit is stamped with these. Use the same email as your GitHub account
or your commits won't link to your profile.

    git config --global user.name "Your Name"
    git config --global user.email "you@example.com"
    git config --global init.defaultBranch main
    git config --global pull.rebase true

### 2d. Make your first repo

    mkdir $HOME\code\hello-claude
    cd $HOME\code\hello-claude
    git init
    "# hello-claude" | Out-File -Encoding utf8 README.md
    git add README.md
    git commit -m "init: first repo"
    gh repo create hello-claude --private --source=. --push

That last command creates the repo on GitHub *and* pushes to it. Run
`gh repo view --web` to see it in the browser.

> **Private by default.** Use `--private` unless you have decided the code
> should be public. You can flip it to public later; you cannot un-publish
> something that has already been indexed.

---

## 3. Install Claude Code

One command, no admin needed:

    irm https://claude.ai/install.ps1 | iex

This installs a native binary to `C:\Users\<you>\.local\bin\claude` and adds
that folder to your PATH. **Close and reopen the terminal**, then:

    claude --version

You should see something like `2.1.245 (Claude Code)`.

If `claude` isn't recognized after reopening, add the folder to PATH by hand:

    [Environment]::SetEnvironmentVariable("PATH", $env:PATH + ";$HOME\.local\bin", "User")

Then reopen the terminal again.

### 3a. Sign in

    cd $HOME\code\hello-claude
    claude

On first run it walks you through authentication in a browser — sign in with
the account that has your Claude subscription or API access. Once you're in,
type:

    /status

That shows your account, the active model, and your config paths. Ctrl-C twice
to leave.

If anything looks broken later, `claude doctor` runs a self-check on the
install, PATH, and permissions.

---

## 4. Configure it

Claude Code reads two files from `C:\Users\<you>\.claude\`.

### 4a. `CLAUDE.md` — your standing instructions

This is the "system prompt": rules Claude follows in every project on this
machine. A starter version sits next to this guide, at
`onboarding\CLAUDE.md` in this repo.

Copy it in:

    New-Item -ItemType Directory -Force $HOME\.claude | Out-Null
    Copy-Item <path-to-this-repo>\onboarding\CLAUDE.md $HOME\.claude\CLAUDE.md

Then **read it and edit it.** It's your rulebook, not a config file to install
and forget. The rule people are most grateful for later is the absolute-paths
one; the rule to tune first is the git/push policy.

Keep it short. Everything in that file is re-sent on every turn, so a bloated
CLAUDE.md costs you both money and attention. If a rule only applies to one
project, put a `CLAUDE.md` in *that repo* instead — Claude loads it
automatically when your session starts inside that repo.

### 4b. `settings.json` — behavior and permissions

Write this to `C:\Users\<you>\.claude\settings.json`:

    {
      "autoUpdatesChannel": "latest",
      "theme": "dark",
      "permissions": {
        "defaultMode": "auto"
      }
    }

`defaultMode` is the setting that matters. Permission modes control how often
Claude stops to ask before running a command:

| Mode | Behavior |
|---|---|
| `default` | Asks before most tool use. Safe, noisy. |
| `auto` | Runs read-only and low-risk things freely, asks before anything destructive. **Start here.** |
| `plan` | Read-only. Claude investigates and proposes a plan but changes nothing. |
| `bypassPermissions` | Asks nothing. Only in a throwaway sandbox. Don't. |

Switch modes mid-session with **Shift-Tab**.

---

## 5. Daily use

Start a session from inside the repo you want to work on — the working
directory is what Claude can see.

    cd $HOME\code\my-project
    claude

Useful invocations:

    claude                         # interactive session
    claude "fix the failing test"  # start with a prompt
    claude -c                      # continue the last session in this folder
    claude -p "summarize README"   # one-shot, prints and exits (scriptable)

In-session commands worth knowing on day one:

| Command | What it does |
|---|---|
| `/status` | Account, model, config paths |
| `/clear` | Wipe the conversation, keep the session |
| `/compact` | Summarize a long conversation to free up context |
| `/model` | Switch models |
| `/config` | Settings UI |
| `/init` | Generate a `CLAUDE.md` for the current repo |
| Shift-Tab | Cycle permission mode |
| Ctrl-C twice | Exit |
| `!<command>` | Run a shell command yourself; the output lands in the conversation |

That last one solves the interactive-login problem: things like `gh auth login`
need *you* to type into the prompt, so run them as `!gh auth login` and Claude
sees the result.

---

## 6. Background agents (`claude agents`)

This is the part worth learning properly. A background agent is a Claude Code
session that runs detached — you start it, go do something else, and check on
it later. It's how you run three pieces of work at once instead of watching
one.

### Start one

    claude --bg "run the test suite, fix whatever fails, commit each fix separately"

It returns immediately. The work continues in the background.

### Manage them

    claude agents

That opens the agent view: every running and recent background session, what
it's doing, and its output. From there you can read a job's transcript, reply
to it (agents can ask you questions), and dispatch new ones.

Flags worth knowing:

    claude agents --cwd $HOME\code\my-project   # only jobs started under this path
    claude agents --json                        # machine-readable list, no terminal needed
    claude agents --all --json                  # include completed jobs
    claude agents --model <model>               # default model for new dispatches
    claude agents --effort high                 # default effort for new dispatches

`--json` is the scripting hook — it prints active sessions as a JSON array and
exits, so you can wire it into a status line or a check script.

### How to use them well

- **One agent per repo, per concern.** Parallel agents in the same repo step on
  each other's uncommitted changes. If you must run two, give them
  non-overlapping files.
- **Write the prompt like a work order**, not a chat opener. A background agent
  can't read your mind mid-run: say what to do, what "done" looks like, and
  whether to commit.
- **Say what to do when blocked.** "If the credentials are missing, stop and
  tell me" beats an agent inventing a workaround for two hours.
- **Check in.** `claude agents` is the inbox. An agent that asked a question
  sits idle until you answer.

---

## 7. Connecting other tools (MCP)

MCP servers give Claude access to things outside your filesystem — a browser, a
database, GitHub's API, your calendar. You don't need any on day one.

    claude mcp list              # what's connected
    claude mcp add <name> ...    # add a server
    claude mcp remove <name>

Configure them per-project (a `.mcp.json` in the repo) or globally. Add them
when you have an actual need; each one costs context.

---

## 8. Windows gotchas

These will each cost you an hour if you don't know them.

**Bare `python` opens the Microsoft Store.** Windows ships a stub at
`python.exe` that launches the Store instead of running your code. Use
`uv run python script.py`, `uv venv`, `uv pip install`. Also avoid
`python -c "..."` — write a real `.py` file.

**Multi-line PowerShell pastes get mangled.** Each line fires as it arrives, so
a wrapped command executes in pieces. Any command spanning two lines goes into
a `.ps1` file and runs on one line:

    powershell -ExecutionPolicy Bypass -File C:\full\path\to\script.ps1

`-ExecutionPolicy Bypass` applies to that one invocation only. It changes
nothing system-wide and needs no admin.

**Windows PowerShell 5.1 has no `&&`.** `git pull && git push` is a parse error
there. Use `git pull; if ($?) { git push }`, or switch to PowerShell 7 where
`&&` works.

**Paths.** In PowerShell use `C:\Users\you\code`. In Git Bash the same path is
`/c/Users/you/code`, and backslashes are escape characters. `$HOME` works in
both.

**Corporate laptops: endpoint security kills commands silently.** If a
PowerShell command returns exit code 1 with no output at all — no error, no
stdout — that's usually EDR, not your syntax. Rewrite the command rather than
debugging it.

**Antivirus and Node.** If tooling is inexplicably slow, ask IT to exclude your
`code` folder and `%USERPROFILE%\.local` from real-time scanning.

---

## 9. Quick reference

    # one-time
    winget install --id Microsoft.PowerShell -e
    winget install --id Git.Git -e
    winget install --id GitHub.cli -e
    winget install --id OpenJS.NodeJS.LTS -e
    winget install --id astral-sh.uv -e
    irm https://claude.ai/install.ps1 | iex
    gh auth login
    git config --global user.name "Your Name"
    git config --global user.email "you@example.com"

    # every day
    cd $HOME\code\my-project
    claude                                  # work
    claude -c                               # pick up where you left off
    claude --bg "<work order>"              # fire and forget
    claude agents                           # check on background work

    # when something is wrong
    claude doctor                           # install self-check
    claude --version
    gh auth status

---

## 10. Suggested first hour

1. Do steps 1–4.
2. `cd` into a real repo of yours and run `claude`.
3. Ask it: *"Explain what this repo does and how it's structured."* Read the
   answer. That's the fastest way to calibrate what it can and can't see.
4. Give it one small, real, verifiable task — a bug with a failing test, a
   README that's out of date.
5. Run `/init` to generate a `CLAUDE.md` for that repo, then trim it.
6. Fire one background agent at something slow and go do something else.
