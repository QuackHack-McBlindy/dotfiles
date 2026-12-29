---
title: while
description: "Repeat a command while a condition holds."
---

# `while`

## Properties

| Property | Value |
|---|---|
| description | Repeat a command while a condition holds. |
| category | Core |
| enable | true |
| logLevel | INFO |
| autoStart | false |

## Parameters

| Name | Required | Default | Description |
|---|---|---|---|
| `condition` | **required** | — | Query returning true/false |
| `body` | **required** | — | Command to repeat while condition is true |
| `every` | optional | `5` | Seconds between iterations |
| `max_minutes` | optional | `30` | Hard ceiling on loop duration |
