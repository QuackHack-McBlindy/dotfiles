---
title: reminder
description: "Reminder Assistant"
---

| Property | Value |
|---|---|
| description | Reminder Assistant |
| enable | true |
| priority | 3 |
| fuzzy.enable | true |
| fuzzy.threshold | 0.8 |

## Sentences

| # | Pattern | Slots Used |
|---|---|---|
| 1 | `{"phrase":"påminn [mig] om [att] {about}","prefix":""}` | `about` |
| 2 | `{"phrase":"{list} påminnelser","prefix":""}` | `list` |
| 3 | `{"phrase":"{clear} påminnelser","prefix":""}` | `clear` |


## Slot Value Lists

### `about`

| Slot | Mode |
|---|---|
| `about` | wildcard = `true` |

### `clear`

| Slot | Mode |
|---|---|
| `clear` | wildcard = `false` |

### `list`

| Slot | Mode |
|---|---|
| `list` | wildcard = `false` |

