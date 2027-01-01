---
title: tv
description: "Android TV Controller. Fuzzy search all media types and creates playlist and serves over webserver for casting."
---

| Property | Value |
|---|---|
| description | Android TV Controller. Fuzzy search all media types and creates playlist and serves over webserver for casting. |
| enable | true |
| priority | 3 |
| fuzzy.enable | true |
| fuzzy.threshold | 0.8 |

## Sentences

| # | Pattern | Slots Used |
|---|---|---|
| 1 | `{"phrase":"[jag] (spel\|spela\|kör\|start\|starta) [upp\|igång] {typ} {search} (säsong\|season) {season} i {room}","prefix":""}` | `room`, `search`, `season`, `typ` |
| 2 | `{"phrase":"jag vill se {typ} {search} (säsong\|season) {season} i {room}","prefix":""}` | `room`, `search`, `season`, `typ` |
| 3 | `{"phrase":"[jag] (spel\|spela\|kör\|start\|starta) [upp\|igång] {typ} {search} (säsong\|season) {season}","prefix":""}` | `search`, `season`, `typ` |
| 4 | `{"phrase":"jag vill se {typ} {search} (säsong\|season) {season}","prefix":""}` | `search`, `season`, `typ` |
| 5 | `{"phrase":"[jag] (spel\|spela\|kör\|start\|starta) [upp\|igång] {typ} {search} i {room}","prefix":""}` | `room`, `search`, `typ` |
| 6 | `{"phrase":"jag vill se {typ} {search} i {room}","prefix":""}` | `room`, `search`, `typ` |
| 7 | `{"phrase":"jag vill lyssna på {typ} i {room}","prefix":""}` | `room`, `typ` |
| 8 | `{"phrase":"jag vill höra {typ} {search} i {room}","prefix":""}` | `room`, `search`, `typ` |
| 9 | `{"phrase":"{typ} (volym\|volymen\|avsnitt\|avsnittet\|låt\|låten\|skiten) i {room}","prefix":""}` | `room`, `typ` |
| 10 | `{"phrase":"tv {typ} i {room}","prefix":""}` | `room`, `typ` |
| 11 | `{"phrase":"[jag] (spel\|spela\|kör\|start\|starta) [upp\|igång] {typ} {search}","prefix":""}` | `search`, `typ` |
| 12 | `{"phrase":"jag vill se {typ} {search}","prefix":""}` | `search`, `typ` |
| 13 | `{"phrase":"jag vill lyssna på [mina] {typ}","prefix":""}` | `typ` |
| 14 | `{"phrase":"jag vill höra [mina] {typ}","prefix":""}` | `typ` |
| 15 | `{"phrase":"spela upp mina {typ} [låtar]","prefix":""}` | `typ` |
| 16 | `{"phrase":"{typ} (volym\|volymen\|avsnitt\|avsnittet\|låt\|låten\|skiten)","prefix":""}` | `typ` |
| 17 | `{"phrase":"tv {typ}","prefix":""}` | `typ` |
| 18 | `{"phrase":"{typ} i [favoriter\|spellistan]","prefix":""}` | `typ` |
| 19 | `{"phrase":"{typ} den här [låten] i [favoriter\|spellistan]","prefix":""}` | `typ` |
| 20 | `{"phrase":"{typ} till [den] [här] [låten] i [favoriter\|spellistan]","prefix":""}` | `typ` |
| 21 | `{"phrase":"(ring\|hitta) {typ} i {room}","prefix":""}` | `room`, `typ` |
| 22 | `{"phrase":"(ring\|hitta) {typ}","prefix":""}` | `typ` |


## Slot Value Lists

### `room`

| Slot | Mode |
|---|---|
| `room` | wildcard = `false` |

### `search`

| Slot | Mode |
|---|---|
| `search` | wildcard = `true` |

### `season`

| Slot | Mode |
|---|---|
| `season` | wildcard = `false` |

### `typ`

| Slot | Mode |
|---|---|
| `typ` | wildcard = `false` |

