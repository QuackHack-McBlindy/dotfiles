---
title: calendar
description: "Calendar assistant. Provides easy calendar access. Interactive terminal calendar, or manage the calendar through yo commands or with voice."
---

# `calendar`

## Properties

| Property | Value |
|---|---|
| description | Calendar assistant. Provides easy calendar access. Interactive terminal calendar, or manage the calendar through yo commands or with voice. |
| category | ⚡ Productivity |
| enable | true |
| logLevel | INFO |
| autoStart | false |

## Parameters

| Name | Required | Default | Description |
|---|---|---|---|
| `operation` | **required** | `list` | Supported values: add, remove, list, show |
| `calenders` | optional | `/home/pungkula/dotfiles/home/björklöven.ics,/home/pungkula/Downloads/basic.ics` | Supported formats: local filepath and url, comma separated list. |
