---
title: pull
description: "Pull the latest changes from your dotfiles repo. Resets tracked files to origin/main but keeps local extras."
---

# `pull`

## Properties

| Property | Value |
|---|---|
| description | Pull the latest changes from your dotfiles repo. Resets tracked files to origin/main but keeps local extras. |
| category | ⚡ Productivity |
| enable | true |
| logLevel | INFO |
| autoStart | false |

## Parameters

| Name | Required | Default | Description |
|---|---|---|---|
| `flake` | **required** | `/home/pungkula/dotfiles` | Path to the directory containing your flake.nix |
| `host` | optional | — | Specify host to pull on. Omitting will pull on local machine |
