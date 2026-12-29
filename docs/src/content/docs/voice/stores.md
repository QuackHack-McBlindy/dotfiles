---
title: stores
description: "Finds nearby stores using OpenStreetMap data with fuzzy name matching. Returns results with opening hours."
---

| Property | Value |
|---|---|
| description | Finds nearby stores using OpenStreetMap data with fuzzy name matching. Returns results with opening hours. |
| enable | true |
| priority | 3 |
| fuzzy.enable | true |
| fuzzy.threshold | 0.8 |

## Sentences

| # | Pattern | Slots Used |
|---|---|---|
| 1 | `{"phrase":"vilken tid (öppnar\|stänger) {store_name}","prefix":""}` | `store_name` |
| 2 | `{"phrase":"vad har {store_name} för öppettider","prefix":""}` | `store_name` |
| 3 | `{"phrase":"var är närmaste {store_name}","prefix":""}` | `store_name` |
| 4 | `{"phrase":"finns det någon {store_name} i närheten","prefix":""}` | `store_name` |
| 5 | `{"phrase":"när stänger {store_name}","prefix":""}` | `store_name` |
| 6 | `{"phrase":"när öppnar {store_name}","prefix":""}` | `store_name` |


## Slot Value Lists

### `store_name`

| Slot | Mode |
|---|---|
| `store_name` | wildcard = `true` |

