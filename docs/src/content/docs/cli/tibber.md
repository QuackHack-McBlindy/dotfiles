---
title: tibber
description: "Fetches home electricity price data and starts/stops XMRig based on price. "
---

# `tibber`

## Properties

| Property | Value |
|---|---|
| description | Fetches home electricity price data and starts/stops XMRig based on price.  |
| category | 🛖 Home Automation |
| enable | true |
| logLevel | INFO |
| autoStart | false |

## Parameters

| Name | Required | Default | Description |
|---|---|---|---|
| `mode` | optional | `usage` | Operational mode, possible values are: price, usage and history |
| `homeIDFile` | optional | `/run/secrets/tibber_id` | File path containing the Tibber user home ID |
| `APIKeyFile` | optional | `/run/secrets/tibber_key` | File path containing the Tibber API key |
| `filePath` | optional | `/home/pungkula/tibber_data.txt` | File path to store data |
| `user` | **required** | `mqtt` | User which Mosquitto runs on |
| `pwfile` | **required** | `/run/secrets/z2m_mosquitto` | Password file for Mosquitto user |
