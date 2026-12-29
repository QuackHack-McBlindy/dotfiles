---
title: reboot
description: "Force reboot and wait for host"
---

| Property | Value |
|---|---|
| description | Force reboot and wait for host |
| enable | true |
| priority | 5 |
| fuzzy.enable | false |
| fuzzy.threshold | 0.8 |

## Sentences

| # | Pattern | Slots Used |
|---|---|---|
| 1 | `{"phrase":"starta om {host} [dator\|datorn]","prefix":""}` | `host` |
| 2 | `{"phrase":"starta om {host} [server\|servern]","prefix":""}` | `host` |


## Slot Value Lists

### `host`

| Slot | Mode |
|---|---|
| `host` | wildcard = `false` |

