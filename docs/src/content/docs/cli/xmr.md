---
title: xmr
description: "Crypto currency XMR price tracker"
---

# `xmr`

## Properties

| Property | Value |
|---|---|
| description | Crypto currency XMR price tracker |
| category | 🧩 Miscellaneous |
| enable | true |
| logLevel | INFO |
| autoStart | false |

## Parameters

| Name | Required | Default | Description |
|---|---|---|---|
| `filePath` | optional | `/home/pungkula/xmr_data.txt` | File path to store data |
| `user` | **required** | `mqtt` | User which Mosquitto runs on |
| `pwfile` | **required** | `/run/secrets/z2m_mosquitto` | Password file for Mosquitto user |
