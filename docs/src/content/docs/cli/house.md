---
title: house
description: "High-performance unified CLI for controlling all smart home devices."
---

# `house`

## Properties

| Property | Value |
|---|---|
| description | High-performance unified CLI for controlling all smart home devices. |
| category | Zigbee |
| enable | true |
| logLevel | INFO |
| autoStart | false |

## Parameters

| Name | Required | Default | Description |
|---|---|---|---|
| `device` | optional | — | Device to control |
| `state` | optional | — | State of the device or group |
| `brightness` | optional | — | Brightness value (1-100) |
| `color` | optional | — | Color name or hex code |
| `temperature` | optional | — | Light color temperature (153-500) |
| `scene` | optional | — | Activate a predefined scene |
| `room` | optional | — | Room to target |
| `blinds` | optional | — | Control all blinds (up/down/open/close) |
| `all-lights` | **required** | `false` | Control all lights |
| `get-state` | optional | — | Fetch current on/off state of a device |
| `pair` | optional | — | Activate zigbee2mqtt pairing and start searching for new devices |
