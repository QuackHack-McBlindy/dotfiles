---
title: text
description: "Text message a phone number from contact list"
---

| Property | Value |
|---|---|
| description | Text message a phone number from contact list |
| enable | true |
| priority | 5 |
| fuzzy.enable | true |
| fuzzy.threshold | 0.8 |

## Sentences

| # | Pattern | Slots Used |
|---|---|---|
| 1 | `{"phrase":"sms[a] [till] {contact}","prefix":""}` | `contact` |


## Slot Value Lists

### `contact`

| Slot | Mode |
|---|---|
| `contact` | wildcard = `true` |

