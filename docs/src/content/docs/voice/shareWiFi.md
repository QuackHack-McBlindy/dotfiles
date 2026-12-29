---
title: shareWiFi
description: "creates a QR code of guest WiFi and push image to iPhone"
---

| Property | Value |
|---|---|
| description | creates a QR code of guest WiFi and push image to iPhone |
| enable | true |
| priority | 3 |
| fuzzy.enable | true |
| fuzzy.threshold | 0.8 |

## Sentences

| # | Pattern | Slots Used |
|---|---|---|
| 1 | `{"phrase":"dela [gäst] (wifi\|internet)","prefix":""}` | — |
| 2 | `{"phrase":"(internet\|wifi) delning","prefix":""}` | — |
| 3 | `{"phrase":"dela [mitt] (internet\|wifi) för gäster","prefix":""}` | — |
| 4 | `{"phrase":"dela [mitt] (internet\|wifi)","prefix":""}` | — |


## Slot Value Lists

