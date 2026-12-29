---
title: duckPUCK
description: duckPUCK Nix package.
---

# duckPUCK

Qt desktop app for SHL and HockeyAllsvenskan - standings, upcoming games, and latest news, pulled live from the `duckPUCK-shl` / `duckPUCK-ha` CLIs.

## Features

- League switcher (SHL / HA)
- Sortable standings table (click any column header)
- Team icons with badge fallback
- Upcoming games and news headlines, clickable to search
- Built-in CLI log tab for debugging
- Live refresh without restarting

## Requirements

- `yo` on `PATH` with `duckPUCK-shl` and `duckPUCK-ha` available


## Run

```bash
duckPUCK
```

Or open with prefered launcher.

## Notes

- Standings, games, and news are parsed from CLI output - no extra API calls.
- The CLI tab shows the raw output so you can see exactly what was parsed.
- Exit code is shown in the footer; failures surface there and in the log tab.
