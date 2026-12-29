---
title: robobot
description: "Designed to simplify configuring the Zigbee Fingerbot Plus"
---

# `robobot`

## Properties

| Property | Value |
|---|---|
| description | Designed to simplify configuring the Zigbee Fingerbot Plus |
| category | 🛖 Home Automation |
| enable | true |
| logLevel | DEBUG |
| autoStart | false |

## Parameters

| Name | Required | Default | Description |
|---|---|---|---|
| `device` | **required** | — | Device to control |
| `mode` | optional | `click` | Working mode. |
| `state` | optional | `ON` | On/off state of the switch |
| `delay` | optional | `3` | Sustain time |
| `reverse` | optional | `false` | Reverse |
| `lower` | optional | `100` | Down movement limit |
| `upper` | optional | `50` | Up movement limit |
| `touch` | optional | `false` | Touch control |
| `user` | optional | `mqtt` | Mosquitto username to use |
| `passwordfile` | optional | `/run/secrets/z2m_mosquitto` | File path containing password for Mosquitto user |
