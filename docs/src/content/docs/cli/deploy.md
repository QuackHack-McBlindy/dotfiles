---
title: deploy
description: "Build and deploy a NixOS configuration to a remote host. Bootstraps, builds locally, activates remotely, and auto-tags the generation."
---

# `deploy`

## Properties

| Property | Value |
|---|---|
| description | Build and deploy a NixOS configuration to a remote host. Bootstraps, builds locally, activates remotely, and auto-tags the generation. |
| category | 🖥️ System Management |
| enable | true |
| logLevel | INFO |
| autoStart | false |

## Parameters

| Name | Required | Default | Description |
|---|---|---|---|
| `host` | **required** | — | Host machine to build and activate |
| `flake` | optional | `/home/pungkula/dotfiles` | Path to the directory containing your flake.nix |
| `user` | optional | `pungkula` | SSH username |
| `repo` | optional | `git@github.com:QuackHack-McBlindy/dotfiles.git` | Repository containing containing your NixOS configuration files |
| `port` | optional | `2222` | SSH port |
| `test` | optional | `false` | Test deployment, does NOT save system generation, no git push, reboot to revert |
| `watchdog` | optional | `false` | Wether to activate watchdog timer on target |
| `watchdog-timer` | optional | `5` | Minutes on watchdog-timer. |
| `all` | optional | `false` | Build all - deploy all |
