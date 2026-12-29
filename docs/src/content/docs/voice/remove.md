---
title: remove
description: "Remove files or directories safely"
---

| Property | Value |
|---|---|
| description | Remove files or directories safely |
| enable | true |
| priority | 3 |
| fuzzy.enable | false |
| fuzzy.threshold | 0.8 |

## Sentences

| # | Pattern | Slots Used |
|---|---|---|
| 1 | `{"phrase":"(remove\|rm\|delete\|radera) {target}","prefix":""}` | `target` |
| 2 | `{"phrase":"(remove\|rm\|delete\|radera) (recursive\|-r) {target}","prefix":""}` | `target` |


## Slot Value Lists

### `target`

| Slot | Mode |
|---|---|
| `target` | wildcard = `true` |

