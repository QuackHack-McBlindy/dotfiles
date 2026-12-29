---
title: tv-guide
description: "Show the current TV-guide with progress bars"
---

| Property | Value |
|---|---|
| description | Show the current TV-guide with progress bars |
| enable | true |
| priority | 3 |
| fuzzy.enable | true |
| fuzzy.threshold | 0.8 |

## Sentences

| # | Pattern | Slots Used |
|---|---|---|
| 1 | `{"phrase":"vilken kanal (spela\|spelas\|sänds\|går\|är) {search} på","prefix":""}` | `search` |
| 2 | `{"phrase":"släng igång (live\|livetv\|live-tv\|lajv\|lajvtv) [tv]  {search} [för\|fort] [som] [fan]","prefix":""}` | `search` |
| 3 | `{"phrase":"vad (sänds\|visas\|spelas\|går) på [kanal] {channel} [just nu]","prefix":""}` | `channel` |
| 4 | `{"phrase":"(tv-guide\|tvguide)","prefix":""}` | — |
| 5 | `{"phrase":"visa [mig] [tv] (tv-tablå\|tv-tablån\|tv-guide\|tv-guiden\|guide\|guiden\|tablån)","prefix":""}` | — |
| 6 | `{"phrase":"visa [mig] tv tablån","prefix":""}` | — |
| 7 | `{"phrase":"vad (visa\|visas\|går\|sänds\|spelas) på tv [just] [nu]","prefix":""}` | — |


## Slot Value Lists

### `channel`

| Slot | Mode |
|---|---|
| `channel` | wildcard = `false` |

### `search`

| Slot | Mode |
|---|---|
| `search` | wildcard = `true` |

