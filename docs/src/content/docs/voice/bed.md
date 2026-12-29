---
title: bed
description: "Bed controller"
---

| Property | Value |
|---|---|
| description | Bed controller |
| enable | true |
| priority | 3 |
| fuzzy.enable | true |
| fuzzy.threshold | 0.8 |

## Sentences

| # | Pattern | Slots Used |
|---|---|---|
| 1 | `{"phrase":"[styr\|fixa\|ta] [sängens\|sängen\|säng] {part} [del] {state}","prefix":""}` | `part`, `state` |


## Slot Value Lists

### `part`

| Slot | Mode |
|---|---|
| `part` | wildcard = `false` |

### `state`

| Slot | Mode |
|---|---|
| `state` | wildcard = `false` |

