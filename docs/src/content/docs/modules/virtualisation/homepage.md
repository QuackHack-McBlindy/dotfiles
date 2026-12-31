---
title: homepage
description: Auto-generated docs for the homepage module (virtualisation).
---

# homepage

**Category:** `virtualisation`  
**Source:** `modules/virtualisation/homepage.nix`  
**Auto-enabled:** no

## Enabling

Add `"homepage"` to `config.this.host.modules.virtualisation`:

```nix
this.host.modules.virtualisation = [ "homepage" ];
```

## Source

```nix
{
  config,
  lib,
  ...
} : {
    config = lib.mkIf (lib.elem "homepage" config.this.host.modules.virtualisation) {
        #
    };}
```
