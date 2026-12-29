---
title: duckPUCK-games
description: "Hockey Game Assistant. Fetches game schedule/results from SHL or HockeyAllsvenskan and delivers analyzed natural-language responses (TTS)."
---

# `duckPUCK-games`

## Properties

| Property | Value |
|---|---|
| description | Hockey Game Assistant. Fetches game schedule/results from SHL or HockeyAllsvenskan and delivers analyzed natural-language responses (TTS). |
| category | 🧩 Miscellaneous |
| enable | true |
| logLevel | INFO |
| autoStart | false |

## Parameters

| Name | Required | Default | Description |
|---|---|---|---|
| `type` | optional | `upcoming` | Game type: recent, upcoming or live |
| `days` | optional | `2` | Number of past days to show |
| `league` | **required** | `shl` | League name |
| `team` | optional | — | Filter games for specific team |
| `home` | optional | — | Filter games where this team is the home team |
| `away` | optional | — | Filter games where this team is the away team |
| `json` | optional | `false` | Machine-readable JSON output; exit 0 if games found, 1 if not. |
| `dataDir` | optional | `` | Directory path to save data in. |
| `debug` | optional | `false` | Enable debug mode for API calls |
| `check` | optional | `false` | Silent true/false if any game matches (for scripting/voice) |
