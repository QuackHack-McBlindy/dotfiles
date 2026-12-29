---
title: hypr_magnifier
description: hypr_magnifier Nix package.
---

# hypr_magnifier

Tiny CLI to adjust Hyprland's cursor zoom factor. Useful for keybinding to zoom-in / zoom-out / reset the magnifier.

## Requirements

- Hyprland on `PATH` (uses `hyprctl`)


## Usage

```bash
hypr-magnifier zoom-in      # +0.5
hypr-magnifier zoom-out     # -0.5
hypr-magnifier reset        # back to 1.0
hypr-magnifier status       # print current zoom factor
hypr-magnifier set-zoom 4   # jump to a specific value
```

Zoom is clamped to `[1.0, 10.0]` and steps by `0.5`.

## Hyprland keybinding example

```conf
bind = SUPER, Z, exec, hypr-magnifier zoom-in
bind = SUPER SHIFT, Z, exec, hypr-magnifier zoom-out
bind = SUPER, R, exec, hypr-magnifier reset
```

```lua

```


## Notes

- Reads/writes `cursor:zoom_factor` via `hyprctl getoption` / `hyprctl eval`.
- Prints the new value on success; exits non-zero with a message on failure.
