---
title: snapshot
description: "Create or restore a named snapshot of the Zigduck light/device states."
---

| Property | Value |
|---|---|
| description | Create or restore a named snapshot of the Zigduck light/device states. |
| enable | true |
| priority | 4 |
| fuzzy.enable | true |
| fuzzy.threshold | 0.8 |

## Sentences

| # | Pattern | Slots Used |
|---|---|---|
| 1 | `{"phrase":"{action} [en] (snap\|snapp\|snapshot\|ögonblicksbild\|systembild\|bild) [av] [system\|systemet] [och] (döp\|namnge) den [till] [innan] {name}","prefix":""}` | `action`, `name` |
| 2 | `{"phrase":"{action} [en] (system\|systemet\|lamporna) till [innan] {name}","prefix":""}` | `action`, `name` |


## Slot Value Lists

### `action`

| Slot | Mode |
|---|---|
| `action` | wildcard = `false` |

### `name`

| Slot | Mode |
|---|---|
| `name` | wildcard = `true` |

