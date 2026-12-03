# Claude Code + DeepSeek bootstrap

Two interactive scripts that install or update Claude Code and point it at DeepSeek's
Anthropic-compatible endpoint. Each one installs `@anthropic-ai/claude-code`, asks for
your DeepSeek API key, lets you pick a model per tier, and writes the result to a
wrapper profile, a project, or your global Claude Code settings.

| File                     | Platform                                              |
| ------------------------ | ----------------------------------------------------- |
| `public/claude.sh`       | Linux, macOS, WSL, containers (bash 3.2+)             |
| `public/claude.ps1`      | Windows PowerShell 5.1+, or PowerShell 7 on any OS    |

`public/` is the folder Cloudflare serves. [`worker.js`](worker.js) adds one
cross-platform URL that redirects to the right script, and [`wrangler.jsonc`](wrangler.jsonc)
wires it up for a Workers project.

## Run

One URL for every OS — the Worker sends PowerShell clients to `claude.ps1` and everything
else to `claude.sh`:

**Linux / macOS / WSL / containers**

```bash
bash <(curl -fsSL https://get.mahanak.dev/claude)
```

**Windows**

```powershell
irm https://get.mahanak.dev/claude | iex
```

The explicit paths also work: `https://get.mahanak.dev/claude.sh` and
`https://get.mahanak.dev/claude.ps1`.

Process substitution keeps stdin attached to your terminal so the prompts work. Plain
`curl … | bash` also works here: the script reattaches stdin to `/dev/tty` when it is
piped.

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

## Hosting

The scripts are static files: nothing is compiled, built, or bundled. Cloudflare only has
to copy the `public/` folder onto its CDN and serve each file at its path. Either product
works.

### Pages (recommended)

1. **Workers & Pages** → **Create** → **Pages** → **Connect to Git** → pick the repo.
2. Framework preset: **None**. Build command: leave blank. Build output directory:
   `public`.
3. Deploy, then **Custom domains** → add `get.mahanak.dev`.

Pushes to the production branch redeploy within seconds.

### Workers (what the existing project is)

This repo includes [`wrangler.jsonc`](wrangler.jsonc) and [`worker.js`](worker.js). If you
connected the repo as a **Worker** — the setup whose build log shows `npx wrangler deploy`
— that config is what was missing:

- Make the `name` in `wrangler.jsonc` match the Worker name in the dashboard.
- Build command: blank (or `exit 0`). Deploy command stays `npx wrangler deploy`.
- Add the custom domain under the Worker's **Settings → Domains & Routes**.

You can verify the config without deploying:

```bash
npx wrangler deploy --dry-run
```

A Worker project is not a Pages project. The error `Could not detect a directory
containing static files` came from Wrangler auto-detecting a site and finding no
`wrangler.jsonc` to say where the files live — the error is unrelated to how many files
the folder has.

### Pages: one URL for both OSes

The Worker route comes from [`worker.js`](worker.js). A Pages project has no Worker, so add
a Pages Function at `functions/claude.js` instead, to get the same
`get.mahanak.dev/claude` behavior:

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
