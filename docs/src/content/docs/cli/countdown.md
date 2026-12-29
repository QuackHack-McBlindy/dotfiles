---
title: countdown
description: "Set a countdown on a Zigduck device (turns off after N seconds)."
---

# `countdown`

## Properties

| Property | Value |
|---|---|
| description | Set a countdown on a Zigduck device (turns off after N seconds). |
| category | Zigbee |
| enable | true |
| logLevel | INFO |
| autoStart | false |

## Parameters

| Name | Required | Default | Description |
|---|---|---|---|
| `device` | **required** | — | Device to set countdown on |
| `seconds` | optional | `0` | Seconds until device turns off |
