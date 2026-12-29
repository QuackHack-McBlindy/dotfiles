---
title: kagi
description: kagi Nix package.
---

# kagi

CLI for searching Kagi using a session token. Prints Quick Answer first, then regular search results.


## Requirements

- A Kagi session token (from `kagi_session` cookie or session link)


## Config

Defaults to `~/.config/kagi/config.json` and creates one if missing:

```json
{
  "password_command": "cat /run/secrets/kagi",
  "timeout": 30,
  "max_retries": 5
}
```

`password_command` is run and its output is used as the token. Either a raw token or a full session link (`...?token=XXX&...`) works - the token is extracted automatically.

## Usage

```bash
kagi "rust anyhow error handling"
kagi --search "rust anyhow error handling"
```

### Options

```
-n, --num-results N   Number of results (default 10; 0 = Quick Answer only)
-t, --token-file F    Read token from file (overrides config)
-c, --config F        Config file path
-j, --json            JSON output
-d, --debug           Debug logging to stderr
```

### Examples

```bash
# Quick Answer only, no search results
kagi -n 0 "what is the capital of Norway"

# JSON for scripting
kagi -j "hyprland config syntax" | jq .quick_answer.markdown

# Use a specific token file
kagi -t ~/.secrets/kagi "query here"
```

## Output

Non-JSON mode prints:

1. The Quick Answer (if Kagi has one) as markdown
2. Up to 5 references (only when search results are also shown)
3. Numbered search results with title, URL, and snippet

Colors and terminal hyperlinks are used when stdout is a TTY. Set `NO_COLOR=1` to disable.

## How it works

- Authenticates by hitting `/html/search?token=...`, which sets the `kagi_session` cookie
- Search results are scraped from `/html/search?q=...`
- Quick Answers come from a POST to `/mother/context?q=...` using the session cookie in `X-Kagi-Authorization`

## Notes

- Retries up to 5 times with 1s delay on empty/failed responses.
- Quick Answer failures are non-fatal — the script still prints regular results.
