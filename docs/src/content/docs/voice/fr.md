---
title: fr
description: "find and replace in .nix files and subdirs"
---

| Property | Value |
|---|---|
| description | find and replace in .nix files and subdirs |
| enable | true |
| priority | 2 |
| fuzzy.enable | true |
| fuzzy.threshold | 0.5 |

## Sentences

| # | Pattern | Slots Used |
|---|---|---|
| 1 | `{"phrase":"ersätt {find} med {replace}","prefix":""}` | `find`, `replace` |


## Slot Value Lists

### `find`

| Slot | Mode |
|---|---|
| `find` | wildcard = `true` |

### `replace`

| Slot | Mode |
|---|---|
| `replace` | wildcard = `true` |

