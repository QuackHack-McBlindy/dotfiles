---
title: Add new host
description: Installing a new fresh host into the flake.
---

# **Quick Start**

This is done in three simple steps: <br>

<br>

## **1**

Create host directory & default.nix with a host template<br>

```bash
HOSTNAME="YOUR_HOSTNAME"
cd dotfiles
mkdir -p hosts/$HOSTNAME

touch hosts/$HOSTNAME/default.nix

cat > hosts/$HOSTNAME/default.nix <<'EOF'
{
  config,
  lib,
  pkgs,
  self,
  ...
} : {

    this = {
        home  = ./../../home; # 🦆 duck say ⮞ nix store home path
        theme = {
            name        = "gtk.css";
            wallpaper   = "/home/pungkula/.config/.wallpaper.png";
            iconTheme   = {
                name    = "Papirus-Dark";
                package = pkgs.papirus-icon-theme;
            };
            cursorTheme = {
                #name    = "Bibata-Modern-Classic";
                name    = "Bibata-Modern-Classic-Hyprcursor";
                package = pkgs.bibata-cursors;
                size    = 16;
            };
            fonts         = {
                system    = "Fira Sans";
                monospace = "Fira Code";
                packages  = [ pkgs.nerd-fonts.jetbrains-mono pkgs.fira-code pkgs.noto-fonts-cjk-sans ];
            };
        };


        user = {
            enable = true;
            me     = { # 🦆 duck say ⮞ USER
                name        = "";
                repo        = "git@github.com:USERNAME/REPO.git";
                email       = "";
                dotfilesDir = "/home/${config.this.user.me.name}/dotfiles";
                extraGroups = [
                  "networkmanager" "wheel" "dialout" "docker" "dockeruser" "zigduck"
                  "users" "pungkula" "adbusers" "audio" "2000" "i2c" "input" "mqtt"
                ];
            i18n = "sv_SE.UTF-8";
            yubikey.enable = true;
            builder = {
                enable  = false;
                sshKeys = [ config.this.host.keys.publicKeys.builder ];
            };
        };

        host = {
            system    = "x86_64-linux";
            headless  = false;
            hostname  = "";
            interface = [ ];
            ip        = "192.168.1.xxx";
            # wgip      = "10.0.0.x";
            openTCP   = [ ];

            boot = {
                kernelModules = [ "kvm-intel" "linux_6_12_hardened.system76-io" ];
                loader.systemd-boot.enable = true;
                loader.efi.canTouchEfiVariables = true;
                binfmt.emulatedSystems = [ "aarch64-linux" ];
                initrd = {
                    availableKernelModules = [ "xhci_pci" "ahci" "nvme" "usbhid" "usb_storage" "sd_mod" ];
                };
            };

            modules   = {
                hardware       = [ "cpu/intel" "audio" ];
                system         = [ "nix" "pkgs" "xdg" "gtk" ];
                networking     = [ ];
                services       = [ ];
                programs       = [ ];
                virtualisation = [ ];
            };

            keys.publicKeys = {
                host      = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAILdwPkRQxlbrbRGwEO5zMJ4m+7QqUQPZg1iqbd5HRP34";
                ssh       = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIPwZL27kGTQDIlSe03abT9F24nSAizORyjo5cI3BD92s";
                age       = "age16utg7mmk73cn3glrwthtm0p7mf6g3vrd48h3ucpn6wnf28pgxvcsh4rjjp";
                wireguard = "Oq0ZaYAnOo5sLpV//OEFwLgjVCxPyeQqf8cZBASluWk=";
            };
        };
    };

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

    # This value determines the NixOS release from which the default
    # settings for stateful data, like file locations and database versions
    # on your system were taken. It‘s perfectly fine and recommended to leave
    # this value at the release version of the first install of this system.
    # Before changing this value read the documentation for this option
    # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
    system.stateVersion = "24.05"; # Did you read the comment?

    }
EOF
```



## **2**

Open the host file and fill in the host configuration:<br>

```bash
nano hosts/<HOSTNAME>/default.nix
```


<br>

Push the changes with git.
<br>

## **3**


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

## **4**

Insert the USB in your host and boot from the USB. <br>
Let it work until it powers down.<br>
Remove the USB from the USB port and boot your system, you are done. <br>
