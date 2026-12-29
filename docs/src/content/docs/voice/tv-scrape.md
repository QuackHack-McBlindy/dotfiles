---
title: tv-scrape
description: "Scrape the web for TV-guide data and save data for frontend."
---

| Property | Value |
|---|---|
| description | Scrape the web for TV-guide data and save data for frontend. |
| enable | true |
| priority | 3 |
| fuzzy.enable | true |
| fuzzy.threshold | 0.5 |

## Sentences

| # | Pattern | Slots Used |
|---|---|---|
| 1 | `{"phrase":"skrapa webben efter tv guiden och spara [den] i {wildcard}","prefix":""}` | `wildcard` |


## Slot Value Lists

### `dir`

| Slot | Mode |
|---|---|
| `dir` | wildcard = `true` |

### `wildcard`

| Slot | Mode |
|---|---|
| `wildcard` | wildcard = `true` |

