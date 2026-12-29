---
title: compare
description: "Return true/false whether a device's numeric metric (power, battery, temperature, humidity, brightness, signal, lux) is above or below a threshold."
---

# `compare`

## Properties

| Property | Value |
|---|---|
| description | Return true/false whether a device's numeric metric (power, battery, temperature, humidity, brightness, signal, lux) is above or below a threshold. |
| category | Zigbee |
| enable | true |
| logLevel | INFO |
| autoStart | false |

## Parameters

| Name | Required | Default | Description |
|---|---|---|---|
| `device` | optional | — | Device to check |
| `scope` | optional | `device` | device (default) \| any \| all \| none |
| `metric` | optional | `power` | Which metric to read |
| `above` | optional | — | Return true if metric > this value |
| `below` | optional | — | Return true if metric < this value |
