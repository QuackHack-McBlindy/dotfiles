---
title: rollback
description: "Rollback a host to a previous NixOS generation. Fetches Git tags and reverts system+config to a synced, tagged state."
---

# `rollback`

## Properties

| Property | Value |
|---|---|
| description | Rollback a host to a previous NixOS generation. Fetches Git tags and reverts system+config to a synced, tagged state. |
| category | 🖥️ System Management |
| enable | true |
| logLevel | INFO |
| autoStart | false |

## Parameters

| Name | Required | Default | Description |
|---|---|---|---|
| `host` | **required** | — | Host to rollback |
| `flake` | **required** | `/home/pungkula/dotfiles` | Path to the directory containing your flake.nix |
| `user` | optional | `pungkula` | SSH user |
