---
title: fs/ext4
description: Auto-generated docs for the fs/ext4 module (hardware).
---

# fs/ext4

**Category:** `hardware`  
**Source:** `modules/hardware/fs/ext4.nix`  
**Auto-enabled:** no

## Enabling

Add `"fs/ext4"` to `config.this.host.modules.hardware`:

```nix
this.host.modules.hardware = [ "fs/ext4" ];
```

## Source

```nix
# dotfiles/modules/hardware/fs/ext4.nix ⮞ https://github.com/quackhack-mcblindy/dotfiles
#  » ★ QuackHack-McBLindy.com ★ «
{
  config,
  lib,
  pkgs,
  ...
} : {
    config = lib.mkIf (lib.elem "fs/ext4" config.this.host.modules.hardware) {
        fileSystems."/" =
            { device = "/dev/disk/by-label/nixos";
              fsType = "ext4";
            };
            
           
        fileSystems."/boot" =
            { device = "/dev/disk/by-label/boot";
              fsType = "vfat";
              options = [ "fmask=0022" "dmask=0022" ];
            };

        swapDevices = [ ];

    };}
```
