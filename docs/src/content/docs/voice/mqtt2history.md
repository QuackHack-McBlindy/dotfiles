---
title: mqtt2history
description: "Save an MQTT payload field into a JSON history file for the frontend."
---

| Property | Value |
|---|---|
| description | Save an MQTT payload field into a JSON history file for the frontend. |
| enable | true |
| priority | 5 |
| fuzzy.enable | true |
| fuzzy.threshold | 0.9 |

## Sentences

| # | Pattern | Slots Used |
|---|---|---|
| 1 | `{"phrase":"spara {field} i {file}","prefix":""}` | `field`, `file` |


## Slot Value Lists

### `field`

| Slot | Mode |
|---|---|
| `field` | wildcard = `true` |

### `file`

| Slot | Mode |
|---|---|
| `file` | wildcard = `true` |

