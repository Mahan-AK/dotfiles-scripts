# Claude Code + DeepSeek bootstrap

Two interactive scripts that install or update Claude Code and point it at DeepSeek's
Anthropic-compatible endpoint. Each one installs `@anthropic-ai/claude-code`, asks for
your DeepSeek API key, lets you pick a model per tier, and writes the result to a
wrapper profile, a project, or your global Claude Code settings.

| File        | Platform                                  |
| ----------- | ----------------------------------------- |
| `claude.sh` | Linux, macOS, WSL, containers (bash)      |
| `claude.ps1`| Windows (Windows PowerShell 5.1 or later) |

## Run

**Linux / macOS / containers**

```bash
bash <(curl -fsSL https://get.mahanak.dev/claude.sh)
```

Process substitution keeps stdin attached to your terminal so the prompts work. Plain
`curl … | bash` also works here: the script reattaches stdin to `/dev/tty` when it is
piped.

**Windows**

```powershell
irm https://get.mahanak.dev/claude.ps1 | iex
```

## Menu

```
1) Full setup (install/update + configure DeepSeek)
2) Install / update Claude Code only
3) Configure / reconfigure DeepSeek models & key
4) Check status
5) Exit
```

Configuration can be written three ways:

1. **Isolated `claude-ds` command** — keeps plain `claude` on your Anthropic account and
   runs DeepSeek only when you type `claude-ds`.
2. **Project-local** — `.claude/settings.local.json` in the current directory.
3. **Global** — `~/.claude/settings.json`.

Existing settings files are merged, not replaced. Anything that stores the API key is
`chmod 600` on POSIX and ACL-restricted to the current user on Windows.

## What gets written

| Variable | Value |
| --- | --- |
| `ANTHROPIC_BASE_URL` | `https://api.deepseek.com/anthropic` |
| `ANTHROPIC_AUTH_TOKEN` / `ANTHROPIC_API_KEY` | your DeepSeek key |
| `ANTHROPIC_MODEL` | default tier (default: `deepseek-flash[1m]`) |
| `ANTHROPIC_DEFAULT_OPUS_MODEL` | default: `deepseek-v4-pro[1m]` |
| `ANTHROPIC_DEFAULT_SONNET_MODEL` | default: `deepseek-flash[1m]` |
| `ANTHROPIC_DEFAULT_HAIKU_MODEL` | default: `deepseek-flash` |
| `CLAUDE_CODE_SUBAGENT_MODEL` | default: `deepseek-flash` |
| `CLAUDE_CODE_EFFORT_LEVEL` | `medium` |
| `CLAUDE_CODE_AUTO_MODE_SERVER` | `0` |
| `CLAUDE_CODE_AUTO_MODE_MODEL` | `deepseek-flash` |
| `CLAUDE_CODE_DISABLE_EXPERIMENTAL_BETAS` | `1` |
| `CLAUDE_CODE_DISABLE_NONESSENTIAL_TRAFFIC` | `1` |
| `CLAUDE_CODE_AUTO_COMPACT_WINDOW` | `786432` |

Why these values:

- **`CLAUDE_CODE_EFFORT_LEVEL=medium`** — `max` makes DeepSeek's thinking models spend
  20k–30k reasoning tokens per turn, turning a simple `ls` into a minute-plus wait.
- **`CLAUDE_CODE_AUTO_MODE_SERVER=0`** — Claude Code v2.1.278+ asks the *server* to
  review Auto-mode tool calls by default. `api.deepseek.com` does not answer that check,
  so every tool call is denied. This makes Claude Code run its own classifier requests
  instead.
- **`CLAUDE_CODE_AUTO_MODE_MODEL=deepseek-flash`** — runs those checks on a fast/cheap
  model (requires Claude Code v2.1.302+).
- **`CLAUDE_CODE_DISABLE_EXPERIMENTAL_BETAS=1`** — stops Anthropic-only beta headers from
  breaking against a third-party endpoint.
- **`CLAUDE_CODE_DISABLE_NONESSENTIAL_TRAFFIC=1`** — stops telemetry, auto-updates, and
  feature-flag fetches (which also makes Remote Control unavailable).
- **`CLAUDE_CODE_AUTO_COMPACT_WINDOW=786432`** — compacts at ~75% of a 1M-token window.

Model IDs live in a small array at the top of each script; edit that list if DeepSeek
renames models. Each menu also offers a **Custom model ID** option.

## Verify

In a Claude Code session run `/status` and check that auto-mode server review shows as
disabled. For the wrapper setup, confirm `claude-ds --version` works in a new shell.

## Rotate the key

Re-run the script and choose option 3 (configure only); it overwrites the key everywhere
it manages.

## Hosting on Cloudflare Pages

1. Push this repository (with `claude.sh` and `claude.ps1` at the root).
2. Cloudflare dashboard → **Workers & Pages** → **Create** → **Pages** → **Connect to
   Git** → pick the repo.
3. Leave the **Build command** empty and set the **Build output directory** to `/`, then
   deploy.
4. Open the project → **Custom domains** → add `get.mahanak.dev`. Cloudflare creates the
   DNS record and TLS certificate automatically.

Pushes to the production branch redeploy within seconds.

### Optional: one URL for both OSes

Add a Pages Function at `functions/claude.js` so `get.mahanak.dev/claude` picks the script
from the user agent:

```js
export function onRequestGet(context) {
  const ua = context.request.headers.get("user-agent") || "";
  const target = /powershell/i.test(ua) ? "/claude.ps1" : "/claude.sh";
  return Response.redirect(new URL(target, context.request.url).toString(), 302);
}
```

Otherwise use the two explicit URLs above.

## Security notes

- The API key is stored in plaintext in the env file or settings JSON. File permissions
  are restricted, but anyone who can read those files can use the key.
- Do not commit `.claude/settings.local.json` — it contains the key.
- The wrapper keeps plain `claude` on Anthropic by restoring the previous environment
  after each `claude-ds` invocation.
