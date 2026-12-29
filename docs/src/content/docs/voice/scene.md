---
title: scene
description: "Activate a scene by name."
---

| Property | Value |
|---|---|
| description | Activate a scene by name. |
| enable | true |
| priority | 2 |
| fuzzy.enable | true |
| fuzzy.threshold | 0.8 |

## Sentences

| # | Pattern | Slots Used |
|---|---|---|
| 1 | `{"phrase":"(aktivera\|sätt\|kör\|tänd) scen {name}","prefix":""}` | `name` |
| 2 | `{"phrase":"(aktivera\|sätt\|kör\|tänd) scenen {name}","prefix":""}` | `name` |
| 3 | `{"phrase":"(aktivera\|sätt\|kör\|tänd) scen levande tak {name}","prefix":""}` | `name` |
| 4 | `{"phrase":"(aktivera\|sätt\|kör\|tänd) scenen levande tak {name}","prefix":""}` | `name` |
| 5 | `{"phrase":"(aktivera\|sätt\|kör\|tänd) scen green {name}","prefix":""}` | `name` |
| 6 | `{"phrase":"(aktivera\|sätt\|kör\|tänd) scenen green {name}","prefix":""}` | `name` |
| 7 | `{"phrase":"(aktivera\|sätt\|kör\|tänd) scen köket {name}","prefix":""}` | `name` |
| 8 | `{"phrase":"(aktivera\|sätt\|kör\|tänd) scenen {name} köket","prefix":""}` | `name` |


## Slot Value Lists

### `name`

| Slot | Mode |
|---|---|
| `name` | wildcard = `false` |

