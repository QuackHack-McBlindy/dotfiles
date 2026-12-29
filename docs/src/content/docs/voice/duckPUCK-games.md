---
title: duckPUCK-games
description: "Hockey Game Assistant. Fetches game schedule/results from SHL or HockeyAllsvenskan and delivers analyzed natural-language responses (TTS)."
---

| Property | Value |
|---|---|
| description | Hockey Game Assistant. Fetches game schedule/results from SHL or HockeyAllsvenskan and delivers analyzed natural-language responses (TTS). |
| enable | true |
| priority | 2 |
| fuzzy.enable | true |
| fuzzy.threshold | 0.8 |

## Sentences

| # | Pattern | Slots Used |
|---|---|---|
| 1 | `{"phrase":"(vad\|hur) (hände\|gick) [det\|matchen] (för\|med) {team} (senast\|igår)","prefix":""}` | `team` |
| 2 | `{"phrase":"(berätta\|visa) (om) {team} (senaste\|sista) match","prefix":""}` | `team` |
| 3 | `{"phrase":"(vilka\|vad) (hände\|resultat) (i\|) hockyn (igår\|senast)","prefix":""}` | — |
| 4 | `{"phrase":"senaste hockymatcherna","prefix":""}` | — |
| 5 | `{"phrase":"allsvenskan matcher","prefix":""}` | — |
| 6 | `{"phrase":"när (är\|spelar) {team} [sin] {type} match","prefix":""}` | `team`, `type` |
| 7 | `{"phrase":"hur har {team} spelat [den] {type} [tiden]","prefix":""}` | `team`, `type` |
| 8 | `{"phrase":"hur (var\|spelade) {team} {type} matchen","prefix":""}` | `team`, `type` |
| 9 | `{"phrase":"(visa\|hitta\|sök) (matchen\|matcher) (mellan\|) {home} (och\|mot) {away}","prefix":""}` | `away`, `home` |
| 10 | `{"phrase":"när [möter\|spelar\|är] [det] {home} [emot\|mot\|vs] {away}","prefix":""}` | `away`, `home` |
| 11 | `{"phrase":"vilken dag [möter\|spelar\|är] [det] {home} [emot\|mot\|vs] {away}","prefix":""}` | `away`, `home` |
| 12 | `{"phrase":"hur länge [kvar] (till\|tills) {home} [möter\|spelar] [emot\|mot\|vs] {away}","prefix":""}` | `away`, `home` |
| 13 | `{"phrase":"spelar {team} {type} (nu\|ikväll)","prefix":""}` | `team`, `type` |
| 14 | `{"phrase":"kolla om {team} spelar {type} (nu\|ikväll)","prefix":""}` | `team`, `type` |
| 15 | `{"phrase":"kolla om {team} {type} match (nu\|ikväll)","prefix":""}` | `team`, `type` |
| 16 | `{"phrase":"{team} spelar {type} nu","prefix":""}` | `team`, `type` |


## Slot Value Lists

### `away`

| Slot | Mode |
|---|---|
| `away` | wildcard = `false` |

### `home`

| Slot | Mode |
|---|---|
| `home` | wildcard = `false` |

### `team`

| Slot | Mode |
|---|---|
| `team` | wildcard = `false` |

### `type`

| Slot | Mode |
|---|---|
| `type` | wildcard = `false` |

