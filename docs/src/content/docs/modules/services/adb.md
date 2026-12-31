---
title: adb
description: Auto-generated docs for the adb module (services).
---

# adb

**Category:** `services`  
**Source:** `modules/services/adb.nix`  
**Auto-enabled:** no

## Enabling

Add `"adb"` to `config.this.host.modules.services`:

```nix
this.host.modules.services = [ "adb" ];
```

## Source

```nix
{
  config,
  self,
  lib,
  pkgs,
  ...
} : let
  adbkey = ''
    "@ADBKEY@"
  '';
  adbkeyFile =
    pkgs.runCommand "adbkeyFile"
      { preferLocalBuild = true; }
      ''
        cat > $out <<EOF
${adbkey}
EOF
      '';
in {
    config = lib.mkIf (lib.elem "adb" config.this.host.modules.services) {
        environment.systemPackages = [ pkgs.android-tools ];
        systemd.services.android_config = lib.mkIf (!config.this.installer) {
            wantedBy = [ "multi-user.target" ];
            preStart = ''
                mkdir -p /home/${config.this.user.me.name}/.android
                sed -e "/@ADBKEY@/{
                    r ${config.sops.secrets.adb.path}
                    d
                }" ${adbkeyFile} > /home/${config.this.user.me.name}/.android/adbkey
                echo '${config.this.host.keys.publicKeys.adb}' > /home/${config.this.user.me.name}/.android/adbkey.pub
            '';
            serviceConfig = {
                ExecStart = "${pkgs.bash}/bin/bash -c 'echo succes; sleep 200'";
                Restart = "on-failure";
                RestartSec = "2s";
                RuntimeDirectory = [ config.this.user.me.name ];
                User = config.this.user.me.name;
                ConditionPathExists = config.sops.secrets.adb.path;
            };
        };

    };}
```
