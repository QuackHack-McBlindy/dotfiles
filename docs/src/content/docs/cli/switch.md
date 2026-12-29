---
title: switch
description: "Rebuild and switch with dry runs as default ('!' to save new system generation)"
---

# `switch`

## Properties

| Property | Value |
|---|---|
| description | Rebuild and switch with dry runs as default ('!' to save new system generation) |
| category | 🖥️ System Management |
| enable | true |
| logLevel | INFO |
| autoStart | false |

## Parameters

| Name | Required | Default | Description |
|---|---|---|---|
| `flake` | **required** | `/home/pungkula/dotfiles` | Path to the directory containing your flake.nix |
| `!` | optional | — | Save a new system generation |
