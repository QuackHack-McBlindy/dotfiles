---
title: say
description: say Nix package.
---

# say

Text-to-speech wrapper around [Piper](https://github.com/rhasspy/piper). Detects language, downloads the right voice model on first use, and plays the result through `aplay`.



## Usage

```bash
say "Hej, det här är ett test"
say "Hello, this is a test"
```

Pass text as a single argument.

## How it works

1. Detects language with `langid` - falls back to Swedish (`sv`) if detection fails, the text is under 4 words, or the detected language isn't supported.
2. Looks up the matching `.onnx` model and config URLs in Piper's `VOICES.md`.
3. Downloads them to `~/.local/share/piper/` if not already present.
4. Runs `piper` to synthesize a temp WAV, then `aplay` to play it, then deletes the WAV.

## Supported languages

`en` (→ `en_US`) and `sv`. Anything else falls back to Swedish.

## Notes

- Models are cached in `~/.local/share/piper/` - only downloaded once.
- First run for a new language will hit the network.
- Errors from `piper` / `aplay` exit non-zero with a short message.
