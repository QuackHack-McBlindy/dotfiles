---
title: shop-list
description: "Shopping list management"
---

# `shop-list`

## Properties

| Property | Value |
|---|---|
| description | Shopping list management |
| category | 🧩 Miscellaneous |
| enable | true |
| logLevel | INFO |
| autoStart | false |

## Parameters

| Name | Required | Default | Description |
|---|---|---|---|
| `operation` | optional | `add` | Possible operation modes: add, remove or clear |
| `item` | optional | — | Item that will be managed |
| `list` | optional | `false` | List items in the shopping list |
| `mqttUser` | **required** | `mqtt` | User which Mosquitto runs on |
| `mqttPWFile` | **required** | `/run/secrets/z2m_mosquitto` | Password file for Mosquitto user |
