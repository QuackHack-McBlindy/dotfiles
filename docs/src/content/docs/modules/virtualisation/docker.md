---
title: docker
description: Auto-generated docs for the docker module (virtualisation).
---

# docker

**Category:** `virtualisation`  
**Source:** `modules/virtualisation/docker.nix`  
**Auto-enabled:** no

## Enabling

Add `"docker"` to `config.this.host.modules.virtualisation`:

```nix
this.host.modules.virtualisation = [ "docker" ];
```

## Source

```nix
{
  config,
  lib,
  ...
} : {
    config = lib.mkIf (lib.elem "docker" config.this.host.modules.virtualisation) {
        virtualisation = {
            docker = {
                enable = true;
                enableOnBoot = true;
                autoPrune = {
                    enable = true;
                    dates = "weekly";
                };
                rootless = {
                    enable = false;
                    setSocketVariable = false;
                };
                daemon = {
                    settings = {
                        data-root = "/docker-root";
                        userland-proxy = false;
                    };
                };
            };
        };

    };}
```
