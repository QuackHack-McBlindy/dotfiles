---
title: duckPUCK-ha
description: "[🏒🦆] - Your Personal Hockey Assistant! - Expert commentary and analyzer specialized on Hockey Allsvenskan (SWE). Analyzing games, scraping scoreboards and keeping track of all dates and numbers."
---

# `duckPUCK-ha`

## Properties

| Property | Value |
|---|---|
| description | [🏒🦆] - Your Personal Hockey Assistant! - Expert commentary and analyzer specialized on Hockey Allsvenskan (SWE). Analyzing games, scraping scoreboards and keeping track of all dates and numbers. |
| category | 🧩 Miscellaneous |
| enable | true |
| logLevel | DEBUG |
| autoStart | false |

## Parameters

| Name | Required | Default | Description |
|---|---|---|---|
| `mode` | **required** | `table` | What to display/fetch |
| `team` | optional | — | Team specific search with TTS |
| `stat` | optional | — | Search for specific stats. |
| `count` | optional | `3` | Optional number to fetch stats for |
| `dataDir` | **required** | `/home/pungkula/.config/yo/hockey` | Directory path to save data. |
| `refreshIcons` | optional | `false` | Force re-download of team icons (ignored if cached) |
