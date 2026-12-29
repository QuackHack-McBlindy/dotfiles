---
title: services
description: "Systemd service handler."
---

| Property | Value |
|---|---|
| description | Systemd service handler. |
| enable | true |
| priority | 4 |
| fuzzy.enable | true |
| fuzzy.threshold | 0.8 |

## Sentences

| # | Pattern | Slots Used |
|---|---|---|
| 1 | `{"phrase":"{operation} {service} på {host}","prefix":""}` | `host`, `operation`, `service` |


## Slot Value Lists

### `host`

| Slot | Mode |
|---|---|
| `host` | wildcard = `false` |

### `operation`

| Slot | Mode |
|---|---|
| `operation` | wildcard = `false` |

### `service`

| Slot | Mode |
|---|---|
| `service` | wildcard = `true` |

