---
title: sops
description: "Encrypts a file with sops-nix"
---

# `sops`

## Properties

| Property | Value |
|---|---|
| description | Encrypts a file with sops-nix |
| category | 🔐 Security & Encryption |
| enable | true |
| logLevel | INFO |
| autoStart | false |

## Parameters

| Name | Required | Default | Description |
|---|---|---|---|
| `input` | **required** | — | Input file to encrypt |
| `operation` | optional | `encrypt` | Operational mode, encrypt or edit |
| `value` | optional | — | Value to append at the end of file (append mode only) |
| `output` | optional | — | Optional output file path |
| `agePub` | optional | `age16utg7mmk73cn3glrwthtm0p7mf6g3vrd48h3ucpn6wnf28pgxvcsh4rjjp` | The AGE public key used for encrypting the file |
