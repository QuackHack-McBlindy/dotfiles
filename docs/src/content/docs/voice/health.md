---
title: health
description: "Check system health report for tihs host & ESP32 devices. Returns JSON structured response and forwards to zigduck."
---

| Property | Value |
|---|---|
| description | Check system health report for tihs host & ESP32 devices. Returns JSON structured response and forwards to zigduck. |
| enable | true |
| priority | 4 |
| fuzzy.enable | true |
| fuzzy.threshold | 0.8 |

## Sentences

| # | Pattern | Slots Used |
|---|---|---|
| 1 | `{"phrase":"hälsocheck","prefix":""}` | — |
| 2 | `{"phrase":"health","prefix":""}` | — |
| 3 | `{"phrase":"health check","prefix":""}` | — |
| 4 | `{"phrase":"hc","prefix":""}` | — |
| 5 | `{"phrase":"hur mår [min] (dator\|datorn\|server)","prefix":""}` | — |


## Slot Value Lists

