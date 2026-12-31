---
title: keyd
description: Auto-generated docs for the keyd module (services).
---

# keyd

**Category:** `services`  
**Source:** `modules/services/keyd.nix`  
**Auto-enabled:** no

## Enabling

Add `"keyd"` to `config.this.host.modules.services`:

```nix
this.host.modules.services = [ "keyd" ];
```

## Source

```nix
{
  config,
  lib,
  ...
} : {
    config = lib.mkIf (lib.elem "keyd" config.this.host.modules.services) {
        services.keyd = {
            enable = true;
            keyboards.default.settings = {
                main.capslock = "enter";
                main.insert = "S-insert";

                # Fn -> big bad Super on laptops
                main.fn = lib.mkIf
                          (lib.elem config.this.host.hostname [ "fatlap" "laptop" ])
                             "leftmeta";
                          };
        };
        systemd.services.keyd.restartIfChanged = false;

    };}
```
