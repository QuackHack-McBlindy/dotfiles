---
title: chain
description: "Chain commands.  Splits and dispatches each part sequentially."
---

| Property | Value |
|---|---|
| description | Chain commands.  Splits and dispatches each part sequentially. |
| enable | true |
| priority | 5 |
| fuzzy.enable | true |
| fuzzy.threshold | 0.5 |

## Sentences

| # | Pattern | Slots Used |
|---|---|---|
| 1 | `{"phrase":"{a} (samt\|sedan\|därefter\|slutligen) {b} [och] (samt\|sedan\|därefter\|slutligen) {c} ooh utöver det så {d}","prefix":""}` | `a`, `b`, `c`, `d` |
| 2 | `{"phrase":"{a} (samt\|sedan\|därefter\|slutligen) {b} [och] (samt\|sedan\|därefter\|slutligen) {c} [och] (samt\|sedan\|därefter\|slutligen) {d}","prefix":""}` | `a`, `b`, `c`, `d` |
| 3 | `{"phrase":"{a} (samt\|sedan) {b} [och] (samt\|sedan\|därefter\|slutligen) {c}","prefix":""}` | `a`, `b`, `c` |
| 4 | `{"phrase":"{a} (samt\|sedan) {b}","prefix":""}` | `a`, `b` |


## Slot Value Lists

### `a`

| Slot | Mode |
|---|---|
| `a` | wildcard = `true` |

### `b`

| Slot | Mode |
|---|---|
| `b` | wildcard = `true` |

### `c`

| Slot | Mode |
|---|---|
| `c` | wildcard = `true` |

### `d`

| Slot | Mode |
|---|---|
| `d` | wildcard = `true` |

