---
title: hitta
description: "Locate a persons address with help of Hitta.se"
---

| Property | Value |
|---|---|
| description | Locate a persons address with help of Hitta.se |
| enable | true |
| priority | 3 |
| fuzzy.enable | true |
| fuzzy.threshold | 0.8 |

## Sentences

| # | Pattern | Slots Used |
|---|---|---|
| 1 | `{"phrase":"vad har {search} för adress","prefix":""}` | `search` |
| 2 | `{"phrase":"ta reda på {search} adress","prefix":""}` | `search` |
| 3 | `{"phrase":"(säg\|berätta\|hämta) {search} adress","prefix":""}` | `search` |
| 4 | `{"phrase":"sök efter {search} på hitta","prefix":""}` | `search` |


## Slot Value Lists

### `search`

| Slot | Mode |
|---|---|
| `search` | wildcard = `true` |

