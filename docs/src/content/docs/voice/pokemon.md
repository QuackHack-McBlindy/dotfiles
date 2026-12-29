---
title: pokemon
description: "Search user defined Pokémon using PokéNix, or ask the Pokédex any Pokémon related question."
---

| Property | Value |
|---|---|
| description | Search user defined Pokémon using PokéNix, or ask the Pokédex any Pokémon related question. |
| enable | true |
| priority | 5 |
| fuzzy.enable | true |
| fuzzy.threshold | 0.5 |

## Sentences

| # | Pattern | Slots Used |
|---|---|---|
| 1 | `{"phrase":"har (ja\|jag) [någon\|nån\|en] {pokemon} [i] [en] {ball} [ball] (me\|med) egg {em} och {ha}","prefix":""}` | `ball`, `em`, `ha`, `pokemon` |
| 2 | `{"phrase":"har (ja\|jag) [någon\|nån\|en] {pokemon} [i] [en] {ball} [ball] (me\|med) {ha} och egg {em}","prefix":""}` | `ball`, `em`, `ha`, `pokemon` |
| 3 | `{"phrase":"har (ja\|jag) [någon\|nån] {pokemon} i {ball} [ball] med egg [{em}] [och] {ha}","prefix":""}` | `ball`, `em`, `ha`, `pokemon` |
| 4 | `{"phrase":"har (ja\|jag) [någon\|nån] {pokemon} i {ball} [ball] med {ha} [och] egg [{em}]","prefix":""}` | `ball`, `em`, `ha`, `pokemon` |
| 5 | `{"phrase":"har (ja\|jag) [någon\|nån\|en] {pokemon} [i] [en] {ball} [ball] (me\|med) egg {em}","prefix":""}` | `ball`, `em`, `pokemon` |
| 6 | `{"phrase":"har (ja\|jag) [någon\|nån\|en] {pokemon} [i] [en] {ball} [ball] (me\|med) {ha}","prefix":""}` | `ball`, `ha`, `pokemon` |
| 7 | `{"phrase":"har (ja\|jag) [någon\|nån\|en] {pokemon} [i] [en] {ball} [ball]","prefix":""}` | `ball`, `pokemon` |
| 8 | `{"phrase":"har (ja\|jag) [någon\|nån\|en] {pokemon} [i] [en] {ball}","prefix":""}` | `ball`, `pokemon` |
| 9 | `{"phrase":"har (ja\|jag) [någon\|nån] {pokemon} [med] {iv} [i] {stats}","prefix":""}` | `iv`, `pokemon`, `stats` |
| 10 | `{"phrase":"har (ja\|jag) [någon\|nån] [med] {iv} [i] {stats}","prefix":""}` | `iv`, `stats` |
| 11 | `{"phrase":"har (ja\|jag) [någon\|nån] {pokemon} [med] {ha}","prefix":""}` | `ha`, `pokemon` |
| 12 | `{"phrase":"har (ja\|jag) [någon\|nån] {pokemon} {shiny}","prefix":""}` | `pokemon`, `shiny` |
| 13 | `{"phrase":"har (ja\|jag) [någon\|nån\|en] {shiny} {pokemon}","prefix":""}` | `pokemon`, `shiny` |
| 14 | `{"phrase":"vilken pokemon [har\|är] nummer {dex}","prefix":""}` | `dex` |
| 15 | `{"phrase":"vilka [egg] {em} har {pokemon}","prefix":""}` | `em`, `pokemon` |
| 16 | `{"phrase":"har (ja\|jag) [någon\|nån] pokemon med {ribbons}","prefix":""}` | `ribbons` |
| 17 | `{"phrase":"har (ja\|jag) [någon\|nån] pokemon med {ribbon} ribbon","prefix":""}` | `ribbon` |
| 18 | `{"phrase":"hur många {many} [har\|äger] (ja\|jag)","prefix":""}` | `many` |
| 19 | `{"phrase":"hur många {many} finns det","prefix":""}` | `many` |
| 20 | `{"phrase":"(vilken\|vilket) {question} [är\|har] {pokemon}","prefix":""}` | `pokemon`, `question` |
| 21 | `{"phrase":"(vilken\|vilket) {question} är {move}","prefix":""}` | `move`, `question` |
| 22 | `{"phrase":"vad [är] {pokemon} för {question}","prefix":""}` | `pokemon`, `question` |
| 23 | `{"phrase":"(var\|vart) {question} [är] {pokemon}","prefix":""}` | `pokemon`, `question` |
| 24 | `{"phrase":"vad (utvecklas\|envolvar\|envolve\|evolve) {pokemon} [till] {question}","prefix":""}` | `pokemon`, `question` |
| 25 | `{"phrase":"(vilken\|vad) {question} (utvecklas\|evolvesfrom) {pokemon}","prefix":""}` | `pokemon`, `question` |
| 26 | `{"phrase":"hur [lätt\|mycket] {question} [är] [en] {pokemon} [egentligen]","prefix":""}` | `pokemon`, `question` |
| 27 | `{"phrase":"vad {question} [en] {pokemon}","prefix":""}` | `pokemon`, `question` |
| 28 | `{"phrase":"när {question} [en] {pokemon}","prefix":""}` | `pokemon`, `question` |
| 29 | `{"phrase":"i vilken level {question} [sig] [en] {pokemon} {move}","prefix":""}` | `move`, `pokemon`, `question` |
| 30 | `{"phrase":"i vilken level {question} [sig] [en] {pokemon}","prefix":""}` | `pokemon`, `question` |
| 31 | `{"phrase":"vilka [egg] {question} [är\|har] {pokemon} [i]","prefix":""}` | `pokemon`, `question` |
| 32 | `{"phrase":"vad har {pokemon} för {question} [ability]","prefix":""}` | `pokemon`, `question` |
| 33 | `{"phrase":"har (ja\|jag) [någon\|nån\|några] [pokemon] [med] {question}","prefix":""}` | `question` |
| 34 | `{"phrase":"har (ja\|jag) [någon\|nån] {pokemon}","prefix":""}` | `pokemon` |


