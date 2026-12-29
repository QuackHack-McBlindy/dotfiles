---
title: pkgs
description: "Add system package to specified hosts nixosConfiguration."
---

# `pkgs`

## Properties

| Property | Value |
|---|---|
| description | Add system package to specified hosts nixosConfiguration. |
| category | 🖥️ System Management |
| enable | true |
| logLevel | INFO |
| autoStart | false |

## Parameters

| Name | Required | Default | Description |
|---|---|---|---|
| `host` | **required** | `all` | Host that gets the package added. |
| `pkgs` | **required** | — | Package to add. |
| `file` | **required** | `/home/pungkula/dotfiles/modules/system/pkgs.nix` | Path to the file containing system packages. |
