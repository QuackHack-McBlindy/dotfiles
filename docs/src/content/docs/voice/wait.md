---
title: wait
description: "Wait for x seconds before continue."
---

| Property | Value |
|---|---|
| description | Wait for x seconds before continue. |
| enable | true |
| priority | 2 |
| fuzzy.enable | true |
| fuzzy.threshold | 0.5 |

## Sentences

| # | Pattern | Slots Used |
|---|---|---|
| 1 | `{"phrase":"vänta {seconds}","prefix":""}` | `seconds` |


## Slot Value Lists

### `seconds`

| Slot | Mode |
|---|---|
| `seconds` | wildcard = `false` |

