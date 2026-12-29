---
title: shareWiFi
description: "creates a QR code of guest WiFi and push image to iPhone"
---

# `shareWiFi`

## Properties

| Property | Value |
|---|---|
| description | creates a QR code of guest WiFi and push image to iPhone |
| category | 🌐 Networking |
| enable | true |
| logLevel | INFO |
| autoStart | false |

## Parameters

| Name | Required | Default | Description |
|---|---|---|---|
| `ssidFile` | optional | `/run/secrets/guest_wifi_ssid` | File path containing guest WiFi SSID |
| `passwordFile` | optional | `/run/secrets/guest_wifi_password` | File path containing guest WiFi password |
