---
title: audio
description: Auto-generated docs for the audio module (hardware).
---

# audio

**Category:** `hardware`  
**Source:** `modules/hardware/audio.nix`  
**Auto-enabled:** no

## Enabling

Add `"audio"` to `config.this.host.modules.hardware`:

```nix
this.host.modules.hardware = [ "audio" ];
```

## Source

```nix
# dotfiles/modules/hardware/audio.nix ⮞ https://github.com/quackhack-mcblindy/dotfiles
#  » ★ QuackHack-McBLindy.com ★ «
{
  config,
  lib,
  pkgs,
  ...
} : {
    config = lib.mkIf (lib.elem "audio" config.this.host.modules.hardware) {
        hardware.enableAllFirmware = true;

        environment.systemPackages = with pkgs; [
            alsa-utils
            pipewire
            wireplumber
            pavucontrol
        ];

        services.pulseaudio.enable = false;
        security.rtkit.enable = true;
        services.pipewire = {
            enable = true;
            alsa.enable = true;
            alsa.support32Bit = true;
            pulse.enable = true;
            # If you want to use JACK applications, uncomment this
            #jack.enable = true;

            # use the example session manager (no others are packaged yet so this is enabled by default,
            # no need to redefine it in your config for now)
            #media-session.enable = true;
        };

    };}
```
