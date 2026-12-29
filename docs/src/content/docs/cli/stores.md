---
title: stores
description: "Finds nearby stores using OpenStreetMap data with fuzzy name matching. Returns results with opening hours."
---

# `stores`

## Properties

| Property | Value |
|---|---|
| description | Finds nearby stores using OpenStreetMap data with fuzzy name matching. Returns results with opening hours. |
| category | 🌍 Localization |
| enable | true |
| logLevel | INFO |
| autoStart | false |

## Parameters

| Name | Required | Default | Description |
|---|---|---|---|
| `store_name` | **required** | — | Name of store to search for (supports fuzzy matching) |
| `location` | optional | `/run/secrets/users/pungkula/homeCity` | Filepath containing base location for search, example: City, Country |
| `radius` | optional | `10000` | Search radius in meters |
