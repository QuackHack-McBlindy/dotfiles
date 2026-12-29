---
title: calendar
description: "Calendar assistant. Provides easy calendar access. Interactive terminal calendar, or manage the calendar through yo commands or with voice."
---

| Property | Value |
|---|---|
| description | Calendar assistant. Provides easy calendar access. Interactive terminal calendar, or manage the calendar through yo commands or with voice. |
| enable | true |
| priority | 3 |
| fuzzy.enable | true |
| fuzzy.threshold | 0.8 |

## Sentences

| # | Pattern | Slots Used |
|---|---|---|
| 1 | `{"phrase":"vad har jag planerat [idag\|imorgon]","prefix":""}` | — |
| 2 | `{"phrase":"visa min kalender för {day}","prefix":""}` | `day` |
| 3 | `{"phrase":"har jag något inbokat [idag\|imorgon]","prefix":""}` | — |
| 4 | `{"phrase":"vad händer [på] [dag] [idag]","prefix":""}` | — |
| 5 | `{"phrase":"vad har jag [i] kalendern [idag]","prefix":""}` | — |
| 6 | `{"phrase":"visa [min] kalender [för] [idag]","prefix":""}` | — |
| 7 | `{"phrase":"kalender [händelser] [idag]","prefix":""}` | — |


## Slot Value Lists