## Slot Value Lists

### `ability`

| Slot | Mode |
|---|---|
| `ability` | wildcard = `false` |

### `ball`

| Slot | Mode |
|---|---|
| `ball` | wildcard = `false` |

### `dex`

| Slot | Mode |
|---|---|
| `dex` | wildcard = `false` |

### `eggMoves`

| Slot | Mode |
|---|---|
| `eggMoves` | wildcard = `true` |

### `em`

| Slot | Mode |
|---|---|
| `em` | wildcard = `false` |

### `ev`

| Slot | Mode |
|---|---|
| `ev` | wildcard = `false` |

### `events`

| Slot | Mode |
|---|---|
| `events` | wildcard = `false` |

### `ha`

| Slot | Mode |
|---|---|
| `ha` | wildcard = `false` |

### `iv`

| Slot | Mode |
|---|---|
| `iv` | wildcard = `false` |

### `level`

| Slot | Mode |
|---|---|
| `level` | wildcard = `false` |

### `many`

| Slot | Mode |
|---|---|
| `many` | wildcard = `false` |

### `move`

| Slot | Mode |
|---|---|
| `move` | wildcard = `false` |

### `pokemon`

| Slot | Mode |
|---|---|
| `pokemon` | wildcard = `false` |

### `question`

| Slot | Mode |
|---|---|
| `question` | wildcard = `false` |

### `ribbon`

| Slot | Mode |
|---|---|
| `ribbon` | wildcard = `false` |

### `ribbons`

| Slot | Mode |
|---|---|
| `ribbons` | wildcard = `false` |

### `shiny`

| Slot | Mode |
|---|---|
| `shiny` | wildcard = `false` |

### `stats`

| Slot | Mode |
|---|---|
| `stats` | wildcard = `false` |

