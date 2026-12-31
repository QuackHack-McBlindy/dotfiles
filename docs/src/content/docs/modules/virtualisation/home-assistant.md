---
title: home-assistant
description: Auto-generated docs for the home-assistant module (virtualisation).
---

# home-assistant

**Category:** `virtualisation`  
**Source:** `modules/virtualisation/home-assistant.nix`  
**Auto-enabled:** no

## Enabling

Add `"home-assistant"` to `config.this.host.modules.virtualisation`:

```nix
this.host.modules.virtualisation = [ "home-assistant" ];
```

## Source

```nix
{
  config,
  lib,
  ...
} : {
    config = lib.mkIf (lib.elem "home-assistant" config.this.host.modules.virtualisation) {
        networking.firewall.allowedTCPPorts = [ 8123 ];
        virtualisation.oci-containers = lib.mkIf (!config.this.installer) {
            backend = "docker";
            containers = {
                home-assistant = {
                    image = "ghcr.io/home-assistant/home-assistant:stable";
                    hostname = "home-assistant";
                    # dependsOn = [ "db" ]; # FIXME database
                    autoStart = true;
                    ports = [
                        "8123:8123"
                    ];
                    volumes = [
                        "/etc/localtime:/etc/localtime:ro"
                        "/run/dbus:/run/dbus:ro"
                        "/docker/home-assistant/config:/config"
                    ];
                    # environmentFiles = [
                   #     /docker/env/transmission/.env
                #    ];
                };
            };
        };

    };}
```
