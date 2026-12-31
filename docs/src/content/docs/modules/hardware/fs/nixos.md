---
title: fs/nixos
description: Auto-generated docs for the fs/nixos module (hardware).
---

# fs/nixos

**Category:** `hardware`  
**Source:** `modules/hardware/fs/nixos.nix`  
**Auto-enabled:** no

## Enabling

Add `"fs/nixos"` to `config.this.host.modules.hardware`:

```nix
this.host.modules.hardware = [ "fs/nixos" ];
```

## Source

```nix
{
  config,
  lib,
  pkgs,
  ...
} : {
    config = lib.mkIf (lib.elem "fs/nixos" config.this.host.modules.hardware) {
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
