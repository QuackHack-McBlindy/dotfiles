---
title: deploy
description: "Build and deploy a NixOS configuration to a remote host. Bootstraps, builds locally, activates remotely, and auto-tags the generation."
---

| Property | Value |
|---|---|
| description | Build and deploy a NixOS configuration to a remote host. Bootstraps, builds locally, activates remotely, and auto-tags the generation. |
| enable | true |
| priority | 5 |
| fuzzy.enable | false |
| fuzzy.threshold | 0.8 |

## Sentences

| # | Pattern | Slots Used |
|---|---|---|
| 1 | `{"phrase":"{test} [att] (driftsätt\|deploy) {host}","prefix":""}` | `host`, `test` |
| 2 | `{"phrase":"(driftsätt\|deploy) {host}","prefix":""}` | `host` |
| 3 | `{"phrase":"(driftsätt\|deploy) {host} med (användare\|user) {user} [och] [port] {port}","prefix":""}` | `host`, `port`, `user` |
| 4 | `{"phrase":"{test} [att] (driftsätt\|deploy) {host} med (användare\|user) {user} [och] [port] {port}","prefix":""}` | `host`, `port`, `test`, `user` |


## Slot Value Lists

### `host`

| Slot | Mode |
|---|---|
| `host` | wildcard = `false` |

### `port`

| Slot | Mode |
|---|---|
| `port` | wildcard = `false` |

### `test`

| Slot | Mode |
|---|---|
| `test` | wildcard = `false` |

### `user`

| Slot | Mode |
|---|---|
| `user` | wildcard = `false` |

