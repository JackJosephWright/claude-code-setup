#!/usr/bin/env bash
# Claude Code status line. Runs after every assistant turn.
# Pure bash — no jq/python dependency. Keep fast.

input=$(cat)

# --- helpers -----------------------------------------------------------
# Extract a JSON value by key (first match only). Handles "key":"value"
# (string) and "key":value (number/bool). Naive — fine for known-shape input.
json_str() {
  printf '%s' "$input" \
    | grep -oE "\"$1\"[[:space:]]*:[[:space:]]*\"[^\"]*\"" \
    | head -n 1 \
    | sed -E "s/.*\"$1\"[[:space:]]*:[[:space:]]*\"([^\"]*)\".*/\1/"
}
json_num() {
  printf '%s' "$input" \
    | grep -oE "\"$1\"[[:space:]]*:[[:space:]]*-?[0-9]+(\.[0-9]+)?" \
    | head -n 1 \
    | sed -E "s/.*\"$1\"[[:space:]]*:[[:space:]]*(-?[0-9]+(\.[0-9]+)?).*/\1/"
}

# --- Context % used ----------------------------------------------------
used=$(json_num "used_percentage")
if [ -n "$used" ]; then
  u=$(printf '%.0f' "$used")
  if   [ "$u" -ge 80 ]; then col=$'\033[0;31m'
  elif [ "$u" -ge 50 ]; then col=$'\033[0;33m'
  else                        col=$'\033[0;32m'
  fi
  reset=$'\033[0m'
  ctx="${col}CTX ${u}% used${reset}"
else
  ctx="CTX --"
fi

# --- Model -------------------------------------------------------------
model=$(json_str "display_name")
[ -z "$model" ] && model=$(json_str "id")
[ -z "$model" ] && model="?"

# --- Git branch --------------------------------------------------------
cwd=$(json_str "current_dir")
[ -z "$cwd" ] && cwd=$(json_str "cwd")
branch=""
if [ -n "$cwd" ] && command -v git >/dev/null 2>&1; then
  branch=$(git -C "$cwd" --no-optional-locks rev-parse --abbrev-ref HEAD 2>/dev/null)
fi
[ -z "$branch" ] && branch="no-git"

# --- Cost (optional) ---------------------------------------------------
cost=$(json_num "cost_usd")
cost_str=""
[ -n "$cost" ] && cost_str=$(printf "  \$%.4f" "$cost")

# --- Two-line output ---------------------------------------------------
cyan=$'\033[0;36m'
dim=$'\033[2m'
reset=$'\033[0m'
printf '%s  %s%s%s\n' "$ctx" "$cyan" "$branch" "$reset"
printf '%s%s%s%s\n' "$dim" "$model" "$reset" "$cost_str"
