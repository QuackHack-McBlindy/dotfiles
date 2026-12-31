---
title: tor
description: Auto-generated docs for the tor module (services).
---

# tor

**Category:** `services`  
**Source:** `modules/services/tor.nix`  
**Auto-enabled:** no

## Enabling

Add `"tor"` to `config.this.host.modules.services`:

```nix
this.host.modules.services = [ "tor" ];
```

## Source

```nix
# dotfiles/modules/services/tor.nix ⮞ https://github.com/quackhack-mcblindy/dotfiles
# » ★ QuackHack-McBLindy.com ★ «
{
  config,
  lib,
  pkgs,
  self,
  ...
} : let

in {

    services.tor = lib.mkIf (lib.elem "tor" config.this.host.modules.services) {
      enable = true;
      openFirewall = true;
      settings = {
        TransPort = [ 9040 ];
        DNSPort = 5353;
        VirtualAddrNetworkIPv4 = "172.30.0.0/16";
      };

    };}
```
