---
title: btc
description: "Crypto currency BTC price tracker"
---

# `btc`

## Properties

| Property | Value |
|---|---|
| description | Crypto currency BTC price tracker |
| category | 🧩 Miscellaneous |
| enable | true |
| logLevel | INFO |
| autoStart | false |

## Parameters

| Name | Required | Default | Description |
|---|---|---|---|
| `filePath` | optional | `/home/pungkula/btc_data.txt` | File path to store data |
| `user` | **required** | `mqtt` | User which Mosquitto runs on |
| `pwfile` | **required** | `/run/secrets/z2m_mosquitto` | Password file for Mosquitto user |
