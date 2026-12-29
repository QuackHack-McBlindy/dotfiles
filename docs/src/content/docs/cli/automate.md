---
title: automate
description: "Define an automation in natural language. Trigger + actions are compiled to the shared IR and persisted for runtime pickup."
---

# `automate`

## Properties

| Property | Value |
|---|---|
| description | Define an automation in natural language. Trigger + actions are compiled to the shared IR and persisted for runtime pickup. |
| category | Core |
| enable | true |
| logLevel | INFO |
| autoStart | false |

## Parameters

| Name | Required | Default | Description |
|---|---|---|---|
| `dimmer_gesture` | optional | — | Dimmer gesture (canonicalised: on_press_release / off_hold_release / …) |
| `dimmer_room` | optional | — | Room containing the dimmer |
| `door_event` | optional | — | Door event (canonicalised: door_opened / door_closed) |
| `door_room` | optional | — | Room containing the door sensor |
| `motion_room` | optional | — | Room to watch for motion |
| `schedule_days` | optional | — | Days of week (canonicalised: mon,tue,…) |
| `schedule_time` | optional | — | Time of day, HH:MM or natural language |
| `event` | optional | — | System event (canonicalised: leak_detected / smoke_detected / …) |
| `topic` | optional | — | MQTT topic to subscribe to |
| `actions` | **required** | — | Natural-language action list, dispatched through `yo do` |
