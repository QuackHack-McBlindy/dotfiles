---
title: if
description: "Run a command when a condition holds. Condition is any natural-language query that returns true/false."
---

| Property | Value |
|---|---|
| description | Run a command when a condition holds. Condition is any natural-language query that returns true/false. |
| enable | true |
| priority | 2 |
| fuzzy.enable | true |
| fuzzy.threshold | 0.5 |

## Sentences

| # | Pattern | Slots Used |
|---|---|---|
| 1 | `{"phrase":"om {condition} så {then} och {efter} plus {plus}","prefix":""}` | `condition`, `efter`, `plus`, `then` |
| 2 | `{"phrase":"om {condition} isåfall {then} och {efter} plus {plus}","prefix":""}` | `condition`, `efter`, `plus`, `then` |
| 3 | `{"phrase":"om {condition} så {then} och {efter}","prefix":""}` | `condition`, `efter`, `then` |
| 4 | `{"phrase":"om {condition} isåfall {then} och {efter}","prefix":""}` | `condition`, `efter`, `then` |
| 5 | `{"phrase":"om {condition} [så] {then}","prefix":""}` | `condition`, `then` |
| 6 | `{"phrase":"om {condition} isåfall {then}","prefix":""}` | `condition`, `then` |
| 7 | `{"phrase":"om {condition} gör {then}","prefix":""}` | `condition`, `then` |
| 8 | `{"phrase":"om {condition} så {then} annars {annars}","prefix":""}` | `annars`, `condition`, `then` |
| 9 | `{"phrase":"kolla om {condition} isåfall {then}","prefix":""}` | `condition`, `then` |
| 10 | `{"phrase":"(varna\|larma) mig om {condition} så {then} annars {annars}","prefix":""}` | `annars`, `condition`, `then` |
| 11 | `{"phrase":"(varna\|larma) mig om {condition} så {then}","prefix":""}` | `condition`, `then` |


## Slot Value Lists

### `annars`

| Slot | Mode |
|---|---|
| `annars` | wildcard = `true` |

### `condition`

| Slot | Mode |
|---|---|
| `condition` | wildcard = `true` |

### `efter`

| Slot | Mode |
|---|---|
| `efter` | wildcard = `true` |

### `plus`

| Slot | Mode |
|---|---|
| `plus` | wildcard = `true` |

### `then`

| Slot | Mode |
|---|---|
| `then` | wildcard = `true` |

