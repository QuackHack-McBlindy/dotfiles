---
title: duckTrace
description: "View duckTrace logs quick and quack, unified logging system"
---

| Property | Value |
|---|---|
| description | View duckTrace logs quick and quack, unified logging system |
| enable | true |
| priority | 5 |
| fuzzy.enable | true |
| fuzzy.threshold | 0.8 |

## Sentences

| # | Pattern | Slots Used |
|---|---|---|
| 1 | `{"phrase":"sök [i] {service}[s] [log\|loggar\|loggen] efter fel på {host}","prefix":""}` | `host`, `service` |
| 2 | `{"phrase":"sök [i] {service}[s] [log\|loggar\|loggen] efter fel","prefix":""}` | `service` |
| 3 | `{"phrase":"sök [efter] error på {host}","prefix":""}` | `host` |
| 4 | `{"phrase":"sök [efter] error","prefix":""}` | — |
| 5 | `{"phrase":"ducktrace {service}","prefix":""}` | `service` |
| 6 | `{"phrase":"kolla [i] [log\|loggen\|loggar\|loggarna)]","prefix":""}` | — |
| 7 | `{"phrase":"kolla [efter] fel [på\|hos] {host}","prefix":""}` | `host` |
| 8 | `{"phrase":"är {host} felfri","prefix":""}` | `host` |
| 9 | `{"phrase":"visa alla fel","prefix":""}` | — |
| 10 | `{"phrase":"check [for] error[s] [on] {host}","prefix":""}` | `host` |


## Slot Value Lists

### `host`

| Slot | Mode |
|---|---|
| `host` | wildcard = `true` |

