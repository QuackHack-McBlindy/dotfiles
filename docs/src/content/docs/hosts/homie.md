---
title: Homie 
description: Homie is my Zigbee / smart home fanless server.
---

## **homie**

<br>

Zigbee / smart home fanless server.

<br>

<div align="center">
  <img src="https://raw.githubusercontent.com/quackhack-mcblindy/dotfiles/main/hosts/homie/homie.jpg" alt="Homie host" width="680px">
</div>

<br>

| Component | Specification |
|---|---|
| Motherboard | H610I DDR4 |
| CPU | Intel Celeron G6900 |
| GPU | Intel UHD Graphics 710 |
| RAM | 32 GB |
| Storage | 1 TB NVMe SSD |
| ├─ /dev/nvme0n1 | NVMe SSD — 1 TB |
| Network | eno1 |
| Local IP | 192.168.1.211 |

<br>

# **config.this**


<br>



<!--- THIS_START --->
```nix
{
  home = "/nix/store/8l85q1bsi3gj0i28b144xh11js34by0p-source/home";
  host = {
    boot = {
      binfmt = {
        emulatedSystems = [
          "aarch64-linux"
        ];
      };
      initrd = {
        availableKernelModules = [
          "xhci_pci"
          "ahci"
          "nvme"
          "usbhid"
          "usb_storage"
          "sd_mod"
        ];
      };
      kernelModules = [
        "kvm-intel"
        "linux_6_12_hardened.system76-io"
      ];
      loader = {
        efi = {
          canTouchEfiVariables = true;
        };
        systemd-boot = {
          enable = true;
        };
      };
    };
    headless = true;
    hostname = "homie";
    interface = [
      "eno1"
    ];
    ip = "192.168.1.211";
    keys = {
      privateKeys = { };
      publicKeys = {
        adb = "QAAAACEJNfsfRV4PQ9Ah87MbTVbMkbXC6CAMDOR+0K6mIpv/4TSzYMkc2qit3Kryc55IVOjwR3fJRjj/uL549gZ7nEemWtcd3AsYQBp0iIEor8nu1L/V6jfsTY6Xe/pl06xoroy6OwZRWuDbZ4wD2xQRRQjfPd+JtYnMAWneM6r1V15uR67w4ITvjk3ckyfgNeLZMUwahMRjC3wSjaU9sAdKNmg8yPd8uHZ+mK6mstxJFAGEpnnm1lE7Z2r0DF6h6MKY1++dwhU+WM5BRDNiBg+D4i6fDW4+Z1I9ENuFnjT17zAxZXch04SNlG3O94BANYP7jmKp60OvtDL6msfphntuIUzMCkndF9De0Kv4lJdQxe1d+wf+AFpmtd/xtrk45YdMV+eWCJf2OkidaHmSj4ffkAobpun0VrkZN2Z1JymmdsvUbyMjAsby3Zun0xr3EocUS8Jy5TcsK/dcpD6CB5dqzlHhsHSAWt2TDwPzZYXgV1xc+q+PqM09OVN1xActJu75UMkg5b84U15hwQvYdwB8UaopMWWk6p064c7gxYSfH7fSxwkW2Jy1CElgJa55Pp4SZG9b/3B+VcNL1WSf6v/lvJqPbrRvBqvS0+e9wcFMNZtQKTX3n5X0wW1/czZPCQX+hmM8Uu1qrtaz4rKViIEGf4YR0/9eUGYQVfuAxAh8ZmsroJlnAAEAAQA= pungkula@desktop";
        age = "age16utg7mmk73cn3glrwthtm0p7mf6g3vrd48h3ucpn6wnf28pgxvcsh4rjjp";
        borg = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIMVYczAOBSeS7WfSvzYDOS4Q9Ss+yxCf2G5MVfAALOx/";
        builder = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAINQ7c/AeIpmJS6cWQkHOe4ZEq3DXVRnjtTWuWfx6L46n";
        cache = "cache:/pbj1Agw2OoSSDZcClS69RHa1aNcwwTOX3GIEGKYwPc=";
        host = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIIgxAwZZQF+fjTx4l9tfXKRyK4WqPojU1OuDshcbLAnD";
        iPhone = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIOMcmr+z7k/yCbrFg+JDgo8JCuWqNVYn10ajRbNTp8fq";
        ssh = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIPwZL27kGTQDIlSe03abT9F24nSAizORyjo5cI3BD92s";
        wireguard = "BlpQEu1MJbNmx32zgTFO0Otnkb+4XA1pwVdhjHtJBiQ=";
      };
    };
    modules = {
      hardware = [
        "cpu/intel"
        "audio"
      ];
      networking = [
        "default"
        "dns"
        "pool"
        "wg-server"
      ];
      programs = [
        "default"
      ];
      services = [
        "ssh"
        "default"
        "zigduck"
      ];
      system = [
        "nix"
        "xdg"
        "pkgs"
      ];
      virtualisation = [
        "docker-rootless"
      ];
    };
    openTCP = [
      53
      3005
    ];
    openUDP = [ ];
    system = "x86_64-linux";
    wgip = "10.0.0.1";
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
    styles = "/nix/store/8l85q1bsi3gj0i28b144xh11js34by0p-source/modules/themes/css/gtk3.css";
    wallpaper = "/nix/store/8l85q1bsi3gj0i28b144xh11js34by0p-source/home/.config/.wallpaper.png";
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
        "zigduck"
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
        watch = {
          pubkey = "b28LFIbZSxbCLTaK7qsLp0hAMH+yo93+rVV14qif4hY=";
          wgip = "10.0.0.9";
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
