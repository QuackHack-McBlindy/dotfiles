---
title: countdown
description: "Set a countdown on a Zigduck device (turns off after N seconds)."
---

| Property | Value |
|---|---|
| description | Set a countdown on a Zigduck device (turns off after N seconds). |
| enable | true |
| priority | 2 |
| fuzzy.enable | true |
| fuzzy.threshold | 0.5 |

## Sentences

| # | Pattern | Slots Used |
|---|---|---|
| 1 | `{"phrase":"sätt {seconds} sekunders (nedräkning\|countdown) på {device}","prefix":""}` | `device`, `seconds` |
| 2 | `{"phrase":"låt {device} stänga om {seconds} sekunder","prefix":""}` | `device`, `seconds` |
| 3 | `{"phrase":"sätt {device} att stänga om {seconds} sekunder","prefix":""}` | `device`, `seconds` |
| 4 | `{"phrase":"stäng {device} om {seconds} sekunder","prefix":""}` | `device`, `seconds` |
| 5 | `{"phrase":"sätt (nedräkning\|countdown) {seconds} på {device}","prefix":""}` | `device`, `seconds` |
| 6 | `{"phrase":"sätt {device} (nedräkning\|countdown) {seconds}","prefix":""}` | `device`, `seconds` |
| 7 | `{"phrase":"stoppa (nedräkning\|countdown) på {device}","prefix":""}` | `device` |
| 8 | `{"phrase":"avbryt (nedräkning\|countdown) på {device}","prefix":""}` | `device` |


## Slot Value Lists

### `device`

| Slot | Mode |
|---|---|
| `device` | wildcard = `false` |

### `seconds`

| Slot | Mode |
|---|---|
| `seconds` | wildcard = `false` |

