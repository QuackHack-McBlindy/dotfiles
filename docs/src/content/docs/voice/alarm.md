---
title: alarm
description: "Set an alarm for a specified time"
---

| Property | Value |
|---|---|
| description | Set an alarm for a specified time |
| enable | true |
| priority | 3 |
| fuzzy.enable | true |
| fuzzy.threshold | 0.8 |

## Sentences

| # | Pattern | Slots Used |
|---|---|---|
| 1 | `{"phrase":"(ställ\|sätt\|start\|starta\|skap\|skapa\|gör\|fixa) [en\|ett] (väckarklocka\|väckarklockan\|larm\|alarm) [på] [klocka\|klockan] {hours} [och] {minutes}","prefix":""}` | `hours`, `minutes` |
| 2 | `{"phrase":"(ställ\|sätt\|start\|starta\|skap\|skapa\|gör\|fixa) [en\|ett] (väckarklocka\|väckarklockan\|larm\|alarm) [på] [klocka\|klockan] {minuteWord} {prep} {hours}","prefix":""}` | `hours`, `minuteWord`, `prep` |
| 3 | `{"phrase":"(ställ\|sätt\|start\|starta\|skap\|skapa\|gör) [en\|ett] (väckarklocka\|väckarklockan\|larm\|alarm) [på] [klocka\|klockan] {prep} {hours}","prefix":""}` | `hours`, `prep` |
| 4 | `{"phrase":"jag vill stiga upp [klock\|klocka\|klockan] {hours} [och] {minutes}","prefix":""}` | `hours`, `minutes` |
| 5 | `{"phrase":"väck mig [klocka\|klockan] {hours} [och] {minutes}","prefix":""}` | `hours`, `minutes` |
| 6 | `{"phrase":"väck mig {minuteWord} {prep} {hours}","prefix":""}` | `hours`, `minuteWord`, `prep` |
| 7 | `{"phrase":"jag vill stiga upp {minuteWord} {prep} {hours}","prefix":""}` | `hours`, `minuteWord`, `prep` |
| 8 | `{"phrase":"väck mig {prep} {hours}","prefix":""}` | `hours`, `prep` |
| 9 | `{"phrase":"jag vill stiga upp {prep} {hours}","prefix":""}` | `hours`, `prep` |
| 10 | `{"phrase":"jag vill {cancel} stiga upp [klock\|klocka\|klockan] {hours} [och] {minutes}","prefix":""}` | `cancel`, `hours`, `minutes` |
| 11 | `{"phrase":"väck {cancel} mig [klocka\|klockan] {hours} [och] {minutes}","prefix":""}` | `cancel`, `hours`, `minutes` |
| 12 | `{"phrase":"väck {cancel} mig {minuteWord} {prep} {hours}","prefix":""}` | `cancel`, `hours`, `minuteWord`, `prep` |
| 13 | `{"phrase":"väck mmig {cancel} [klocka\|klockan] {hours} [och] {minutes}","prefix":""}` | `cancel`, `hours`, `minutes` |
| 14 | `{"phrase":"väck mig {cancel} {minuteWord} {prep} {hours}","prefix":""}` | `cancel`, `hours`, `minuteWord`, `prep` |
| 15 | `{"phrase":"jag vill {cancel} stiga upp {minuteWord} {prep} {hours}","prefix":""}` | `cancel`, `hours`, `minuteWord`, `prep` |
| 16 | `{"phrase":"väck {cancel} mig {prep} {hours}","prefix":""}` | `cancel`, `hours`, `prep` |
| 17 | `{"phrase":"väck mig {cancel} {prep} {hours}","prefix":""}` | `cancel`, `hours`, `prep` |
| 18 | `{"phrase":"jag vill {cancel} stiga upp {prep} {hours}","prefix":""}` | `cancel`, `hours`, `prep` |
| 19 | `{"phrase":"{cancel} alarmet på [klock\|klocka\|klockan] {hours} [och] {minutes}","prefix":""}` | `cancel`, `hours`, `minutes` |
| 20 | `{"phrase":"när ska jag {list} [upp]","prefix":""}` | `list` |
| 21 | `{"phrase":"när {list} min väckarklocka","prefix":""}` | `list` |


## Slot Value Lists

### `cancel`

| Slot | Mode |
|---|---|
| `cancel` | wildcard = `false` |

### `hours`

| Slot | Mode |
|---|---|
| `hours` | wildcard = `false` |

### `list`

| Slot | Mode |
|---|---|
| `list` | wildcard = `false` |

### `minuteWord`

| Slot | Mode |
|---|---|
| `minuteWord` | wildcard = `false` |

### `minutes`

| Slot | Mode |
|---|---|
| `minutes` | wildcard = `false` |

### `prep`

| Slot | Mode |
|---|---|
| `prep` | wildcard = `false` |

