---
title: search
description: "Perform web search using Kagi with Quick Answer"
---

# `search`

## Properties

| Property | Value |
|---|---|
| description | Perform web search using Kagi with Quick Answer |
| category | ⚡ Productivity |
| enable | true |
| logLevel | INFO |
| autoStart | false |

## Parameters

| Name | Required | Default | Description |
|---|---|---|---|
| `search` | **required** | — | What to search for |
| `token-file` | **required** | `/run/secrets/kagi` | Filepath containing Kagi session token |
| `num-results` | **required** | `0` | Number of results to display. Displaying zero results will only show Qucik Answer |
