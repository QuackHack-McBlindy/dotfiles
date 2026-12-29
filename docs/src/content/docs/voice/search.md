---
title: search
description: "Perform web search using Kagi with Quick Answer"
---

| Property | Value |
|---|---|
| description | Perform web search using Kagi with Quick Answer |
| enable | true |
| priority | 3 |
| fuzzy.enable | true |
| fuzzy.threshold | 0.8 |

## Sentences

| # | Pattern | Slots Used |
|---|---|---|
| 1 | `{"phrase":"sök [efter\|på\|om] {search} på (internet\|webben\|nätet)","prefix":""}` | `search` |
| 2 | `{"phrase":"(google\|googl) [efter\|på\|om] {search}","prefix":""}` | `search` |


## Slot Value Lists

### `search`

| Slot | Mode |
|---|---|
| `search` | wildcard = `true` |

