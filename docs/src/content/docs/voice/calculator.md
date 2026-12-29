---
title: calculator
description: "Calculate math expressions"
---

| Property | Value |
|---|---|
| description | Calculate math expressions |
| enable | true |
| priority | 3 |
| fuzzy.enable | true |
| fuzzy.threshold | 0.8 |

## Sentences

| # | Pattern | Slots Used |
|---|---|---|
| 1 | `{"phrase":"(beräkna\|beräknar\|räkna\|räknar) [ut] {expression}","prefix":""}` | `expression` |
| 2 | `{"phrase":"lös ekvationen {expression}","prefix":""}` | `expression` |


## Slot Value Lists

### `expression`

| Slot | Mode |
|---|---|
| `expression` | wildcard = `true` |

