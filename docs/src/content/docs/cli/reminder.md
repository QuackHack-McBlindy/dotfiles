---
title: reminder
description: "Reminder Assistant"
---

# `reminder`

## Properties

| Property | Value |
|---|---|
| description | Reminder Assistant |
| category | 🧩 Miscellaneous |
| enable | true |
| logLevel | DEBUG |
| autoStart | false |

## Parameters

| Name | Required | Default | Description |
|---|---|---|---|
| `about` | optional | — | What to be reminded about |
| `list` | optional | `false` | Flag for listing all reminders |
| `clear` | optional | `false` | Clear all reminders |
| `user` | **required** | `mqtt` | User which Mosquitto runs on |
| `pwfile` | **required** | `/run/secrets/z2m_mosquitto` | Password file for Mosquitto user |
