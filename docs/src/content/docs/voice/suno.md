---
title: suno
description: "AI generated lyrics and music files powered by Suno"
---

| Property | Value |
|---|---|
| description | AI generated lyrics and music files powered by Suno |
| enable | true |
| priority | 5 |
| fuzzy.enable | true |
| fuzzy.threshold | 0.8 |

## Sentences

| # | Pattern | Slots Used |
|---|---|---|
| 1 | `{"phrase":"skapa en {prompt} låt om {genre}","prefix":""}` | `genre`, `prompt` |
| 2 | `{"phrase":"generera en {prompt} låt om {genre}","prefix":""}` | `genre`, `prompt` |
| 3 | `{"phrase":"gör en {prompt} låt om {genre}","prefix":""}` | `genre`, `prompt` |
| 4 | `{"phrase":"fixa en {prompt} låt om {genre}","prefix":""}` | `genre`, `prompt` |


## Slot Value Lists

### `genre`

| Slot | Mode |
|---|---|
| `genre` | wildcard = `false` |

### `prompt`

| Slot | Mode |
|---|---|
| `prompt` | wildcard = `true` |

