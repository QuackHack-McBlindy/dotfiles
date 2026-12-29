---
title: chair
description: "Chair controller"
---

| Property | Value |
|---|---|
| description | Chair controller |
| enable | true |
| priority | 3 |
| fuzzy.enable | true |
| fuzzy.threshold | 0.8 |

## Sentences

| # | Pattern | Slots Used |
|---|---|---|
| 1 | `{"phrase":"stol[en ](rygg) {state}","prefix":""}` | `state` |
| 2 | `{"phrase":"stol[en] (ben\|fötter) {state}","prefix":""}` | `state` |
| 3 | `{"phrase":"stol[en] {part} {state}","prefix":""}` | `part`, `state` |
| 4 | `{"phrase":"stol[en] {state}","prefix":""}` | `state` |


## Slot Value Lists

### `part`

| Slot | Mode |
|---|---|
| `part` | wildcard = `false` |

### `state`

| Slot | Mode |
|---|---|
| `state` | wildcard = `false` |

