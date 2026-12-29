---
title: display
description: "Creates a HTML image that can be displayed on the chat frontend."
---

| Property | Value |
|---|---|
| description | Creates a HTML image that can be displayed on the chat frontend. |
| enable | true |
| priority | 3 |
| fuzzy.enable | true |
| fuzzy.threshold | 0.8 |

## Sentences

| # | Pattern | Slots Used |
|---|---|---|
| 1 | `{"phrase":"visa bild","prefix":""}` | — |
| 2 | `{"phrase":"visa bilden {path}","prefix":""}` | `path` |


## Slot Value Lists

### `path`

| Slot | Mode |
|---|---|
| `path` | wildcard = `true` |

