#!/usr/bin/env bash
#
# claude.sh - install/update Claude Code and point it at DeepSeek.
#
#   bash <(curl -fsSL https://get.mahanak.dev/claude.sh)
#
# Interactive. Needs only node 18+ and npm, so it works in fresh containers.
set -euo pipefail

CONFIG_DIR="${HOME}/.config/claude-deepseek"
ENV_FILE="${CONFIG_DIR}/env.sh"

# --- DeepSeek endpoint and model catalogue -----------------------------------
# Edit these two arrays if DeepSeek renames models; the menus follow them.
BASE_URL="https://api.deepseek.com/anthropic"
EFFORT_LEVEL="medium"             # never "max": it burns 20k-30k thinking tokens per turn
AUTO_MODE_MODEL="deepseek-flash"  # cheap model for Claude Code's own permission checks
COMPACT_WINDOW="786432"           # auto-compact at ~75% of a 1M-token context

MODEL_IDS=(
  "deepseek-v4-pro[1m]"
  "deepseek-flash[1m]"
  "deepseek-flash"
)
MODEL_NOTES=(
  "heavy reasoning, 1M context"
  "fast/cheap, 1M context"
  "fast/cheap, standard context"
)

# -----------------------------------------------------------------------------
say()  { printf '%s\n' "$*"; }
warn() { printf 'Warning: %s\n' "$*" >&2; }
die()  { printf 'Error: %s\n' "$*" >&2; exit 1; }

# When piped from curl, stdin is a pipe and `read` prompts would skip.
# Reattach stdin to the terminal if there is one.
if [[ ! -t 0 ]]; then
  if { true </dev/tty; } 2>/dev/null; then
    exec </dev/tty
  else
    die "This script is interactive and needs a terminal."
  fi
fi

check_deps() {
  command -v node >/dev/null 2>&1 && command -v npm >/dev/null 2>&1 \
    || die "Node.js 18+ and npm are required (package manager, nvm, or nodejs.org)."
  local major
  major="$(node -p 'process.versions.node.split(".")[0]')"
  (( major >= 18 )) || die "Node.js 18+ required (found $(node -v))."
}

install_or_update_claude() {
  check_deps
  say "Installing / updating @anthropic-ai/claude-code..."
  if ! npm install -g @anthropic-ai/claude-code@latest; then
    warn "npm install failed. If it was a permissions error, use a user-level prefix:"
    warn '  npm config set prefix "$HOME/.local"'
    warn '  export PATH="$HOME/.local/bin:$PATH"'
    return 1
  fi
  say "Claude Code: $(claude --version 2>/dev/null || echo 'installed')"
}

