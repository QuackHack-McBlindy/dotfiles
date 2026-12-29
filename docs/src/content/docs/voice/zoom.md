---
title: zoom
description: "Magnify the display enough even a blind duck can see a little.."
---

| Property | Value |
|---|---|
| description | Magnify the display enough even a blind duck can see a little.. |
| enable | true |
| priority | 5 |
| fuzzy.enable | false |
| fuzzy.threshold | 0.8 |

## Sentences

| # | Pattern | Slots Used |
|---|---|---|
| 1 | `{"phrase":"(zoom\|zooma) {action}","prefix":""}` | `action` |
| 2 | `{"phrase":"förstoring {action}","prefix":""}` | `action` |
| 3 | `{"phrase":"{action} (förstoring\|förstoringen\|zoom\|zoomen)","prefix":""}` | `action` |


## Slot Value Lists

### `action`

| Slot | Mode |
|---|---|
| `action` | wildcard = `false` |

