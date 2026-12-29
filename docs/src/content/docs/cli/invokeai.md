---
title: invokeai
description: "AI generated images powered by InvokeAI"
---

# `invokeai`

## Properties

| Property | Value |
|---|---|
| description | AI generated images powered by InvokeAI |
| category | 🧩 Miscellaneous |
| enable | true |
| logLevel | INFO |
| autoStart | false |

## Parameters

| Name | Required | Default | Description |
|---|---|---|---|
| `prompt` | **required** | — | Prompt for image generation |
| `host` | optional | `localhost` | API host |
| `port` | optional | `9090` | API port |
| `outputDir` | optional | `/home/pungkula/invokeai-data/images` | Output directory |
| `width` | optional | `512` | Image width |
| `height` | optional | `512` | Image height |
| `steps` | optional | `20` | Number of steps |
| `cfgScale` | optional | `7.5` | CFG scale |
| `seed` | optional | `-1` | Random seed |
| `model` | optional | `sd-1.5` | Model to use |
