---
title: zigduck
description: Auto-generated docs for the zigduck module (services).
---

# zigduck

**Category:** `services`  
**Source:** `modules/services/zigduck.nix`  
**Auto-enabled:** no

## Enabling

Add `"zigduck"` to `config.this.host.modules.services`:

```nix
this.host.modules.services = [ "zigduck" ];
```

## Source

```nix
# dotfiles/modules/services/zigduck.nix ⮞ https://github.com/quackhack-mcblindy/dotfiles
# » ★ QuackHack-McBLindy.com ★ «
{ # 🦆 say ⮞ enables zigduck services
  config,
  lib,
  pkgs,
  self,
  ...
} : let

in {
  config = lib.mkMerge [
    {
      services.zigduck = {
        enable = lib.mkIf (lib.elem "zigduck" config.this.host.modules.services) true;
        cli.enable = true;
        dashboard.enable = lib.mkIf (lib.elem "zigduck" config.this.host.modules.services) true;
        dashboard.port = 13337;
        dashboard.openFirewall = lib.mkIf (lib.elem "zigduck" config.this.host.modules.services) true;
        dashboard.passwordFile = config.sops.secrets.api.path;
        dashboard.secure = true;
      };
    }

  ];}
```
