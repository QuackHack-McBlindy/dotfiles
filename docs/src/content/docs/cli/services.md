---
title: services
description: "Systemd service handler."
---

# `services`

## Properties

| Property | Value |
|---|---|
| description | Systemd service handler. |
| category | 🖥️ System Management |
| enable | true |
| logLevel | INFO |
| autoStart | false |

## Parameters

| Name | Required | Default | Description |
|---|---|---|---|
| `operation` | **required** | — | Operational mode of the service. (start, stop, restart) |
| `service` | **required** | — | Service name to manage |
| `host` | **required** | — | Host machine to build and activate |
| `user` | optional | `pungkula` | SSH username |
| `port` | optional | `2222` | SSH port |
| `!` | optional | — | Test mode (does not save new NixOS generation) |
