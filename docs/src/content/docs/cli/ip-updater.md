---
title: ip-updater
description: "DDNS updater"
---

# `ip-updater`

## Properties

| Property | Value |
|---|---|
| description | DDNS updater |
| category | 🌐 Networking |
| enable | true |
| logLevel | INFO |
| autoStart | false |

## Parameters

| Name | Required | Default | Description |
|---|---|---|---|
| `token1` | **required** | `/run/secrets/duckdnsEnv-gh-quackhack` | API token file |
| `token2` | **required** | `/run/secrets/duckdnsEnv-gh-pungkula` | API token file |
| `token3` | **required** | `/run/secrets/duckdnsEnv-x` | API token file |
