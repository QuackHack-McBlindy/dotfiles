---
title: alarm
description: "Set an alarm for a specified time"
---

# `alarm`

## Properties

| Property | Value |
|---|---|
| description | Set an alarm for a specified time |
| category | Misc |
| enable | true |
| logLevel | INFO |
| autoStart | false |

## Parameters

| Name | Required | Default | Description |
|---|---|---|---|
| `hours` | **required** | `0` | Clock hour, 24h format |
| `minutes` | optional | `0` | Clock minute |
| `minuteWord` | optional | `` | Minute phrase part (fem, kvart, …) |
| `prep` | optional | `` | Direction: över / i / halv |
| `list` | optional | `false` | Lists active alarms |
| `cancel` | optional | `false` | Cancel an active alarm |
