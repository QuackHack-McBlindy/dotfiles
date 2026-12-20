# dotfiles/modules/services/default.nix ⮞ https://github.com/quackhack-mcblindy/dotfiles
{
  config,
  lib,
  pkgs,
  ...
} : let
  cfg = config.this.host.modules.services;
in {
    config = lib.mkIf (lib.elem "default" cfg) {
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
