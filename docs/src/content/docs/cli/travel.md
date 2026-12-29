---
title: travel
description: "Public transportation helper. Fetches current bus, boat, train and air travel schedules. (Sweden)"
---

# `travel`

## Properties

| Property | Value |
|---|---|
| description | Public transportation helper. Fetches current bus, boat, train and air travel schedules. (Sweden) |
| category | 🌍 Localization |
| enable | true |
| logLevel | INFO |
| autoStart | false |

## Parameters

| Name | Required | Default | Description |
|---|---|---|---|
| `to` | **required** | `/run/secrets/users/pungkula/homeStop` | Destination stop or city |
| `from` | optional | `/run/secrets/users/pungkula/homeStop` | from stop or city |
| `type` | optional | — | Optionally specify a transportation type |
| `apikeyPath` | optional | `/run/secrets/resrobot` | Trafiklab API key path |
