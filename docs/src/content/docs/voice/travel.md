---
title: travel
description: "Public transportation helper. Fetches current bus, boat, train and air travel schedules. (Sweden)"
---

| Property | Value |
|---|---|
| description | Public transportation helper. Fetches current bus, boat, train and air travel schedules. (Sweden) |
| enable | true |
| priority | 2 |
| fuzzy.enable | true |
| fuzzy.threshold | 0.8 |

## Sentences

| # | Pattern | Slots Used |
|---|---|---|
| 1 | `{"phrase":"mår går tåget till {to}","prefix":""}` | `to` |
| 2 | `{"phrase":"vilken tid går tåget till {to}","prefix":""}` | `to` |
| 3 | `{"phrase":"mår går bussen till {to}","prefix":""}` | `to` |
| 4 | `{"phrase":"vilken tid går bussen till {to}","prefix":""}` | `to` |
| 5 | `{"phrase":"mår går tåget från {from}","prefix":""}` | `from` |
| 6 | `{"phrase":"vilken tid går tåget från {from}","prefix":""}` | `from` |
| 7 | `{"phrase":"mår går bussen från {from}","prefix":""}` | `from` |
| 8 | `{"phrase":"vilken tid går bussen från {from}","prefix":""}` | `from` |
| 9 | `{"phrase":"när går {type} från {from} till {to}","prefix":""}` | `from`, `to`, `type` |
| 10 | `{"phrase":"vilken tid går {type} från {from} till {to}","prefix":""}` | `from`, `to`, `type` |
| 11 | `{"phrase":"när går {type} till {to} från {from}","prefix":""}` | `from`, `to`, `type` |
| 12 | `{"phrase":"vilken tid går {type} till {to} från {from}","prefix":""}` | `from`, `to`, `type` |


## Slot Value Lists

### `from`

| Slot | Mode |
|---|---|
| `from` | wildcard = `true` |

### `to`

| Slot | Mode |
|---|---|
| `to` | wildcard = `true` |

### `type`

| Slot | Mode |
|---|---|
| `type` | wildcard = `false` |

