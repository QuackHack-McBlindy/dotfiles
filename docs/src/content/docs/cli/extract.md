---
title: extract
description: "Extract the value between two segments in MQTT_TOPIC and overwrite it."
---

# `extract`

## Properties

| Property | Value |
|---|---|
| description | Extract the value between two segments in MQTT_TOPIC and overwrite it. |
| category | 🧩 Miscellaneous |
| enable | true |
| logLevel | INFO |
| autoStart | false |

## Parameters

| Name | Required | Default | Description |
|---|---|---|---|
| `x` | **required** | `duckTrace` | Starting segment |
| `y` | **required** | `error` | Ending segment |
| `variable` | **required** | `MQTT_TOPIC` | Variable to extract and overwrite from |
