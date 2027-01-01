---
title: Desktop 
description: My daily driver.
---

# **desktop**

<br>

Originally built as an entry for SteelSeries chmapionships builds.<br>
Today my daily driver.

<br>

<div align="center">
  <img src="https://raw.githubusercontent.com/quackhack-mcblindy/dotfiles/main/hosts/desktop/desktop.jpeg" alt="Desktop host" width="680px">
</div>

<br>

| Component | Specification |
|---|---|
| Display | BenQ GW2480 (1920×1080, 24", 60 Hz) |
| CPU | Intel Core i5-10400 |
| GPU | Intel UHD Graphics 630 |
| RAM | 16 GB |
| Storage | 1 TB NVMe SSD |
| ├─ /dev/nvme0n1 | NVMe SSD — 1 TB |
| Network | enp116s0 |
| Local IP | 192.168.1.111 |

<br>

# **config.this**


<br>


<!--- THIS_START --->
```nix
{
  home = "/nix/store/j4vl6bi11v0np75d0zs3zf17lj14pivi-source/home";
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
    headless = false;
    hostname = "desktop";
    interface = [
      "enp119s0"
    ];
    ip = "192.168.1.111";
    keys = {
      privateKeys = { };
      publicKeys = {
        adb = "QAAAACEJNfsfRV4PQ9Ah87MbTVbMkbXC6CAMDOR+0K6mIpv/4TSzYMkc2qit3Kryc55IVOjwR3fJRjj/uL549gZ7nEemWtcd3AsYQBp0iIEor8nu1L/V6jfsTY6Xe/pl06xoroy6OwZRWuDbZ4wD2xQRRQjfPd+JtYnMAWneM6r1V15uR67w4ITvjk3ckyfgNeLZMUwahMRjC3wSjaU9sAdKNmg8yPd8uHZ+mK6mstxJFAGEpnnm1lE7Z2r0DF6h6MKY1++dwhU+WM5BRDNiBg+D4i6fDW4+Z1I9ENuFnjT17zAxZXch04SNlG3O94BANYP7jmKp60OvtDL6msfphntuIUzMCkndF9De0Kv4lJdQxe1d+wf+AFpmtd/xtrk45YdMV+eWCJf2OkidaHmSj4ffkAobpun0VrkZN2Z1JymmdsvUbyMjAsby3Zun0xr3EocUS8Jy5TcsK/dcpD6CB5dqzlHhsHSAWt2TDwPzZYXgV1xc+q+PqM09OVN1xActJu75UMkg5b84U15hwQvYdwB8UaopMWWk6p064c7gxYSfH7fSxwkW2Jy1CElgJa55Pp4SZG9b/3B+VcNL1WSf6v/lvJqPbrRvBqvS0+e9wcFMNZtQKTX3n5X0wW1/czZPCQX+hmM8Uu1qrtaz4rKViIEGf4YR0/9eUGYQVfuAxAh8ZmsroJlnAAEAAQA= pungkula@desktop";
        age = "age16utg7mmk73cn3glrwthtm0p7mf6g3vrd48h3ucpn6wnf28pgxvcsh4rjjp";
        borg = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIMVYczAOBSeS7WfSvzYDOS4Q9Ss+yxCf2G5MVfAALOx/";
        builder = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAINQ7c/AeIpmJS6cWQkHOe4ZEq3DXVRnjtTWuWfx6L46n";
        cache = "cache:/pbj1Agw2OoSSDZcClS69RHa1aNcwwTOX3GIEGKYwPc=";
        host = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAILdwPkRQxlbrbRGwEO5zMJ4m+7QqUQPZg1iqbd5HRP34";
        iPhone = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIOMcmr+z7k/yCbrFg+JDgo8JCuWqNVYn10ajRbNTp8fq";
        ssh = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIPwZL27kGTQDIlSe03abT9F24nSAizORyjo5cI3BD92s";
        sudo = "ecdsa-sha2-nistp256 AAAAE2VjZHNhLXNoYTItbmlzdHAyNTYAAAAIbmlzdHAyNTYAAABBBPgYvitMqFfGd8i2vv+wOqArNASXUkFTNHPCJ15TZ/pRhlgpJlmOe8E6K0bdgLlHR8jIqgUt6rS7xW7PeLO3GUA= Public key for PIV Authentication";
        wireguard = "Oq0ZaYAnOo5sLpV//OEFwLgjVCxPyeQqf8cZBASluWk=";
      };
    };
    modules = {
      hardware = [
        "fs/ext4"
        "cpu/intel"
        "audio"
      ];
      networking = [
        "pool"
        "wg-client"
      ];
      programs = [
        "hypr"
        "kitty"
        "thunar"
        "firefox"
        "vesktop"
        "matrix"
      ];
      services = [
        "ssh"
        "backup"
        "cache"
        "keyd"
        "duckdns"
        "tor"
      ];
      system = [
        "nix"
        "pkgs"
        "crossEnv"
        "xdg"
        "gtk"
      ];
      virtualisation = [
        "docker"
        "vm"
      ];
    };
    openTCP = [
      8111
      7777
      3030
      9001
      12345
      51821
      8000
    ];
    openUDP = [ ];
    system = "x86_64-linux";
    wgip = "10.0.0.2";
  };
  installer = false;
  theme = {
    cursorTheme = {
      name = "Bibata-Modern-Classic-Hyprcursor";
      package = "/nix/store/9a496rh3c3xgcanqs3sxnlsmd40mrk6c-bibata-cursors-2.0.7";
      size = 16;
    };
    enable = false;
    fonts = {
      monospace = "Fira Code";
      packages = [
        "/nix/store/brzpkkb74jqmiyvrfl50h21wsyysr90y-nerd-fonts-jetbrains-mono-3.5.1+2.304"
        "/nix/store/g0bkbmv9h74r9isibldk7x2j95zyyahd-fira-code-6.2"
        "/nix/store/1dpaikiw06mka7pd03ad40vwalivakqs-noto-fonts-cjk-sans-2.004"
      ];
      system = "Fira Sans";
    };
    gtkSettings = {
      gtk-application-prefer-dark-theme = "1";
      gtk-cursor-theme-name = "Bibata-Modern-Classic";
      gtk-icon-theme-name = "elementary-xfce-icon-theme";
    };
    iconTheme = {
      name = "Papirus-Dark";
      package = "/nix/store/4x7wpf8561w9pzy55kzkcppa0zzfr3kc-papirus-icon-theme-20260801";
    };
    name = "gtk.css";
    styles = "/nix/store/j4vl6bi11v0np75d0zs3zf17lj14pivi-source/modules/themes/css/gtk.css";
    wallpaper = "/home/pungkula/.config/.wallpaper.png";
  };
  user = {
    builder = {
      enable = true;
      sshKeys = [
        "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAINQ7c/AeIpmJS6cWQkHOe4ZEq3DXVRnjtTWuWfx6L46n"
      ];
    };
    enable = true;
    i18n = "sv_SE.UTF-8";
    me = {
      discord = "https://discordapp.com/users/675530282849533952";
      dotfilesDir = "/home/pungkula/dotfiles";
      email = "isthisrandomenough@protonmail.com";
      extraGroups = [
        "networkmanager"
        "wheel"
        "dialout"
        "docker"
        "dockeruser"
        "zigduck"
        "users"
        "pungkula"
        "adbusers"
        "audio"
        "2000"
        "i2c"
        "input"
        "mqtt"
      ];
      hashedPassword = "$y$j9T$m8hPD36i1VMaO5rurbZ4j0$KpzQyat.F6NoWFKpisEj77TvpN2wBGB8ezd26QoKDj6";
      matrix = "https://matrix.to/#/@quackhack-mcblindy:matrix.org";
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
      enable = true;
    };
  };
}
```
<!--- THIS_END --->



<br>
