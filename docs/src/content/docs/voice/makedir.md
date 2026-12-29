---
title: makedir
description: "Create a new directory with parents if needed"
---

| Property | Value |
|---|---|
| description | Create a new directory with parents if needed |
| enable | true |
| priority | 5 |
| fuzzy.enable | false |
| fuzzy.threshold | 0.8 |

## Sentences

| # | Pattern | Slots Used |
|---|---|---|
| 1 | `{"phrase":"(create\|make) directory {path}","prefix":""}` | `path` |
| 2 | `{"phrase":"mkdir {path}","prefix":""}` | `path` |


## Slot Value Lists

### `path`

| Slot | Mode |
|---|---|
| `path` | wildcard = `true` |

