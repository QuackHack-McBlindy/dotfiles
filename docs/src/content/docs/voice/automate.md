---
title: automate
description: "Define an automation in natural language. Trigger + actions are compiled to the shared IR and persisted for runtime pickup."
---

| Property | Value |
|---|---|
| description | Define an automation in natural language. Trigger + actions are compiled to the shared IR and persisted for runtime pickup. |
| enable | true |
| priority | 4 |
| fuzzy.enable | true |
| fuzzy.threshold | 0.6 |

## Sentences

| # | Pattern | Slots Used |
|---|---|---|
| 1 | `{"phrase":"när jag trycker på {dimmer_gesture} på dimmern i {dimmer_room} så {actions}","prefix":""}` | `actions`, `dimmer_gesture`, `dimmer_room` |
| 2 | `{"phrase":"när dörren i {door_room} {door_event} så {actions}","prefix":""}` | `actions`, `door_event`, `door_room` |
| 3 | `{"phrase":"när någon rör sig i {motion_room} så {actions}","prefix":""}` | `actions`, `motion_room` |
| 4 | `{"phrase":"varje {schedule_days} klockan {schedule_time} så {actions}","prefix":""}` | `actions`, `schedule_days`, `schedule_time` |
| 5 | `{"phrase":"när {event} så {actions}","prefix":""}` | `actions`, `event` |
| 6 | `{"phrase":"när ett meddelande kommer på {topic} så {actions}","prefix":""}` | `actions`, `topic` |


## Slot Value Lists

### `actions`

| Slot | Mode |
|---|---|
| `actions` | wildcard = `true` |

### `dimmer_gesture`

| Slot | Mode |
|---|---|
| `dimmer_gesture` | wildcard = `false` |

### `dimmer_room`

| Slot | Mode |
|---|---|
| `dimmer_room` | wildcard = `false` |

### `door_event`

| Slot | Mode |
|---|---|
| `door_event` | wildcard = `false` |

### `door_room`

| Slot | Mode |
|---|---|
| `door_room` | wildcard = `false` |

### `event`

| Slot | Mode |
|---|---|
| `event` | wildcard = `false` |

### `motion_room`

| Slot | Mode |
|---|---|
| `motion_room` | wildcard = `false` |

### `schedule_days`

| Slot | Mode |
|---|---|
| `schedule_days` | wildcard = `false` |

### `topic`

| Slot | Mode |
|---|---|
| `topic` | wildcard = `true` |

