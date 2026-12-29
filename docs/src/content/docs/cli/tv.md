---
title: tv
description: "Android TV Controller. Fuzzy search all media types and creates playlist and serves over webserver for casting."
---

# `tv`

## Properties

| Property | Value |
|---|---|
| description | Android TV Controller. Fuzzy search all media types and creates playlist and serves over webserver for casting. |
| category | Media |
| enable | true |
| logLevel | INFO |
| autoStart | false |

## Parameters

| Name | Required | Default | Description |
|---|---|---|---|
| `typ` | optional | `tv` | Specify the type of command or the media type to search for. Supported commands are:   on, off, up, down, call, favorites, star. Media Types:   tv, movie, livetv, podcast, music, song, musicvideo, jukebox (random music), othervideo, youtube. Device Naviagation:   nav_up, nav_down, nav_left, nav_right, nav_select, nav_menu, nav_back  |
| `search` | optional | — | Media to search |
| `room` | optional | — | Room name of device to play on |
| `season` | optional | — | Specific season to play |
| `shuffle` | optional | `true` | Shuffle Toggle, true or false |
