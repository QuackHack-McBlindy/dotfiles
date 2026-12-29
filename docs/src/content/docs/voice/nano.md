---
title: nano
description: "Write content to filepath"
---

| Property | Value |
|---|---|
| description | Write content to filepath |
| enable | true |
| priority | 5 |
| fuzzy.enable | false |
| fuzzy.threshold | 0.8 |

## Sentences

| # | Pattern | Slots Used |
|---|---|---|
| 1 | `{"phrase":"(skapa\|gör\|create\|insert) [en] fil på {file} med (innehåll\|innehållet) {content}","prefix":""}` | `content`, `file` |


## Slot Value Lists

### `content`

| Slot | Mode |
|---|---|
| `content` | wildcard = `true` |

### `file`

| Slot | Mode |
|---|---|
| `file` | wildcard = `true` |

