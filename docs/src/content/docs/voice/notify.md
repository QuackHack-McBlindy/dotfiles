---
title: notify
description: "Send a Zigduck notification."
---

| Property | Value |
|---|---|
| description | Send a Zigduck notification. |
| enable | true |
| priority | 3 |
| fuzzy.enable | true |
| fuzzy.threshold | 0.8 |

## Sentences

| # | Pattern | Slots Used |
|---|---|---|
| 1 | `{"phrase":"(notifiera\|meddela) [mig] [om] [att] {message}","prefix":""}` | `message` |
| 2 | `{"phrase":"skicka [en] notis [om] [att] {message}","prefix":""}` | `message` |


## Slot Value Lists

### `message`

| Slot | Mode |
|---|---|
| `message` | wildcard = `true` |

### `tag`

| Slot | Mode |
|---|---|
| `tag` | wildcard = `true` |

