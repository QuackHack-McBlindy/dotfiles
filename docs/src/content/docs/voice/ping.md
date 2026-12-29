---
title: ping
description: "Turns kitchen fan on/off"
---

| Property | Value |
|---|---|
| description | Turns kitchen fan on/off |
| enable | true |
| priority | 2 |
| fuzzy.enable | true |
| fuzzy.threshold | 0.5 |

## Sentences

| # | Pattern | Slots Used |
|---|---|---|
| 1 | `{"phrase":"(ping\|pinga\|pling\|plinga\|kling\|klinga) {device}","prefix":""}` | `device` |


## Slot Value Lists

### `device`

| Slot | Mode |
|---|---|
| `device` | wildcard = `false` |

