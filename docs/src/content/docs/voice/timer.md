---
title: timer
description: "Set a timer"
---

| Property | Value |
|---|---|
| description | Set a timer |
| enable | true |
| priority | 3 |
| fuzzy.enable | true |
| fuzzy.threshold | 0.8 |

## Sentences

| # | Pattern | Slots Used |
|---|---|---|
| 1 | `{"phrase":"(skapa\|ställ\|sätt\|starta) [en] (time\|timer\|timern) [på] {hours} (timme\|timmar) {minutes} (minut\|minuter) {seconds} (sekund\|sekunder)","prefix":""}` | `hours`, `minutes`, `seconds` |
| 2 | `{"phrase":"(skapa\|ställ\|sätt\|starta) [en] (time\|timer\|timern) [på] {minutes} (minut\|minuter) [och] {seconds} (sekund\|sekunder)","prefix":""}` | `minutes`, `seconds` |
| 3 | `{"phrase":"(skapa\|ställ\|sätt\|starta) [en] (time\|timer\|timern) [på] {minutes} (minut\|minuter)","prefix":""}` | `minutes` |
| 4 | `{"phrase":"hur {list} är det kvar på (time\|timer\|timern)","prefix":""}` | `list` |
| 5 | `{"phrase":"tid {list} på (time\|timer\|timern)","prefix":""}` | `list` |
| 6 | `{"phrase":"när {list} (time\|timer\|timern)","prefix":""}` | `list` |


## Slot Value Lists

### `hours`

| Slot | Mode |
|---|---|
| `hours` | wildcard = `false` |

### `list`

| Slot | Mode |
|---|---|
| `list` | wildcard = `false` |

### `minutes`

| Slot | Mode |
|---|---|
| `minutes` | wildcard = `false` |

### `seconds`

| Slot | Mode |
|---|---|
| `seconds` | wildcard = `false` |

