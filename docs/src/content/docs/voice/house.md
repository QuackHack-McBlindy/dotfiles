---
title: house
description: "High-performance unified CLI for controlling all smart home devices."
---

| Property | Value |
|---|---|
| description | High-performance unified CLI for controlling all smart home devices. |
| enable | true |
| priority | 2 |
| fuzzy.enable | true |
| fuzzy.threshold | 0.5 |

## Sentences

| # | Pattern | Slots Used |
|---|---|---|
| 1 | `{"phrase":"{device} [sätt\|slå\|stäng] {state} i {room} [{when}] och [ändra] färg[en] [till] {color} [och] ljusstyrka[n] [till] {brightness} procent","prefix":""}` | `brightness`, `color`, `device`, `room`, `state`, `when` |
| 2 | `{"phrase":"{device} [sätt\|slå\|stäng] {state} i {room} och [ändra] färg[en] [till] {color} [och] ljusstyrka[n] [till] {brightness} procent","prefix":""}` | `brightness`, `color`, `device`, `room`, `state` |
| 3 | `{"phrase":"[sätt\|slå\|stäng] {state} {device} [till] {color} [färg] [och] {brightness} procent [ljusstyrka]","prefix":""}` | `brightness`, `color`, `device`, `state` |
| 4 | `{"phrase":"[sätt\|slå\|stäng] {state} {room} [till] {color} [färg] [och] {brightness} procent [ljusstyrka]","prefix":""}` | `brightness`, `color`, `room`, `state` |
| 5 | `{"phrase":"[sätt\|slå\|stäng] {state} {room} och [ljusstyrka\|ljusstyrkan] {brightness} procent","prefix":""}` | `brightness`, `room`, `state` |
| 6 | `{"phrase":"(sätt\|ställ\|ändra\|justera) {device} till {brightness} procent","prefix":""}` | `brightness`, `device` |
| 7 | `{"phrase":"(sätt\|ställ\|ändra\|justera) ljusstyrkan [på] {device} till {brightness} procent","prefix":""}` | `brightness`, `device` |
| 8 | `{"phrase":"(gör\|ställ) {device} (ljusare\|mörkare)","prefix":""}` | `device` |
| 9 | `{"phrase":"{device} till {brightness} procent","prefix":""}` | `brightness`, `device` |
| 10 | `{"phrase":"{brightness} procent [ljusstyrka] på {device}","prefix":""}` | `brightness`, `device` |
| 11 | `{"phrase":"{brightness} procent [ljusstyrka] i {room}","prefix":""}` | `brightness`, `room` |
| 12 | `{"phrase":"{scene} (belysning\|belysningen)","prefix":""}` | `scene` |
| 13 | `{"phrase":"{scene} (lamp\|lampor\|lamporna\|allt\|ljus\|ljuset)","prefix":""}` | `scene` |
| 14 | `{"phrase":"släck (lamp\|lampor\|lamporna\|allt\|ljus\|ljuset) [igen] {scene} [som] [fan] [utav] [helvete]","prefix":""}` | `scene` |
| 15 | `{"phrase":"[sätt\|slå\|stäng] {state} {device} (lampor\|igen)","prefix":""}` | `device`, `state` |
| 16 | `{"phrase":"[sätt\|slå\|stäng] {state} [alla\|allt] (lampor\|lamporna\|ljus) i {room}","prefix":""}` | `room`, `state` |
| 17 | `{"phrase":"[sätt\|slå\|stäng] {state} (lamporna\|ljusen) [i] {room}","prefix":""}` | `room`, `state` |
| 18 | `{"phrase":"[sätt\|slå\|stäng] {state} {room}","prefix":""}` | `room`, `state` |
| 19 | `{"phrase":"[sätt\|slå\|stäng] {state} belysningen i {room}","prefix":""}` | `room`, `state` |
| 20 | `{"phrase":"[sätt\|slå\|stäng] {state} [på\|av] i {room}","prefix":""}` | `room`, `state` |
| 21 | `{"phrase":"[sätt\|slå\|stäng] {state} [alla\|allt] (lampor\|lamporna\|ljus) i {room}","prefix":""}` | `room`, `state` |
| 22 | `{"phrase":"[sätt\|slå\|stäng] {state} {device}","prefix":""}` | `device`, `state` |
| 23 | `{"phrase":"(ändra\|gör) färgen [på\|i] {device} till {color}","prefix":""}` | `color`, `device` |
| 24 | `{"phrase":"(ändra\|gör) {device} {color}","prefix":""}` | `color`, `device` |
| 25 | `{"phrase":"(ändra\|gör) {room} {color}","prefix":""}` | `color`, `room` |
| 26 | `{"phrase":"justera {device} till {brightness} procent","prefix":""}` | `brightness`, `device` |
| 27 | `{"phrase":"vad är {get-temp} i {room} [just] [nu]","prefix":""}` | `room` |
| 28 | `{"phrase":"vad är det för {get-temp} i {room} [nu]","prefix":""}` | `room` |
| 29 | `{"phrase":"hur många {get-temp} är det i {room} [just] [nu]","prefix":""}` | `room` |
| 30 | `{"phrase":"hur {get-temp} är det i {room} [just] [nu]","prefix":""}` | `room` |
| 31 | `{"phrase":"(hissa\|dra\|veva\|ta) {blinds} (persienner\|persiennerna)","prefix":""}` | `blinds` |
| 32 | `{"phrase":"{scene} [alla] (lampor\|lamporna\|ljuset\|ljusen)","prefix":""}` | `scene` |
| 33 | `{"phrase":"(långsam\|långsamt\|sakta\|slowly) släck [i] {scene}","prefix":""}` | `scene` |
| 34 | `{"phrase":"(släck\|stäng) {scene} (långsam\|långsamt\|sakta)","prefix":""}` | `scene` |


## Slot Value Lists

### `all-lights`

| Slot | Mode |
|---|---|
| `all-lights` | wildcard = `false` |

### `blinds`

| Slot | Mode |
|---|---|
| `blinds` | wildcard = `false` |

### `brightness`

| Slot | Mode |
|---|---|
| `brightness` | wildcard = `false` |

### `color`

| Slot | Mode |
|---|---|
| `color` | wildcard = `false` |

### `device`

| Slot | Mode |
|---|---|
| `device` | wildcard = `false` |

### `room`

| Slot | Mode |
|---|---|
| `room` | wildcard = `false` |

### `scene`

| Slot | Mode |
|---|---|
| `scene` | wildcard = `false` |

### `state`

| Slot | Mode |
|---|---|
| `state` | wildcard = `false` |

### `temperature`

| Slot | Mode |
|---|---|
| `temperature` | wildcard = `false` |

