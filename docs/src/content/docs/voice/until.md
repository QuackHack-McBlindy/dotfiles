---
title: until
description: "Repeat a command until a condition becomes true."
---

| Property | Value |
|---|---|
| description | Repeat a command until a condition becomes true. |
| enable | true |
| priority | 2 |
| fuzzy.enable | true |
| fuzzy.threshold | 0.5 |

## Sentences

| # | Pattern | Slots Used |
|---|---|---|
| 1 | `{"phrase":"tills {condition} gör {body}","prefix":""}` | `body`, `condition` |
| 2 | `{"phrase":"loopa tills {condition} gör {body}","prefix":""}` | `body`, `condition` |
| 3 | `{"phrase":"upprepa {body} tills {condition}","prefix":""}` | `body`, `condition` |
| 4 | `{"phrase":"kör {body} varje {every} sekund tills {condition}","prefix":""}` | `body`, `condition`, `every` |
| 5 | `{"phrase":"upprepa {body} med {every} sekunders mellanrum tills {condition}","prefix":""}` | `body`, `condition`, `every` |
| 6 | `{"phrase":"kör {body} i högst {max_minutes} minuter tills {condition}","prefix":""}` | `body`, `condition`, `max_minutes` |
| 7 | `{"phrase":"upprepa {body} under maximalt {max_minutes} minuter tills {condition}","prefix":""}` | `body`, `condition`, `max_minutes` |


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

