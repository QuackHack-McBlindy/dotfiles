---
title: invokeai
description: "AI generated images powered by InvokeAI"
---

| Property | Value |
|---|---|
| description | AI generated images powered by InvokeAI |
| enable | true |
| priority | 5 |
| fuzzy.enable | true |
| fuzzy.threshold | 0.8 |

## Sentences

| # | Pattern | Slots Used |
|---|---|---|
| 1 | `{"phrase":"skapa en bild av {prompt} i {style}","prefix":""}` | `prompt`, `style` |
| 2 | `{"phrase":"generera en {style} bild av {prompt}","prefix":""}` | `prompt`, `style` |
| 3 | `{"phrase":"gör en {style} bild på {prompt}","prefix":""}` | `prompt`, `style` |
| 4 | `{"phrase":"fixa en {style} bild av {prompt}","prefix":""}` | `prompt`, `style` |
| 5 | `{"phrase":"rita en {style} illustration av {prompt}","prefix":""}` | `prompt`, `style` |


## Slot Value Lists

### `prompt`

| Slot | Mode |
|---|---|
| `prompt` | wildcard = `true` |

### `style`

| Slot | Mode |
|---|---|
| `style` | wildcard = `false` |

