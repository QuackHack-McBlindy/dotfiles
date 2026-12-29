---
title: copy
description: "Copy a file or directory to a new location"
---

| Property | Value |
|---|---|
| description | Copy a file or directory to a new location |
| enable | true |
| priority | 5 |
| fuzzy.enable | false |
| fuzzy.threshold | 0.8 |

## Sentences

| # | Pattern | Slots Used |
|---|---|---|
| 1 | `{"phrase":"(kopiera\|copy\|cp) {from} (till\|to) {to}","prefix":""}` | `from`, `to` |


## Slot Value Lists

### `from`

| Slot | Mode |
|---|---|
| `from` | wildcard = `true` |

### `to`

| Slot | Mode |
|---|---|
| `to` | wildcard = `true` |

