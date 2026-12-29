---
title: state
description: "High-performance unified CLI for controlling all smart home devices."
---

| Property | Value |
|---|---|
| description | High-performance unified CLI for controlling all smart home devices. |
| enable | true |
| priority | 3 |
| fuzzy.enable | true |
| fuzzy.threshold | 0.8 |

## Sentences

| # | Pattern | Slots Used |
|---|---|---|
| 1 | `{"phrase":"det {reverse} (är\|finns) {state} i {room}","prefix":""}` | `reverse`, `room`, `state` |
| 2 | `{"phrase":"det {reverse} (är\|finns) {state} i {device}","prefix":""}` | `device`, `reverse`, `state` |
| 3 | `{"phrase":"{device} {reverse} är {state}","prefix":""}` | `device`, `reverse`, `state` |
| 4 | `{"phrase":"kolla om {device} är {state}","prefix":""}` | `device`, `state` |
| 5 | `{"phrase":"kolla om {device} i {room} är {state}","prefix":""}` | `device`, `room`, `state` |
| 6 | `{"phrase":"kontrollera om {device} är {state}","prefix":""}` | `device`, `state` |
| 7 | `{"phrase":"kontrollera om {device} i {room} är {state}","prefix":""}` | `device`, `room`, `state` |
| 8 | `{"phrase":"är det {state} i {room}","prefix":""}` | `room`, `state` |
| 9 | `{"phrase":"kolla om det är {state} i {room}","prefix":""}` | `room`, `state` |
| 10 | `{"phrase":"det är {state} i {room}","prefix":""}` | `room`, `state` |
| 11 | `{"phrase":"det är {state} i {device}","prefix":""}` | `device`, `state` |
| 12 | `{"phrase":"det finns {state} i {room}","prefix":""}` | `room`, `state` |
| 13 | `{"phrase":"rörelse i {room}","prefix":""}` | `room` |
| 14 | `{"phrase":"status [på] {device}","prefix":""}` | `device` |
| 15 | `{"phrase":"status [i] {room}","prefix":""}` | `room` |
| 16 | `{"phrase":"visa status [för] {device}","prefix":""}` | `device` |
| 17 | `{"phrase":"visa status [i] {room}","prefix":""}` | `room` |
| 18 | `{"phrase":"status [för] (alla\|allt\|all) (enheter\|lampor)","prefix":""}` | — |
| 19 | `{"phrase":"vilket läge är {device} i","prefix":""}` | `device` |
| 20 | `{"phrase":"vilket tillstånd har {device}","prefix":""}` | `device` |
| 21 | `{"phrase":"hur mycket {state} har {device}","prefix":""}` | `device`, `state` |
| 22 | `{"phrase":"vilken {state} har {device}","prefix":""}` | `device`, `state` |
| 23 | `{"phrase":"vilken position har {device}","prefix":""}` | `device` |
| 24 | `{"phrase":"{device} är {state}","prefix":""}` | `device`, `state` |


## Slot Value Lists

### `device`

| Slot | Mode |
|---|---|
| `device` | wildcard = `false` |

### `reverse`

| Slot | Mode |
|---|---|
| `reverse` | wildcard = `false` |

### `room`

| Slot | Mode |
|---|---|
| `room` | wildcard = `false` |

### `state`

| Slot | Mode |
|---|---|
| `state` | wildcard = `false` |

