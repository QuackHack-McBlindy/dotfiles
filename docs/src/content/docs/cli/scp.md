---
title: scp
description: "Move files between hosts interactively"
---

# `scp`

## Properties

| Property | Value |
|---|---|
| description | Move files between hosts interactively |
| category | ⚡ Productivity |
| enable | true |
| logLevel | INFO |
| autoStart | false |

## Parameters

| Name | Required | Default | Description |
|---|---|---|---|
| `host` | **required** | — | Hostname of the machine to download from |
| `path` | optional | `/home/pungkula/dotfiles` | Directory/file path to download |
| `username` | optional | `pungkula` | Username to download from |
| `downloadPath` | **required** | `/home/pungkula/scp` | Local directory path to save the downloads |
