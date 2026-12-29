---
title: while
description: "Repeat a command while a condition holds."
---

| Property | Value |
|---|---|
| description | Repeat a command while a condition holds. |
| enable | true |
| priority | 2 |
| fuzzy.enable | true |
| fuzzy.threshold | 0.5 |

## Sentences

| # | Pattern | Slots Used |
|---|---|---|
| 1 | `{"phrase":"(medan\|medans) {condition} (så\|gör) {body}","prefix":""}` | `body`, `condition` |
| 2 | `{"phrase":"loopa (medan\|medans) {condition} (så\|gör) {body}","prefix":""}` | `body`, `condition` |
| 3 | `{"phrase":"upprepa {body} (medan\|medans) {condition}","prefix":""}` | `body`, `condition` |
| 4 | `{"phrase":"(medan\|medans) {condition} (så\|gör) {body} var {every} sekund","prefix":""}` | `body`, `condition`, `every` |
| 5 | `{"phrase":"(medan\|medans) {condition} (så\|gör) {body} max {max_minutes} minuter","prefix":""}` | `body`, `condition`, `max_minutes` |


## Slot Value Lists

### `body`

| Slot | Mode |
|---|---|
| `body` | wildcard = `true` |

### `condition`

| Slot | Mode |
|---|---|
| `condition` | wildcard = `true` |

### `every`

| Slot | Mode |
|---|---|
| `every` | wildcard = `false` |

### `max_minutes`

| Slot | Mode |
|---|---|
| `max_minutes` | wildcard = `false` |

