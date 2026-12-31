---
title: jelly
description: Auto-generated docs for the jelly module (services).
---

# jelly

**Category:** `services`  
**Source:** `modules/services/jelly.nix`  
**Auto-enabled:** no

## Enabling

Add `"jelly"` to `config.this.host.modules.services`:

```nix
this.host.modules.services = [ "jelly" ];
```

## Source

```nix
{
  config,
  lib,
  pkgs,
  ...
} : let
in {
  environment.systemPackages = lib.mkIf (lib.elem "jelly" config.this.host.modules.services) [
    pkgs.jellyfin
    pkgs.jellyfin-web
  ];

  services.jellyfin = lib.mkIf (lib.elem "jelly" config.this.host.modules.services) {
    enable = true;
    openFirewall = true;

  };}
```
