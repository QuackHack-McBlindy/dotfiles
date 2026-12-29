---
title: block
description: "Block URLs using DNS"
---

# `block`

## Properties

| Property | Value |
|---|---|
| description | Block URLs using DNS |
| category | 🌐 Networking |
| enable | true |
| logLevel | INFO |
| autoStart | false |

## Parameters

| Name | Required | Default | Description |
|---|---|---|---|
| `url` | **required** | — | Full url to be blocked |
| `blocklist` | optional | `/home/pungkula/dotfiles/home/.blocklist.txt` | File to store the lbocklist inside |
