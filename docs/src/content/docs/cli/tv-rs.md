---
title: tv-rs
description: "High performance Media Management written in Rust."
---

# `tv-rs`

## Properties

| Property | Value |
|---|---|
| description | High performance Media Management written in Rust. |
| category | 🎧 Media Management |
| enable | true |
| logLevel | INFO |
| autoStart | false |

## Parameters

| Name | Required | Default | Description |
|---|---|---|---|
| `type` | optional | `tv` | Specify the type of command or the media type to search for. Supported commands: on, off, up, down, call, favorites, add. Media Types: tv, movie, livetv, podcast, news, music, song, musicvideo, jukebox (random music), othervideo, youtube, nav_up, nav_down, nav_left, nav_right, nav_select, nav_menu, nav_back |
| `search` | optional | — | Media to search |
| `dir` | **required** | `/home/pungkula/tv-rs` | Directory path to compile in |
| `build` | optional | `false` | Flag for building the Rust binary |
