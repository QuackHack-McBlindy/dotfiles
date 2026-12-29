---
title: Installing a machine already in the flake
description: Installing a machine already in the flake.
---

# **Quick Start**

This is done in three simple steps: <br>

<br>

## **1**

Ensure your host has this in it's `default.nix` <br>

```nix
{
  config,
  lib,
  pkgs,
  self,
  ...
} : {

    fileSystems."/" =
        { device = "/dev/disk/by-label/nixos";
          fsType = "ext4";
        };

    fileSystems."/boot" =
        { device  = "/dev/disk/by-label/boot";
          fsType  = "vfat";
          options = [ "fmask=0022" "dmask=0022" ];
        };

    swapDevices = [ ];

    system.stateVersion = "27.05";

    }
```

## **2**


**Build automated, offline USB installer**

```bash
nix run github:QuackHack-McBlindy/nixos-anytime -- \
  --user "pungkula" \
  --host <hostname> \
  --flake "github:QuackHack-McBlindy/dotfiles" \
  --secret-path "/var/lib/sops-nix/age.age" \
  --secret-file "/var/lib/sops-nix/age.age"
```

<br>

**Flash the USB**

<br>


```bash
# dd result to flash drive (replace sdX)
$ sudo dd if="$(readlink -f ./result/iso/*.iso)" of=/dev/sdX bs=4M status=progress oflag=sync
```

<br>

## **3**

Insert the USB in your host and boot from the USB. <br>
Let it work until it powers down.<br>
Remove the USB from the USB port and boot your system, you are done. <br>
