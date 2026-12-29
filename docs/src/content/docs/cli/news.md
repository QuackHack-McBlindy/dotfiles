---
title: news
description: "API caller and playlist manager for latest Swedish news from SR."
---

# `news`

## Properties

| Property | Value |
|---|---|
| description | API caller and playlist manager for latest Swedish news from SR. |
| category | 🎧 Media Management |
| enable | true |
| logLevel | INFO |
| autoStart | false |

## Parameters

| Name | Required | Default | Description |
|---|---|---|---|
| `apis` | optional | `http://api.sr.se/api/v2/news/episodes?format=json,http://api.sr.se/api/v2/podfiles?programid=178&format=json,http://api.sr.se/api/v2/podfiles?programid=4916&format=json,http://api.sr.se/api/v2/podfiles?programid=478&format=json,http://api.sr.se/api/v2/podfiles?programid=3992&format=json` | Comma seperated list of API's to fetch data form. |
| `clear` | optional | — | Clears the playedFile before playing |
