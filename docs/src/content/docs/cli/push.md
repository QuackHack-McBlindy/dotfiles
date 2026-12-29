---
title: push
description: "Commit, tag, and push dotfiles and system state to GitHub. Tags based on host + generation, auto-updates README, and preserves history."
---

# `push`

## Properties

| Property | Value |
|---|---|
| description | Commit, tag, and push dotfiles and system state to GitHub. Tags based on host + generation, auto-updates README, and preserves history. |
| category | ⚡ Productivity |
| enable | true |
| logLevel | INFO |
| autoStart | false |

## Parameters

| Name | Required | Default | Description |
|---|---|---|---|
| `flake` | **required** | `/home/pungkula/dotfiles` | Path to the directory containing your flake.nix |
| `repo` | **required** | `git@github.com:QuackHack-McBlindy/dotfiles.git` | User GitHub repo |
| `host` | optional | `$HOSTNAME` | Target host (for tagging) |
| `generation` | optional | `` | Generation number to tag |
