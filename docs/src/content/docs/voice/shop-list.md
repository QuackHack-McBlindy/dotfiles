---
title: shop-list
description: "Shopping list management"
---

| Property | Value |
|---|---|
| description | Shopping list management |
| enable | true |
| priority | 4 |
| fuzzy.enable | true |
| fuzzy.threshold | 0.8 |

## Sentences

| # | Pattern | Slots Used |
|---|---|---|
| 1 | `{"phrase":"{operation} till {item} i (inköpslistan\|shoppinglistan)","prefix":""}` | `item`, `operation` |
| 2 | `{"phrase":"{operation} {item} till (inköpslistan\|shoppinglistan)","prefix":""}` | `item`, `operation` |
| 3 | `{"phrase":"{operation} till {item} på listan","prefix":""}` | `item`, `operation` |
| 4 | `{"phrase":"{operation} till {item}","prefix":""}` | `item`, `operation` |
| 5 | `{"phrase":"{operation} {item} på (inköpslistan\|shoppinglistan)","prefix":""}` | `item`, `operation` |
| 6 | `{"phrase":"{operation} [bort] {item} (från\|i) (inköpslistan\|shoppinglistan)","prefix":""}` | `item`, `operation` |
| 7 | `{"phrase":"{operation} [bort] {item} (från\|i) listan","prefix":""}` | `item`, `operation` |
| 8 | `{"phrase":"{operation} bort {item}","prefix":""}` | `item`, `operation` |
| 9 | `{"phrase":"{operation} {item} från listan","prefix":""}` | `item`, `operation` |
| 10 | `{"phrase":"{list} (inköpslistan\|shopping) [listan]","prefix":""}` | `list` |
| 11 | `{"phrase":"{list} finns på inköpslistan","prefix":""}` | `list` |
| 12 | `{"phrase":"{list} listan","prefix":""}` | `list` |
| 13 | `{"phrase":"{list} är på listan","prefix":""}` | `list` |


## Slot Value Lists

### `item`

| Slot | Mode |
|---|---|
| `item` | wildcard = `true` |

### `list`

| Slot | Mode |
|---|---|
| `list` | wildcard = `false` |

### `operation`

| Slot | Mode |
|---|---|
| `operation` | wildcard = `false` |

