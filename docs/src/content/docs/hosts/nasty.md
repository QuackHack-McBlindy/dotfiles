---
title: Nasty 
description: MMass storage NAS with room for 15x 3.5" HDD drives.
---

# **nasty**

<br>

Huge NAS with room for 15x 3.5" harddrives.

<br>

<div align="center">
  <img src="https://raw.githubusercontent.com/quackhack-mcblindy/dotfiles/main/hosts/nasty/nasty.jpg" alt="Desktop host" width="680px">
</div>

<br>


| Component | Specification |
|---|---|
| Motherboard | Unknown |
| CPU | Intel Core i5-3570 |
| GPU | Intel HD Graphics 4000 |
| RAM | 8 GB |
| Storage | 29 TB (7 HDDs) |
| ├─ /dev/sda | Hitachi HDS723020BLA642 — 2 TB — / |
| ├─ /dev/sdb | WDC WD40EFZX — 4 TB — /mnt/disks/media1 |
| ├─ /dev/sdc | Seagate ST4000DM004 — 4 TB — /mnt/disks/media2 |
| ├─ /dev/sdd | WDC WD80EFZZ — 8 TB — /mnt/disks/media3 |
| ├─ /dev/sde | Hitachi HDS723020BLA642 — 2 TB — /mnt/disks/media5 |
| ├─ /dev/sdf | WDC WD80EFZZ — 8 TB — /mnt/disks/media4 |
| └─ /dev/sdg | WDC WD10SDRW — 1 TB — /backup |
| Network | Ethernet (model/interface unknown) |
| IP Address | 192.168.1.28 |

<br>

# **config.this**


<br>


