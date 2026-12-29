---
title: say
description: "Text to speech with baked in model and full duplex audio streaming"
---

# `say`

## Properties

| Property | Value |
|---|---|
| description | Text to speech with baked in model and full duplex audio streaming |
| category | 🗣️ Voice |
| enable | true |
| logLevel | WARNING |
| autoStart | false |

## Parameters

| Name | Required | Default | Description |
|---|---|---|---|
| `text` | **required** | — | Input text that should be spoken |
| `model` | optional | `/nix/store/nqygc74n0yh1s5yqw14rqy81iqfhnaan-yo-rs-0.2.17/share/yo-rs/models/tts/en_US-amy-medium.onnx` | File name of the model |
| `blocking` | optional | `false` | Wait for TTS playback to finish |
| `path` | optional | — | Specify a file path where wav will be saved to disk |
| `length-scale` | optional | `1.0` | Speech speed |
