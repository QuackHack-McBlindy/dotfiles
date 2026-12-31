---
title: services
description: Auto-generated docs for the services module (services).
---

# services

**Category:** `services`  
**Source:** `modules/services/default.nix`  
**Auto-enabled:** yes (when `config.this.host.modules.services` is non-empty)

## Enabling

This module is enabled automatically whenever `config.this.host.modules.services` is non-empty:

```nix
this.host.modules.services = [ /* any module */ ];
```

## Source

```nix
# dotfiles/modules/services/default.nix ⮞ https://github.com/quackhack-mcblindy/dotfiles
{
  config,
  lib,
  pkgs,
  ...
} : let
  cfg = config.this.host.modules.services;
in {
  # 🦆 duck say ⮞ enabled by default (as long as services list is not empty)
  config =
    let
      services = config.this.host.modules.services or [];
    in
    lib.mkIf (services != null && lib.isList services && services != []) {
        services.atd.enable = true;
        services.dbus.implementation = "dbus";

        users.users.${config.this.user.me.name}.extraGroups = [
         "systemd-journal"
        ];

        services.fail2ban = {
          enable = true;

          bantime = "1h";
          maxretry = 3;

          bantime-increment = {
            enable = true;
            multipliers = "1 2 4 8 16 32";
            maxtime = "168h";
            overalljails = true;
          };

          jails = {
            sshd = {
              settings = {
                port = lib.concatMapStringsSep "," toString config.services.openssh.ports;
                filter = "sshd";
                backend = "systemd";
                maxretry = 3;
                findtime = "10m";
                bantime = "1h";
              };
            };
          };
        };


        # mDNS
        services.avahi = {
          enable = true;
          nssmdns4 = true;
          settings.publish = {
            disable-publishing = false;
            publish-addresses = true;
          };
        };

    };}
```