# Prints the chosen model ID on stdout; menu and prompts go to stderr so the
# caller can capture the ID with $(...).
pick_model() {
  local tier="$1" default_choice="$2" choice custom i
  {
    printf '\nSelect model for %s:\n' "$tier"
    for i in "${!MODEL_IDS[@]}"; do
      printf '  %d) %-22s (%s)\n' "$((i + 1))" "${MODEL_IDS[$i]}" "${MODEL_NOTES[$i]}"
    done
    printf '  %d) Custom model ID\n' "$(( ${#MODEL_IDS[@]} + 1 ))"
  } >&2

  read -rp "Choice [${default_choice}]: " choice
  choice="${choice:-$default_choice}"

  if [[ "$choice" =~ ^[0-9]+$ ]] && (( 1 <= choice && choice <= ${#MODEL_IDS[@]} )); then
    printf '%s\n' "${MODEL_IDS[$((choice - 1))]}"
  elif [[ "$choice" =~ ^[0-9]+$ ]] && (( choice == ${#MODEL_IDS[@]} + 1 )); then
    read -rp "Enter custom model ID: " custom
    printf '%s\n' "${custom:-${MODEL_IDS[1]}}"
  else
    printf '%s\n' "${MODEL_IDS[1]}"
  fi
}

# Quote a value for safe inclusion in a sourced shell file.
sh_quote() {
  local value="${1//\'/\'\\\'\'}"
  printf "'%s'" "$value"
}

write_env_file() {
  local out="$1"
  mkdir -p "$(dirname "$out")"
  (
    umask 077
    while IFS='=' read -r key value; do
      printf 'export %s=%s\n' "$key" "$(sh_quote "$value")"
    done <<EOF
ANTHROPIC_BASE_URL=$BASE_URL
ANTHROPIC_AUTH_TOKEN=$API_KEY
ANTHROPIC_API_KEY=$API_KEY
ANTHROPIC_MODEL=$MODEL_PRIMARY
ANTHROPIC_DEFAULT_OPUS_MODEL=$MODEL_OPUS
ANTHROPIC_DEFAULT_SONNET_MODEL=$MODEL_SONNET
ANTHROPIC_DEFAULT_HAIKU_MODEL=$MODEL_HAIKU
CLAUDE_CODE_SUBAGENT_MODEL=$MODEL_SUBAGENT
CLAUDE_CODE_EFFORT_LEVEL=$EFFORT_LEVEL
CLAUDE_CODE_AUTO_MODE_SERVER=0
CLAUDE_CODE_AUTO_MODE_MODEL=$AUTO_MODE_MODEL
CLAUDE_CODE_DISABLE_EXPERIMENTAL_BETAS=1
CLAUDE_CODE_DISABLE_NONESSENTIAL_TRAFFIC=1
CLAUDE_CODE_AUTO_COMPACT_WINDOW=$COMPACT_WINDOW
EOF
  ) >"$out"
  chmod 600 "$out"
}

# Merge the DeepSeek env block into a settings.json, leaving other keys alone.
write_json_config() {
  local target_file="$1"
  mkdir -p "$(dirname "$target_file")"

  DS_TARGET="$target_file" \
  DS_KEY="$API_KEY" \
  DS_BASE_URL="$BASE_URL" \
  DS_MODEL_PRIMARY="$MODEL_PRIMARY" \
  DS_MODEL_OPUS="$MODEL_OPUS" \
  DS_MODEL_SONNET="$MODEL_SONNET" \
  DS_MODEL_HAIKU="$MODEL_HAIKU" \
  DS_MODEL_SUBAGENT="$MODEL_SUBAGENT" \
  DS_EFFORT="$EFFORT_LEVEL" \
  DS_AUTO_MODEL="$AUTO_MODE_MODEL" \
  DS_COMPACT_WINDOW="$COMPACT_WINDOW" \
  node <<'NODE'
const fs = require("node:fs");

const target = process.env.DS_TARGET;
const deepseekEnv = {
  ANTHROPIC_BASE_URL: process.env.DS_BASE_URL,
  ANTHROPIC_AUTH_TOKEN: process.env.DS_KEY,
  ANTHROPIC_API_KEY: process.env.DS_KEY,
  ANTHROPIC_MODEL: process.env.DS_MODEL_PRIMARY,
  ANTHROPIC_DEFAULT_OPUS_MODEL: process.env.DS_MODEL_OPUS,
  ANTHROPIC_DEFAULT_SONNET_MODEL: process.env.DS_MODEL_SONNET,
  ANTHROPIC_DEFAULT_HAIKU_MODEL: process.env.DS_MODEL_HAIKU,
  CLAUDE_CODE_SUBAGENT_MODEL: process.env.DS_MODEL_SUBAGENT,
  CLAUDE_CODE_EFFORT_LEVEL: process.env.DS_EFFORT,
  CLAUDE_CODE_AUTO_MODE_SERVER: "0",
  CLAUDE_CODE_AUTO_MODE_MODEL: process.env.DS_AUTO_MODEL,
  CLAUDE_CODE_DISABLE_EXPERIMENTAL_BETAS: "1",
  CLAUDE_CODE_DISABLE_NONESSENTIAL_TRAFFIC: "1",
  CLAUDE_CODE_AUTO_COMPACT_WINDOW: process.env.DS_COMPACT_WINDOW,
};

let settings = {};
if (fs.existsSync(target)) {
  const raw = fs.readFileSync(target, "utf8").trim();
  if (raw) {
    try {
      settings = JSON.parse(raw);
    } catch (err) {
      console.error(`Error: ${target} is not valid JSON (${err.message}); refusing to overwrite it.`);
      process.exit(1);
    }
  }
}

settings.env = Object.assign({}, settings.env, deepseekEnv);
fs.writeFileSync(target, JSON.stringify(settings, null, 2) + "\n", { mode: 0o600 });
fs.chmodSync(target, 0o600);
NODE

  say "Wrote configuration to ${target_file}"
}

install_wrapper() {
  write_env_file "$ENV_FILE"

  local shell_rc="${HOME}/.bashrc"
  case "${SHELL:-}" in
    *zsh) shell_rc="${HOME}/.zshrc" ;;
  esac

  if grep -q 'claude-ds() {' "$shell_rc" 2>/dev/null; then
    say "'claude-ds' is already defined in ${shell_rc}."
  else
    cat >>"$shell_rc" <<'RC'

# DeepSeek wrapper for Claude Code
claude-ds() {
  ( . "${HOME}/.config/claude-deepseek/env.sh" && exec claude "$@" )
}
RC
    say "Added 'claude-ds' to ${shell_rc}."
  fi

  say "DeepSeek settings saved to ${ENV_FILE} (mode 600)."
  say "Run: source ${shell_rc} && claude-ds"
}

configure_deepseek() {
  local api_key target

  printf '\n'
  read -rsp "Enter DeepSeek API Key: " api_key
  printf '\n'
  if [[ -z "$api_key" ]]; then
    warn "API key cannot be empty."
    return 0
  fi
  if [[ "$api_key" == *$'\n'* ]]; then
    warn "API key must be a single line."
    return 0
  fi

  API_KEY="$api_key"
  MODEL_PRIMARY="$(pick_model "Primary / Default" 2)"
  MODEL_OPUS="$(pick_model "Opus tier" 1)"
  MODEL_SONNET="$(pick_model "Sonnet tier" 2)"
  MODEL_HAIKU="$(pick_model "Haiku tier" 3)"
  MODEL_SUBAGENT="$(pick_model "Subagent tier" 3)"

  printf '\nWhere should this configuration be saved?\n'
  printf '  1) Isolated "claude-ds" command (keeps plain "claude" on Anthropic)\n'
  printf '  2) Project-local .claude/settings.local.json (current directory)\n'
  printf '  3) Global ~/.claude/settings.json\n'
  read -rp 'Choice [1]: ' target
  target="${target:-1}"

  case "$target" in
    1) install_wrapper ;;
    2)
      write_json_config ".claude/settings.local.json"
      warn "This file holds your API key - keep it out of version control."
      ;;
    3) write_json_config "${HOME}/.claude/settings.json" ;;
    *) warn "Invalid choice." ;;
  esac
}

show_status() {
  printf '\n--- Environment Status ---\n'
  printf 'Node:           %s\n' "$(command -v node >/dev/null 2>&1 && node -v || echo 'not installed')"
  printf 'Claude Code:    %s\n' "$(command -v claude >/dev/null 2>&1 && claude --version 2>/dev/null || echo 'not installed')"

  if [[ -f "$ENV_FILE" ]]; then
    printf 'Wrapper config: %s\n' "$ENV_FILE"
    if grep -q '^export CLAUDE_CODE_AUTO_MODE_SERVER=' "$ENV_FILE"; then
      printf 'Auto mode:      client-side checks (server review disabled)\n'
    fi
  else
    printf 'Wrapper config: none\n'
  fi

  [[ -f ".claude/settings.local.json" ]] && printf 'Project config: %s\n' "${PWD}/.claude/settings.local.json"
  [[ -f "${HOME}/.claude/settings.json" ]] && printf 'Global config:  %s\n' "${HOME}/.claude/settings.json"
  return 0
}

while true; do
  printf '\n=== Claude Code + DeepSeek Setup ===\n'
  printf '1) Full setup (install/update + configure DeepSeek)\n'
  printf '2) Install / update Claude Code only\n'
  printf '3) Configure / reconfigure DeepSeek models & key\n'
  printf '4) Check status\n'
  printf '5) Exit\n'
  read -rp 'Select an option [1-5]: ' opt || exit 0

  case "$opt" in
    1) if install_or_update_claude; then configure_deepseek; fi ;;
    2) install_or_update_claude || true ;;
    3) configure_deepseek ;;
    4) show_status ;;
    5) exit 0 ;;
    *) warn 'Invalid option.' ;;
  esac
done
