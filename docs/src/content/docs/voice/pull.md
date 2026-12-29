---
title: pull
description: "Pull the latest changes from your dotfiles repo. Resets tracked files to origin/main but keeps local extras."
---

| Property | Value |
|---|---|
| description | Pull the latest changes from your dotfiles repo. Resets tracked files to origin/main but keeps local extras. |
| enable | true |
| priority | 5 |
| fuzzy.enable | true |
| fuzzy.threshold | 0.8 |

## Sentences

| # | Pattern | Slots Used |
|---|---|---|
| 1 | `{"phrase":"(pull\|pulla) [på] {host}","prefix":""}` | `host` |
| 2 | `{"phrase":"(pull\|pulla)","prefix":""}` | — |


## Slot Value Lists

### `host`

| Slot | Mode |
|---|---|
| `host` | wildcard = `false` |

