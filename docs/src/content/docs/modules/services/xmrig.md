---
title: xmrig
description: Auto-generated docs for the xmrig module (services).
---

# xmrig

**Category:** `services`  
**Source:** `modules/services/xmrig.nix`  
**Auto-enabled:** no

## Enabling

Add `"xmrig"` to `config.this.host.modules.services`:

```nix
this.host.modules.services = [ "xmrig" ];
```

## Source

```nix
# dotfiles/modules/services/xmrig.nix ⮞ https://github.com/quackhack-mcblindy/dotfiles
# » ★ QuackHack-McBLindy.com ★ «
{ # 🦆 say ⮞ monero for freedom
  config, # 🦆 say ⮞ CPU mining driven by energy price.
  lib, # 🦆 say ⮞ price above 0.52SEK/kWh automatically turned off
  pkgs,
  ...
} : let

in {
    services.xmrig = lib.mkIf (lib.elem "xmrig" config.this.host.modules.services) {
      enable = true;
      settings = {
        autosave = true;
        cpu = true;
        opencl = false;
        cuda = false;
        pools = [
          {
            url = "pool.supportxmr.com:443";
            user = "pungkula.x";
            keepalive = true;
            tls = true;
          }
        ];
      };

    };}
```
