---
title: extract
description: "Extract the value between two segments in MQTT_TOPIC and overwrite it."
---

| Property | Value |
|---|---|
| description | Extract the value between two segments in MQTT_TOPIC and overwrite it. |
| enable | true |
| priority | 5 |
| fuzzy.enable | true |
| fuzzy.threshold | 0.8 |

## Sentences

| # | Pattern | Slots Used |
|---|---|---|
| 1 | `{"phrase":"(plocka\|extrakt\|extract\|extrahera) [ut] värdet mellan {x} och {y} i [mqtt\|mosquitto\|mygga] (mqtt-ämnet\|mqtt-topic\|topic\|ämnet) och spara variabeln","prefix":""}` | `x`, `y` |
| 2 | `{"phrase":"(plocka\|extrakt\|extract\|extrahera) [ut] värdet mellan {x} och {y} (från\|i) variabeln {variable}","prefix":""}` | `variable`, `x`, `y` |


## Slot Value Lists

### `variable`

| Slot | Mode |
|---|---|
| `variable` | wildcard = `true` |

### `x`

| Slot | Mode |
|---|---|
| `x` | wildcard = `true` |

### `y`

| Slot | Mode |
|---|---|
| `y` | wildcard = `true` |

