---
title: if
description: "Run a command when a condition holds. Condition is any natural-language query that returns true/false."
---

# `if`

## Properties

| Property | Value |
|---|---|
| description | Run a command when a condition holds. Condition is any natural-language query that returns true/false. |
| category | Core |
| enable | true |
| logLevel | INFO |
| autoStart | false |

## Parameters

| Name | Required | Default | Description |
|---|---|---|---|
| `condition` | **required** | — | Query that returns true/false |
| `then` | **required** | — | Command to run when condition is true |
| `efter` | optional | — | Continuation after 'then' |
| `plus` | optional | — | Continuation after 'efter' |
| `annars` | optional | — | Command to run when condition is false |
