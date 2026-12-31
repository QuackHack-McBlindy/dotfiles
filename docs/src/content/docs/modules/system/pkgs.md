---
title: pkgs
description: Auto-generated docs for the pkgs module (system).
---

# pkgs

**Category:** `system`  
**Source:** `modules/system/pkgs.nix`  
**Auto-enabled:** no

## Enabling

Add `"pkgs"` to `config.this.host.modules.system`:

```nix
this.host.modules.system = [ "pkgs" ];
```

## Source

```nix
# dotfiles/modules/system/pkgs.nix ⮞ https://github.com/quackhack-mcblindy/dotfiles
{ # 🦆 says⮞ system packages
    config,
    lib,
    pkgs,
    inputs,
    self,
    ...
} : {
    config = lib.mkIf (lib.elem "pkgs" config.this.host.modules.system) {
        nixpkgs.config.permittedInsecurePackages = [ "pnpm-10.29.2" "electron-40.10.5" ];

        environment.systemPackages = lib.mkMerge [
        # 🦆 says⮞ ONLY INSTALLED ON NON-HEADLESS HOSTS
            (lib.mkIf (config.this.host.headless == false) [
                #inputs.zigduck-gnome.packages.${pkgs.system}.default
                #inputs.magnixify.packages.${pkgs.system}.default
                pkgs.duckPUCK
                pkgs.cava
                pkgs.dpms-off
                pkgs.neovim
                pkgs.vim
                pkgs.emacs-gtk
                pkgs.fastfetch
                pkgs.intel-vaapi-driver
                pkgs.libva-utils
                pkgs.socat
                pkgs.nix-prefetch-github
                pkgs.element-desktop
                pkgs.cargo
                pkgs.python314
                pkgs.openssl.dev
                pkgs.pkg-config
                pkgs.alsa-ucm-conf
                pkgs.alsa-lib-with-plugins
                pkgs.rustfmt
                pkgs.clippy
                pkgs.espeak
                pkgs.jellyfin-web
                pkgs.jellycli
                pkgs.kanata
                pkgs.terraform
                pkgs.terraformer

            ])


        # 🦆 says⮞ ONLY INSTALLED ON HEADLESS HOSTS
            (lib.mkIf (config.this.host.headless == true) [


            ])


        # 🦆 says⮞ ONLY INSTALLED ON DESKTOP
            (lib.mkIf (config.networking.hostName == "desktop") [

            ])
        # 🦆 says⮞ FATLAP
            (lib.mkIf (config.networking.hostName == "fatlap") [
                pkgs.hello
            ])

        # 🦆 says⮞ LAPTOP
            (lib.mkIf (config.networking.hostName == "laptop") [
              pkgs.hello

            ])

        # 🦆 says⮞ NASTY
            (lib.mkIf (config.networking.hostName == "nasty") [
              pkgs.hello
            ])




        # 🦆 says⮞ INSTALLED ON ALL HOSTS
            [
                pkgs.networkmanager
                pkgs.kitty
                pkgs.hypr_magnifier
                pkgs.npth
                pkgs.mpv
                pkgs.playerctl
                pkgs.nix-output-monitor
                pkgs.procps
                pkgs.kagi
                pkgs.sunshine
                pkgs.qrencode
                pkgs.age-plugin-yubikey
                pkgs.ntfy-sh

                pkgs.ghostty
                pkgs.imagemagick
                pkgs.smartmontools
                pkgs.mdns
                pkgs.nssmdns
                pkgs.telegraf
                pkgs.procps
                pkgs.pv
                pkgs.starship
                pkgs.nfs-utils
                pkgs.rclone
                pkgs.syncrclone
              #  pkgs.librclone
                pkgs.yq
                pkgs.efibootmgr
                pkgs.grafana-loki
                pkgs.pm2
                pkgs.mosquitto
                pkgs.nixos-option
                pkgs.inotify-tools
                pkgs.bark-server
                pkgs.wyoming-satellite
                pkgs.mpg123
                pkgs.gnuplot
                pkgs.sunwait
                pkgs.rsync
                pkgs.android-tools
                pkgs.libnotify
                pkgs.alsa-utils
                pkgs.nixos-facter
                pkgs.dig
                pkgs.nmap
                pkgs.snapcast
                pkgs.hddtemp
                pkgs.psutils
                #toybox # FIXME unable to use env -c when toybox installed
                pkgs.busybox
                pkgs.catimg # ascii art from img
                pkgs.ncurses
                pkgs.dialog
                pkgs.wget
                pkgs.curl
                pkgs.unzip
                pkgs.dunst
                pkgs.sox
                pkgs.wireguard-tools
                pkgs.nixos-anywhere
                pkgs.nix-serve
                pkgs.nvme-cli
                pkgs.health-rs
                pkgs.nix-index
                pkgs.rich-cli
                pkgs.lsd
                pkgs.gedit
                pkgs.firefox-esr
                pkgs.transmission_4-qt
                pkgs.file
                #pkgs.libsForQt5.qt5.qtwayland
                pkgs.jellyfin-ffmpeg   # transcoding
                pkgs.drawing 	       # simple image editing
                pkgs.vlc  			# media player
                #   amberol
                pkgs.cava
                #pkgs.nordic 		# theme
                pkgs.papirus-icon-theme # theme
                pkgs.poweralertd
                pkgs.signal-desktop 		# signal messaging w/ API
                pkgs.signal-cli
                pkgs.speedtest-cli
                pkgs.jellyfin-media-player
                pkgs.jftui
                pkgs.keepass		# password management
                pkgs.gnome-terminal
                pkgs.gnome-text-editor
                pkgs.bat
                pkgs.ripgrep
                pkgs.vim
                pkgs.libgedit-tepl
                pkgs.gedit
                pkgs.gthumb
                pkgs.ghostty
                pkgs.brave
                # TODO: REMOVE when brave is secure
                #pkgs.google-chrome
                pkgs.systemctl-tui
                pkgs.cheat
                pkgs.pkg-config
                pkgs.fzf
                pkgs.jq
                pkgs.atuin
                pkgs.direnv
                pkgs.nix-direnv
                pkgs.sops
                pkgs.age
                pkgs.rage
                pkgs.syslogng
                pkgs.gum
                pkgs.ripgrep
                pkgs.fd
                pkgs.sd
                pkgs.gnumake
                pkgs.nil 		# Nix language server
                pkgs.nix-info
                pkgs.nixpkgs-fmt
                pkgs.scrcpy
                pkgs.nixos-anywhere
                pkgs.piper-tts
                pkgs.keyd
            ]
        ];

    };}
```
