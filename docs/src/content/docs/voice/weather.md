---
title: weather
description: "Weather Assistant. Ask anything weather related (3 day forecast)"
---

| Property | Value |
|---|---|
| description | Weather Assistant. Ask anything weather related (3 day forecast) |
| enable | true |
| priority | 3 |
| fuzzy.enable | true |
| fuzzy.threshold | 0.8 |

## Sentences

| # | Pattern | Slots Used |
|---|---|---|
| 1 | `{"phrase":"(vad\|hur) (är\|blir) [det] [för] (vädret\|väder) i {location}","prefix":""}` | `location` |
| 2 | `{"phrase":"vädret [i\|på] {loction}","prefix":""}` | `loction` |
| 3 | `{"phrase":"hur (blir\|är) vädret [på] {day} i {location}","prefix":""}` | `day`, `location` |
| 4 | `{"phrase":"hur (varmt\|kallt) (blir\|är) det [på] {day} i {location}","prefix":""}` | `day`, `location` |
| 5 | `{"phrase":"vad blir det för väder [på] {day} i {location}","prefix":""}` | `day`, `location` |
| 6 | `{"phrase":"hur {condition} (är\|blir) det på {day} i {location}","prefix":""}` | `condition`, `day`, `location` |
| 7 | `{"phrase":"(kommer\|blir) det [att] {condition} [på] {day} i {location}","prefix":""}` | `condition`, `day`, `location` |
| 8 | `{"phrase":"hur {condition} är det i {location}","prefix":""}` | `condition`, `location` |
| 9 | `{"phrase":"kommer det att {condition} [på] {day} i {location}","prefix":""}` | `condition`, `day`, `location` |


## Slot Value Lists

### `condition`

| Slot | Mode |
|---|---|
| `condition` | wildcard = `false` |

### `day`

| Slot | Mode |
|---|---|
| `day` | wildcard = `false` |