<!--- THIS_START --->
```nix
{
  home = "/nix/store/yrvp2n8gxr0qrqn4rfpy5llxcqralac5-source/home";
  host = {
    boot = {
      initrd = {
        availableKernelModules = [
          "xhci_pci"
          "ehci_pci"
          "ahci"
          "usbhid"
          "usb_storage"
          "sd_mod"
        ];
      };
      kernelModules = [
        "kvm-intel"
      ];
      loader = {
        grub = {
          device = "/dev/sda";
          enable = true;
          useOSProber = true;
        };
      };
    };
    headless = true;
    hostname = "nasty";
    interface = [
      "enp3s0"
    ];
    ip = "192.168.1.28";
    keys = {
      privateKeys = { };
      publicKeys = {
        adb = "QAAAACEJNfsfRV4PQ9Ah87MbTVbMkbXC6CAMDOR+0K6mIpv/4TSzYMkc2qit3Kryc55IVOjwR3fJRjj/uL549gZ7nEemWtcd3AsYQBp0iIEor8nu1L/V6jfsTY6Xe/pl06xoroy6OwZRWuDbZ4wD2xQRRQjfPd+JtYnMAWneM6r1V15uR67w4ITvjk3ckyfgNeLZMUwahMRjC3wSjaU9sAdKNmg8yPd8uHZ+mK6mstxJFAGEpnnm1lE7Z2r0DF6h6MKY1++dwhU+WM5BRDNiBg+D4i6fDW4+Z1I9ENuFnjT17zAxZXch04SNlG3O94BANYP7jmKp60OvtDL6msfphntuIUzMCkndF9De0Kv4lJdQxe1d+wf+AFpmtd/xtrk45YdMV+eWCJf2OkidaHmSj4ffkAobpun0VrkZN2Z1JymmdsvUbyMjAsby3Zun0xr3EocUS8Jy5TcsK/dcpD6CB5dqzlHhsHSAWt2TDwPzZYXgV1xc+q+PqM09OVN1xActJu75UMkg5b84U15hwQvYdwB8UaopMWWk6p064c7gxYSfH7fSxwkW2Jy1CElgJa55Pp4SZG9b/3B+VcNL1WSf6v/lvJqPbrRvBqvS0+e9wcFMNZtQKTX3n5X0wW1/czZPCQX+hmM8Uu1qrtaz4rKViIEGf4YR0/9eUGYQVfuAxAh8ZmsroJlnAAEAAQA= pungkula@desktop";
        age = "age16utg7mmk73cn3glrwthtm0p7mf6g3vrd48h3ucpn6wnf28pgxvcsh4rjjp";
        borg = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIMVYczAOBSeS7WfSvzYDOS4Q9Ss+yxCf2G5MVfAALOx/";
        builder = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAINQ7c/AeIpmJS6cWQkHOe4ZEq3DXVRnjtTWuWfx6L46n";
        cache = "cache:/pbj1Agw2OoSSDZcClS69RHa1aNcwwTOX3GIEGKYwPc=";
        host = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIARvG4osF3sXi0nN1fMQecMZaUmiOADw8o6+Wis2q77O";
        iPhone = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIOMcmr+z7k/yCbrFg+JDgo8JCuWqNVYn10ajRbNTp8fq";
        ssh = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIPwZL27kGTQDIlSe03abT9F24nSAizORyjo5cI3BD92s";
        wireguard = "rP+XbuiiTPmsPB1yJ4BHHOtmVVOfn3ucnV4YdfbqAnw=";
      };
    };
    modules = {
      hardware = [
        "cpu/intel"
        "audio"
      ];
      networking = [
        "default"
      ];
      programs = [
        "default"
      ];
      services = [
        "default"
        "ssh"
        "backup"
        "borg"
        "jelly"
        "navidrome"
        "www"
        "duckdns"
      ];
      system = [
        "nix"
        "pkgs"
        "xdg"
      ];
      virtualisation = [
        "docker-rootless"
        "arr"
        "caddy"
      ];
    };
    openTCP = [
      2049
      443
    ];
    openUDP = [
      2049
    ];
    system = "x86_64-linux";
    wgip = "10.0.0.4";
  };
  installer = false;
  theme = {
    cursorTheme = {
      name = "Adwaita";
      package = "/nix/store/4q417fmj4kglw3rpdm2h3hk8cypc7xh2-adwaita-icon-theme-51.0";
      size = 24;
    };
    enable = false;
    fonts = {
      monospace = "DejaVu Sans Mono";
      packages = [ ];
      system = "DejaVu Sans";
    };
    gtkSettings = {
      gtk-application-prefer-dark-theme = "1";
      gtk-cursor-theme-name = "Bibata-Modern-Classic";
      gtk-icon-theme-name = "elementary-xfce-icon-theme";
    };
    iconTheme = {
      name = "Adwaita";
      package = "/nix/store/4q417fmj4kglw3rpdm2h3hk8cypc7xh2-adwaita-icon-theme-51.0";
    };
    name = "gtk3.css";
    styles = "/nix/store/yrvp2n8gxr0qrqn4rfpy5llxcqralac5-source/modules/themes/css/gtk3.css";
    wallpaper = "/nix/store/yrvp2n8gxr0qrqn4rfpy5llxcqralac5-source/home/.config/.wallpaper.png";
  };
  user = {
    builder = {
      enable = false;
      sshKeys = [ ];
    };
    enable = true;
    i18n = "sv_SE.UTF-8";
    me = {
      discord = "";
      dotfilesDir = "/home/pungkula/dotfiles";
      email = "quackhack@protonmail.com";
      extraGroups = [
        "networkmanager"
        "wheel"
        "dialout"
        "docker"
        "dockeruser"
        "users"
        "pungkula"
        "adbusers"
        "audio"
      ];
      hashedPassword = "$y$j9T$m8hPD36i1VMaO5rurbZ4j0$KpzQyat.F6NoWFKpisEj77TvpN2wBGB8ezd26QoKDj6";
      matrix = "";
      mobileDevices = {
        iphone = {
          pubkey = "UFB0T1Y/uLZi3UBtEaVhCi+QYldYGcOZiF9KKurC5Hw=";
          wgip = "10.0.0.7";
        };
        tablet = {
          pubkey = "ETRh93SQaY+Tz/F2rLAZcW7RFd83eofNcBtfyHCBWE4=";
          wgip = "10.0.0.8";
        };
      };
      name = "pungkula";
      repo = "git@github.com:QuackHack-McBlindy/dotfiles.git";
    };
    yubikey = {
      enable = false;
    };
  };
}
```
<!--- THIS_END --->



<br>
