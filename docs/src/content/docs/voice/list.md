---
title: list
description: "List directory contents with details"
---

| Property | Value |
|---|---|
| description | List directory contents with details |
| enable | true |
| priority | 5 |
| fuzzy.enable | false |
| fuzzy.threshold | 0.8 |

## Sentences

| # | Pattern | Slots Used |
|---|---|---|
| 1 | `{"phrase":"list {path}","prefix":""}` | `path` |
| 2 | `{"phrase":"ls {path}","prefix":""}` | `path` |
| 3 | `{"phrase":"show (files\|contents\|directory) {path}","prefix":""}` | `path` |


## Slot Value Lists

### `path`

| Slot | Mode |
|---|---|
| `path` | wildcard = `true` |

