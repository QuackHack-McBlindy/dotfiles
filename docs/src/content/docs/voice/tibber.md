---
title: tibber
description: "Fetches home electricity price data and starts/stops XMRig based on price. "
---

| Property | Value |
|---|---|
| description | Fetches home electricity price data and starts/stops XMRig based on price.  |
| enable | true |
| priority | 3 |
| fuzzy.enable | true |
| fuzzy.threshold | 0.8 |

## Sentences

| # | Pattern | Slots Used |
|---|---|---|
| 1 | `{"phrase":"(va\|vad) kostar (strömmen\|elen)","prefix":""}` | — |
| 2 | `{"phrase":"hur mycket kostar (strömmen\|elen)","prefix":""}` | — |
| 3 | `{"phrase":"vad är el[ ]priset [just] [nu]","prefix":""}` | — |


## Slot Value Lists

