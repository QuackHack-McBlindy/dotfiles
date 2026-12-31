---
title: Fatlap 
description: Fatlap is an 19 inch ASUS laptop. Phat.
---

# **fatlap**

<br>

19 inch ASUS laptop.

<br>


# **config.this**


<br>



<!--- THIS_START --->
```nix
{
  home = "/nix/store/mv6w74ljfrf5i8rkm9vp2i1x1547q05c-source/home";
  host = {
    boot = { };
    headless = false;
    hostname = "fatlap";
    interface = [
      "enp4s0"
    ];
    ip = "192.168.1.254";
    keys = {
      privateKeys = { };
      publicKeys = {
        adb = "QAAAACEJNfsfRV4PQ9Ah87MbTVbMkbXC6CAMDOR+0K6mIpv/4TSzYMkc2qit3Kryc55IVOjwR3fJRjj/uL549gZ7nEemWtcd3AsYQBp0iIEor8nu1L/V6jfsTY6Xe/pl06xoroy6OwZRWuDbZ4wD2xQRRQjfPd+JtYnMAWneM6r1V15uR67w4ITvjk3ckyfgNeLZMUwahMRjC3wSjaU9sAdKNmg8yPd8uHZ+mK6mstxJFAGEpnnm1lE7Z2r0DF6h6MKY1++dwhU+WM5BRDNiBg+D4i6fDW4+Z1I9ENuFnjT17zAxZXch04SNlG3O94BANYP7jmKp60OvtDL6msfphntuIUzMCkndF9De0Kv4lJdQxe1d+wf+AFpmtd/xtrk45YdMV+eWCJf2OkidaHmSj4ffkAobpun0VrkZN2Z1JymmdsvUbyMjAsby3Zun0xr3EocUS8Jy5TcsK/dcpD6CB5dqzlHhsHSAWt2TDwPzZYXgV1xc+q+PqM09OVN1xActJu75UMkg5b84U15hwQvYdwB8UaopMWWk6p064c7gxYSfH7fSxwkW2Jy1CElgJa55Pp4SZG9b/3B+VcNL1WSf6v/lvJqPbrRvBqvS0+e9wcFMNZtQKTX3n5X0wW1/czZPCQX+hmM8Uu1qrtaz4rKViIEGf4YR0/9eUGYQVfuAxAh8ZmsroJlnAAEAAQA= pungkula@desktop";
        age = "age16utg7mmk73cn3glrwthtm0p7mf6g3vrd48h3ucpn6wnf28pgxvcsh4rjjp";
        borg = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIMVYczAOBSeS7WfSvzYDOS4Q9Ss+yxCf2G5MVfAALOx/";
        builder = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAINQ7c/AeIpmJS6cWQkHOe4ZEq3DXVRnjtTWuWfx6L46n";
        cache = "cache:/pbj1Agw2OoSSDZcClS69RHa1aNcwwTOX3GIEGKYwPc=";
        host = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIFSz6e911QVv8HptH8835tv/2K14ypgdsq7xJmTKZsfr";
        iPhone = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIOMcmr+z7k/yCbrFg+JDgo8JCuWqNVYn10ajRbNTp8fq";
        ssh = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIPwZL27kGTQDIlSe03abT9F24nSAizORyjo5cI3BD92s";
        wireguard = "rSQ+GbME0xOkNaZ7VK24nPblu5x2JYVT8XPi4ZyzrAs=";
      };
    };
    modules = {
      hardware = [
        "cpu/intel"
        "audio"
      ];
      networking = [
        "wireless"
        "pool"
        "wg-client"
      ];
      programs = [
        "default"
        "hypr"
        "ghostty"
        "thunar"
        "firefox"
        "vesktop"
      ];
      services = [
        "ssh"
        "keyd"
      ];
      system = [
        "nix"
        "pkgs"
        "xdg"
        "gtk"
      ];
      virtualisation = [ ];
    };
    openTCP = [ ];
    openUDP = [ ];
    system = "x86_64-linux";
    wgip = "10.0.0.3";
  };
  installer = false;
  theme = {
    cursorTheme = {
      name = "Bibata-Modern-Classic";
      package = "/nix/store/9a496rh3c3xgcanqs3sxnlsmd40mrk6c-bibata-cursors-2.0.7";
      size = 32;
    };
    enable = false;
    fonts = {
      monospace = "Fira Code";
      packages = [
        "/nix/store/brzpkkb74jqmiyvrfl50h21wsyysr90y-nerd-fonts-jetbrains-mono-3.5.1+2.304"
        "/nix/store/g0bkbmv9h74r9isibldk7x2j95zyyahd-fira-code-6.2"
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
    styles = "/nix/store/mv6w74ljfrf5i8rkm9vp2i1x1547q05c-source/modules/themes/css/gtk.css";
    wallpaper = "/nix/store/mv6w74ljfrf5i8rkm9vp2i1x1547q05c-source/home/.config/.wallpaper.png";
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
