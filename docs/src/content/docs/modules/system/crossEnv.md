---
title: crossEnv
description: Auto-generated docs for the crossEnv module (system).
---

# crossEnv

**Category:** `system`  
**Source:** `modules/system/crossEnv.nix`  
**Auto-enabled:** no

## Enabling

Add `"crossEnv"` to `config.this.host.modules.system`:

```nix
this.host.modules.system = [ "crossEnv" ];
```

## Source

```nix
# dotfiles/modules/system/crossEnv.nix
{
  config,
  lib,
  pkgs,
  ...
} : {
    config = lib.mkIf (lib.elem "crossEnv" config.this.host.modules.system) {
        boot.binfmt.emulatedSystems = [ "aarch64-linux" ];

        nixpkgs.config.packageOverrides = pkgs: {
            myCrossEnv = pkgs.stdenv.mkDerivation {
                name = "my-cross-env";
                buildInputs = [
                    pkgs.glib
                    pkgs.pkg-config
                    pkgs.cmake
                ];
            };
        };

    };}
```
