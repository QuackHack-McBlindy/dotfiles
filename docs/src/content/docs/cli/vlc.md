---
title: vlc
description: "Playlist management for the local machine"
---

# `vlc`

## Properties

| Property | Value |
|---|---|
| description | Playlist management for the local machine |
| category | 🎧 Media Management |
| enable | true |
| logLevel | INFO |
| autoStart | false |

## Parameters

| Name | Required | Default | Description |
|---|---|---|---|
| `add` | optional | — | Append file path to playlist |
| `addDir` | optional | — | Append directory path to playlist |
| `remove` | optional | — | Boolean, true removes file path from playlist |
| `list` | optional | — | List all current items in the playlist |
| `shuffle` | optional | — | Shuffle the playlist |
| `clear` | optional | — | Clears the playlist |
| `playlist` | **required** | `/Pool/playlist.m3u` | Path to the playlist file |
