---
title: until
description: "Repeat a command until a condition becomes true."
---

# `until`

## Properties

| Property | Value |
|---|---|
| description | Repeat a command until a condition becomes true. |
| category | Core |
| enable | true |
| logLevel | INFO |
| autoStart | false |

## Parameters

| Name | Required | Default | Description |
|---|---|---|---|
| `condition` | optional | — | Query returning true/false |
| `body` | optional | — | Command to repeat until condition is true |
| `every` | optional | `5` | Seconds between iterations |
| `max_minutes` | optional | `30` | Hard ceiling on loop duration |
