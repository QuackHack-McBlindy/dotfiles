# ❄️🦯🦆 **QuackHack-McBLindy NixOS dotfiles** <br>

<!-- VERSIONS_START -->
![CI](https://github.com/quackhack-mcblindy/dotfiles/actions/workflows/nix.yml/badge.svg)
![License](https://img.shields.io/badge/license-MIT-black?style=plastic-square&logo=opensourceinitiative&logoColor=white)
![NixOS](https://img.shields.io/badge/NixOS-27.05-blue?style=flat-square&logo=NixOS&logoColor=white)
![Nix](https://img.shields.io/badge/Nix-2.35.6-blue?style=flat-square&logo=nixos&logoColor=white)
![Linux Kernel](https://img.shields.io/badge/Linux-6.18.67-red?style=flat-square&logo=linux&logoColor=white)
![Hyprland](https://img.shields.io/badge/Hyprland-0.57.2-00a8cc?style=flat-square&logo=hyprland&logoColor=white)
![Bash](https://img.shields.io/badge/bash-5.3.20-red?style=flat-square&logo=gnubash&logoColor=white)
![Python](https://img.shields.io/badge/Python-3.12-%23FFD43B?style=flat-square&logo=python&logoColor=white)
![Rust](https://img.shields.io/badge/Rust-1.97.1-orange?style=flat-square&logo=rust&logoColor=white)
![yo](https://img.shields.io/badge/💬%20yo-0.2.17-black?style=plastic)
![zigduck](https://img.shields.io/badge/🦆%20zigduck-0.2.18-black?style=plastic)


<!-- VERSIONS_END -->


<div align="right"><sub>

_This is a <abbr title="Magically automated with duck-powered quackery">automagiduckically</abbr> updated README.md_

</sub></div>



[![Sponsors](https://img.shields.io/github/sponsors/QuackHack-McBlindy?logo=githubsponsors&label=Sponsor&style=flat&labelColor=ff1493&logoColor=fff&color=rgba(234,74,170,0.5) "")](https://github.com/sponsors/QuackHack-McBlindy) [![Buy Me a Coffee](https://img.shields.io/badge/Buy%20Me%20a%20Coffee-Sponsor?style=flat&logo=buymeacoffee&logoColor=fff&labelColor=ff1493&color=ff1493)](https://buymeacoffee.com/quackhackmcblindy)



<div align="center">
  <img src="modules/themes/images/banner.png" alt="QuackHack-McBlindy" width="%50">
</div>


> [!CAUTION]
> __Do not blindly run this flake.__ <br>
> **That's my job.** 🧑‍🦯<br>
> [QuackHack-McBLindy.com](https://QuackHack-McBLindy.com)<br>


<img src="modules/themes/images/duck.png" alt="QuackHack-McBlindy" width="160px">



__Here lives all home machines/phone config files,__<br>
__from Hyprland rice and a wicked wild automated house,__<br>
__fully reproducible, crafted as a tiny Nix flake.__<br>
__Glued together by a Nix-flavoured command line utility,__<br>
__easily expanded and used to deploy, doc, and duck around__<br>

<br>

## Table of Contents

- [What Makes This Configuration Unique?](#unique)
- [Desktop](#desktop)
- [Flake](#flake)
- [Quick Start](#installation)
- [yo CLI](#yo)
- [Contact](#contact)
- [Sponsor](#sponsor)



<br>

<a id="toc-unique"></a>
## **What Makes This Configuration Unique?**

**I manage my own homes.**<br>
**I like writing my own stuff.**<br>
**Customized to the max, to maintain all of the below - with no need for either monitor or keyboard.**<br>



| | |
|---|---|
| ❌ Desktop Environment | Reduced distractions equals increased productivity |
| ❌ Home Manager | No ducking way - I just auto-symlink `home` **--->** `/home` |
| 💬 Grammar & Regex | Compiled at build-time from `./bin` **<---** |
| ❌ Home Assistant | Python & YAML? Quack no! - home automations written using that compiled grammar (Nix) |

<br>

**This flake holds**<br>


<!-- BADGES_START -->
| **Category** | **Contents** |
|---|---|
| 🎙️ **Execution** | [![Scripts](https://img.shields.io/badge/📜_Scripts-104-7c3aed?style=plastic)](bin/) [![Voice Scripts](https://img.shields.io/badge/🎙️_Voice_Scripts-74-7c3aed?style=plastic)](bin/) [![Voice Patterns](https://img.shields.io/badge/🎯_Voice_Patterns-8456-7c3aed?style=plastic)](bin/) [![Phrases](https://img.shields.io/badge/💬_Understandable_Phrases-1.14B-7c3aed?style=plastic)](bin/) |
| 🖥️ **Infrastructure** | [![Hosts](https://img.shields.io/badge/🖥️_Hosts-6-2563eb?style=plastic)](hosts/) [![Phones](https://img.shields.io/badge/📲_Phones-1-2563eb?style=plastic)](hosts/pinephone/default.nix) [![ESP32](https://img.shields.io/badge/ESP32-2-2563eb?style=plastic&logo=espressif&logoColor=white)](modules/devices.nix) [![Packages](https://img.shields.io/badge/📦_Packages-404-f97316?style=plastic)](modules/system/pkgs.nix) [![DevShells](https://img.shields.io/badge/🚧_DevShells-11-f97316?style=plastic)](devShells/) |
| 🏠 **Home Automation** | [![TVs](https://img.shields.io/badge/📺_TVs-2-0891b2?style=plastic)](modules/myHouse.nix) [![Channels](https://img.shields.io/badge/📺_Channels-17-0891b2?style=plastic)](modules/myHouse.nix) [![Devices](https://img.shields.io/badge/🐝_Devices-47-0891b2?style=plastic)](modules/devices.nix) [![Scenes](https://img.shields.io/badge/🎨_Scenes-19-0891b2?style=plastic)](modules/myHouse.nix) |
| 🔐 **Security** | [![Yubikeys](https://img.shields.io/badge/🔑_Yubikeys-2-dc2626?style=plastic)](modules/secrets.nix) [![Secrets](https://img.shields.io/badge/🔒_Secrets-42-dc2626?style=plastic)](modules/secrets.nix) |
| 🚀 **Workflows** | [![Auto--Docs](https://img.shields.io/badge/Auto--Docs-✅-22c55e?style=plastic)](.github/workflows/) [![Auto--Deploy](https://img.shields.io/badge/Auto--Deploy-✅-22c55e?style=plastic)](.github/workflows/) |
| 🎉 **???** | [![Pokémon](https://img.shields.io/badge/🔴_Pokémon-5204-e63946?style=plastic)](https://github.com/QuackHack-McBlindy/pokenix) [![Ducks](https://img.shields.io/badge/🦆_Ducks-4594-eab308?style=plastic)](bin/) | [![Posts](https://img.shields.io/badge/📝_Posts-9-7c3aed?style=flat-square)](modules/posts) |
<!-- BADGES_END -->

_List would get long, very quackly._ <br>
_perhaps a more suitable question would be:_ <br>
_"What makes this configuration common?_" <br>

<br>

**honorable mentions in my flake inputs:**

| | Input | Description |
|---|---|---|
| 🔒 | [sops-nix](https://github.com/Mic92/sops-nix) | awesome secret keepin' |
| 🗣️ | [yo](https://github.com/QuackHack-McBlindy/yo) | holds my scripts and grammar, runs the voice pipeline |
| 🦆 | [zigduck](https://github.com/QuackHack-McBlindy/zigduck) | automates my house |
| 🔴 | [PokéNix](https://github.com/QuackHack-McBlindy/pokenix) | builds & deploys [my Pokémon collection](https://quackhack-mcblindy.github.io/pokenix/) |

<br>

<a id="toc-desktop"></a>
## **Desktop**

I don't use a desktop environment *per se*, but I do sometimes use a monitor. <br>
Each window has it's own magnification level configured, that's applied as the window is focused. *(🦯🦆)* <br>

<div align="center">
  <img src="home/.config/Screenshots/locked.png" alt="Hyprlock" width="%50">
</div><br>

<div align="center">
  <img src="home/.config/Screenshots/desktop.png" alt="Hyprland" width="%50">
</div><br>



My Hyprland Lua configuration files can be found at [home/hyprland](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/home/hyprland).<br>

The Nix part of the Hyprland configuration is at [modules/programs/hyprland.nix](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/modules/programs/hyprland.nix).<br>

<br>


### **Keybindings**

For obvious reasons I prefer keyboard over mouse usage.<br><br>

<details><summary><strong>
View all keybindings
</strong></summary>

<br>

<!-- KEYBINDS_START -->

| Key | Action | Options |
|-----|--------|---------|
| `SUPER + mouse:272` | `zoom(1) hl.dispatch(hl.dsp.window.drag())` | mouse=true |
| `SUPER + mouse:273` | `window.resize()` | mouse=true |
| `SUPER + ALT + mouse:272` | `window.resize()` | mouse=true |
| `SUPER + mouse:274` | `window.fullscreen()` | click=true |
| `SUPER + SHIFT + E` | `exec_cmd("pkill Hyprland")` |  |
| `SUPER + Q` | `window.close()` |  |
| `CTRL + Q` | `window.close()` |  |
| `SUPER + F` | `window.fullscreen()` |  |
| `SUPER + G` | `zoom(1) hl.dispatch(hl.dsp.exec_cmd("uwsm app -- ghostty"))` |  |
| `SUPER + section` | `zoom(1) hl.dispatch(hl.dsp.exec_cmd("uwsm app -- ghostty"))` |  |
| `SUPER + W` | `zoom(3) hl.dispatch(hl.dsp.exec_cmd("uwsm app -- firefox-esr"))` |  |
| `SUPER + E` | `zoom(1) hl.dispatch(hl.dsp.exec_cmd("uwsm app -- gnome-text-editor"))` |  |
| `SUPER + SHIFT + N` | `group.next()` |  |
| `SUPER + SHIFT + P` | `group.prev()` |  |
| `SUPER + R` | `layout("togglesplit")` |  |
| `SUPER + T` | `window.float({ action = "toggle" })` |  |
| `SUPER + P` | `window.pseudo()` |  |
| `CTRL + W` | `openOrMaximize("firefox", "firefox-esr") zoom(4)` |  |
| `CTRL + G` | `openOrFocus("com.mitchellh.ghostty", "ghostty") zoom(1)` |  |
| `section` | `openOrFocus("com.mitchellh.ghostty", "ghostty") zoom(1)` |  |
| `CTRL + E` | `openOrFocus("org.gnome.TextEditor", "gnome-text-editor") zoom(4)` |  |
| `CTRL + SHIFT + Z` | `openOrFocus("zigduck-qt", "zigduck-qt") zoom(1)` |  |
| `CTRL + SHIFT + D` | `openOrFocus("thunar", "thunar $HOME/dotfiles") zoom(3)` |  |
| `CTRL + H` | `openOrFocus("thunar", "thunar $HOME") zoom(3)` |  |
| `SUPER + M` | `openOrFocus("element-desktop", "element") zoom(2)` |  |
| `SUPER + D` | `openOrFocus("vesktop", "vesktop") zoom(2)` |  |
| `KP_Add` | `exec_cmd("hypr-magnifier zoom-in")` | repeating=true |
| `KP_Subtract` | `exec_cmd("hypr-magnifier zoom-out")` | repeating=true |
| `SUPER + KP_Add` | `zoom(4)` | repeating=true |
| `SUPER + KP_Subtract` | `zoom(1)` | repeating=true |
| `SUPER + Escape` | `exec_cmd("pkill wlogout || uwsm app -- wlogout -p layer-shell")` |  |
| `SUPER + L` | `exec_cmd("hypr-magnifier set-zoom 1; hyprlock")` |  |
| `SUPER + I` | `exec_cmd("hypr-magnifier set-zoom 1; hyprlock")` |  |
| `SUPER + O` | `exec_cmd("pgrep wl-ocr || uwsm app -- wl-ocr")` |  |
| `XF86Favorites` | `exec_cmd("pgrep wl-ocr || uwsm app -- wl-ocr")` |  |
| `XF86Calculator` | `exec_cmd("pkill gnome-calculator || uwsm app -- gnome-calculator")` |  |
| `SUPER + U` | `exec_cmd("XDG_CURRENT_DESKTOP=gnome pgrep -f gnome-control-center || uwsm app -- nix-shell -p gnome-control-center --run 'gnome-control-center'")` |  |
| `SUPER + left` | `focus({ direction = "l" })` |  |
| `SUPER + right` | `focus({ direction = "r" })` |  |
| `SUPER + up` | `focus({ direction = "u" })` |  |
| `SUPER + down` | `focus({ direction = "d" })` |  |
| `Print` | `exec_cmd("pgrep hyprscreenshot || uwsm app -- hyprscreenshot")` | locked=true |
| `SUPER + SHIFT + R` | `exec_cmd("pgrep hyprscreenshot || uwsm app -- hyprscreenshot")` |  |
| `ALT + Print` | `exec_cmd("pgrep gpu-screen-recorder-gtk || uwsm app -- gpu-screen-recorder-gtk")` |  |
| `SUPER + Tab` | `exec_cmd("hyprctl dispatch cyclenext")` | repeating=true |
| `ALT + Tab` | `exec_cmd("hyprctl dispatch cyclenext")` | repeating=true |
| `CTRL + SHIFT + Tab` | `exec_cmd("hyprctl dispatch cycleprev")` | repeating=true |
| `SUPER + bracketleft` | `focus({ workspace = "m-1" })` |  |
| `SUPER + bracketright` | `focus({ workspace = "m+1" })` |  |
| `SUPER + SHIFT + bracketleft` | `focus({ monitor = "l" })` |  |
| `SUPER + SHIFT + bracketright` | `focus({ monitor = "r" })` |  |
| `SUPER + SHIFT + ALT + bracketleft` | `workspace.move({ monitor = "l" })` |  |
| `SUPER + SHIFT + ALT + bracketright` | `workspace.move({ monitor = "r" })` |  |
| `SUPER + 1` | `focus({ workspace = 1 })` |  |
| `SUPER + SHIFT + 1` | `window.move({ workspace = 1 })` |  |
| `SUPER + 2` | `focus({ workspace = 2 })` |  |
| `SUPER + SHIFT + 2` | `window.move({ workspace = 2 })` |  |
| `SUPER + 3` | `focus({ workspace = 3 })` |  |
| `SUPER + SHIFT + 3` | `window.move({ workspace = 3 })` |  |
| `SUPER + 4` | `focus({ workspace = 4 })` |  |
| `SUPER + SHIFT + 4` | `window.move({ workspace = 4 })` |  |
| `SUPER + 5` | `focus({ workspace = 5 })` |  |
| `SUPER + SHIFT + 5` | `window.move({ workspace = 5 })` |  |
| `SUPER + 6` | `focus({ workspace = 6 })` |  |
| `SUPER + SHIFT + 6` | `window.move({ workspace = 6 })` |  |
| `SUPER + 7` | `focus({ workspace = 7 })` |  |
| `SUPER + SHIFT + 7` | `window.move({ workspace = 7 })` |  |
| `SUPER + 8` | `focus({ workspace = 8 })` |  |
| `SUPER + SHIFT + 8` | `window.move({ workspace = 8 })` |  |
| `SUPER + 9` | `focus({ workspace = 9 })` |  |
| `SUPER + SHIFT + 9` | `window.move({ workspace = 9 })` |  |
| `SUPER + 0` | `focus({ workspace = 10 })` |  |
| `SUPER + SHIFT + 0` | `window.move({ workspace = 10 })` |  |
| `SUPER + Space` | `local ws = hl.get_active_workspace() if not ws.has_fullscreen then hl.dispatch(hl.dsp.exec_cmd("hyprlauncher")) end` | release=true |
| `XF86AudioPlay` | `exec_cmd("playerctl play-pause")` | locked=true |
| `XF86AudioPrev` | `exec_cmd("playerctl previous")` | locked=true |
| `XF86AudioNext` | `exec_cmd("playerctl next")` | locked=true |
| `XF86AudioMute` | `exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle")` | locked=true |
| `XF86AudioMicMute` | `exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle")` | locked=true |
| `XF86AudioRaiseVolume` | `exec_cmd("wpctl set-volume -l '1.0' @DEFAULT_AUDIO_SINK@ 6%+")` | locked=true, repeating=true |
| `XF86AudioLowerVolume` | `exec_cmd("wpctl set-volume -l '1.0' @DEFAULT_AUDIO_SINK@ 6%-")` | locked=true, repeating=true |

<!-- KEYBINDS_END -->

<br>

</details>

<br>

### **The Stack**

| Layer | Use |
|---|---|
| Display Protocol | Wayland |
| Login Manager | Greetd |
| Compositor / WM | Hyprland |
| Bar / Panel | Waybar |
| Terminal Emulator | Ghostty |
| Shell | Bash |
| Launcher | Hyprlauncher |
| File Manager | Thunar |
| Editor | Nano |
| Networking | NetworkManager & WireGuard |
| Lock Screen | Hyprlock |
| Wallpaper | Hyprpaper |


<br>

<a id="toc-flake"></a>
## ❄️ **Flake**

<details><summary><strong>
Define yourself at `config.this.user.me`.
</strong></summary>

<!-- USER_START -->
```nix
{
  discord = "https://discordapp.com/users/675530282849533952";
  dotfilesDir = "/home/pungkula/dotfiles";
  email = "isthisrandomenough@protonmail.com";
  extraGroups = [ "networkmanager" "wheel" "dialout" "docker" "dockeruser" "zigduck" "users" "pungkula" "adbusers" "audio" "2000" "i2c" "input" "mqtt" ];
  hashedPassword = "$y$j9T$m8hPD36i1VMaO5rurbZ4j0$KpzQyat.F6NoWFKpisEj77TvpN2wBGB8ezd26QoKDj6";
  matrix = "https://matrix.to/#/@quackhack-mcblindy:matrix.org";
  mobileDevices =   {
    iphone =     {
      pubkey = "UFB0T1Y/uLZi3UBtEaVhCi+QYldYGcOZiF9KKurC5Hw=";
      wgip = "10.0.0.7"
    };
    tablet =     {
      pubkey = "ETRh93SQaY+Tz/F2rLAZcW7RFd83eofNcBtfyHCBWE4=";
      wgip = "10.0.0.8"
    };
    watch =     {
      pubkey = "b28LFIbZSxbCLTaK7qsLp0hAMH+yo93+rVV14qif4hY=";
      wgip = "10.0.0.9"
    }
  };
  name = "pungkula";
  repo = "git@github.com:QuackHack-McBlindy/dotfiles.git"
}
```

<!-- USER_END -->

</details>


<details><summary><strong>
Define each hosts data at `config.this.host`.
</strong></summary>

<!-- HOST_START -->
```nix
{
  boot =   {
    binfmt =     {
      emulatedSystems = [ "aarch64-linux" ]
    };
    initrd =     {
      availableKernelModules = [ "xhci_pci" "ahci" "nvme" "usbhid" "usb_storage" "sd_mod" ]
    };
    kernelModules = [ "kvm-intel" "linux_6_12_hardened.system76-io" ];
    loader =     {
      efi =       {
        canTouchEfiVariables = true
      };
      systemd-boot =       {
        enable = true
      }
    }
  };
  hostname = "desktop";
  interface = [ "enp119s0" ];
  ip = "192.168.1.111";
  keys =   {
    privateKeys =     {

    };
    publicKeys =     {
      adb = "QAAAACEJNfsfRV4PQ9Ah87MbTVbMkbXC6CAMDOR+0K6mIpv/4TSzYMkc2qit3Kryc55IVOjwR3fJRjj/uL549gZ7nEemWtcd3AsYQBp0iIEor8nu1L/V6jfsTY6Xe/pl06xoroy6OwZRWuDbZ4wD2xQRRQjfPd+JtYnMAWneM6r1V15uR67w4ITvjk3ckyfgNeLZMUwahMRjC3wSjaU9sAdKNmg8yPd8uHZ+mK6mstxJFAGEpnnm1lE7Z2r0DF6h6MKY1++dwhU+WM5BRDNiBg+D4i6fDW4+Z1I9ENuFnjT17zAxZXch04SNlG3O94BANYP7jmKp60OvtDL6msfphntuIUzMCkndF9De0Kv4lJdQxe1d+wf+AFpmtd/xtrk45YdMV+eWCJf2OkidaHmSj4ffkAobpun0VrkZN2Z1JymmdsvUbyMjAsby3Zun0xr3EocUS8Jy5TcsK/dcpD6CB5dqzlHhsHSAWt2TDwPzZYXgV1xc+q+PqM09OVN1xActJu75UMkg5b84U15hwQvYdwB8UaopMWWk6p064c7gxYSfH7fSxwkW2Jy1CElgJa55Pp4SZG9b/3B+VcNL1WSf6v/lvJqPbrRvBqvS0+e9wcFMNZtQKTX3n5X0wW1/czZPCQX+hmM8Uu1qrtaz4rKViIEGf4YR0/9eUGYQVfuAxAh8ZmsroJlnAAEAAQA= pungkula@desktop";
      age = "age16utg7mmk73cn3glrwthtm0p7mf6g3vrd48h3ucpn6wnf28pgxvcsh4rjjp";
      borg = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIMVYczAOBSeS7WfSvzYDOS4Q9Ss+yxCf2G5MVfAALOx/";
      builder = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAINQ7c/AeIpmJS6cWQkHOe4ZEq3DXVRnjtTWuWfx6L46n";
      cache = "cache:/pbj1Agw2OoSSDZcClS69RHa1aNcwwTOX3GIEGKYwPc=";
      host = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAILdwPkRQxlbrbRGwEO5zMJ4m+7QqUQPZg1iqbd5HRP34";
      iPhone = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIOMcmr+z7k/yCbrFg+JDgo8JCuWqNVYn10ajRbNTp8fq";
      ssh = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIPwZL27kGTQDIlSe03abT9F24nSAizORyjo5cI3BD92s";
      sudo = "ecdsa-sha2-nistp256 AAAAE2VjZHNhLXNoYTItbmlzdHAyNTYAAAAIbmlzdHAyNTYAAABBBPgYvitMqFfGd8i2vv+wOqArNASXUkFTNHPCJ15TZ/pRhlgpJlmOe8E6K0bdgLlHR8jIqgUt6rS7xW7PeLO3GUA= Public key for PIV Authentication";
      wireguard = "Oq0ZaYAnOo5sLpV//OEFwLgjVCxPyeQqf8cZBASluWk="
    }
  };
  modules =   {
    hardware = [ "cpu/intel" "audio" ];
    networking = [ "default" "pool" "wg-client" ];
    programs = [ "default" "hypr" "thunar" "firefox" "vesktop" "matrix" ];
    services = [ "ssh" "default" "yo-client" "backup" "cache" "keyd" "duckdns" "tor" ];
    system = [ "nix" "pkgs" "crossEnv" "xdg" "gtk" ];
    virtualisation = [ "docker" "vm" ]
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
  openUDP = [  ];
  system = "x86_64-linux";
  wgip = "10.0.0.2"
}
```

<!-- HOST_END -->

</details>


<details><summary><strong>
Define any optional theme configuration at `config.this.theme`.
</strong></summary>

<!-- THEME_START -->
```nix
{
  cursorTheme =   {
    name = "Bibata-Modern-Classic-Hyprcursor";
    package = "/nix/store/1f7mszv55r14nmaajkzmkrdm132q68d6-bibata-cursors-2.0.7";
    size = 16
  };
  enable = false;
  fonts =   {
    monospace = "Fira Code";
    packages = [ "/nix/store/1kavszab79773pm7rq2s1xigraqil8iw-fira-code-6.2" ];
    system = "Fira Sans"
  };
  gtkSettings =   {
    gtk-application-prefer-dark-theme = "1";
    gtk-cursor-theme-name = "Bibata-Modern-Classic";
    gtk-icon-theme-name = "elementary-xfce-icon-theme"
  };
  iconTheme =   {
    name = "Papirus-Dark";
    package = "/nix/store/l49vlyfa47c0dvbwc5g0b208k56p6kik-papirus-icon-theme-20260801"
  };
  name = "gtk.css";
  styles = "/nix/store/r2gc0s8siyk86cmjaw1p5isafi5mvpxi-gtk.css";
  wallpaper = "/nix/store/wx278z55xzk9wx5c0rr31ijmz1mxcikc-.background-image.png"
}
```

<!-- THEME_END -->

</details>


<details><summary><strong>
Define Zigbee-devices, scenes, automations, tv's, channels etc at `config.house`.
</strong></summary>

<!-- SMARTHOME_START -->
# dotfiles/modules/myHouse.nix ⮞ https://github.com/quackhack-mcblindy/dotfiles
```nix
# dotfiles/modules/myHouse.nix ⮞ https://github.com/quackhack-mcblindy/dotfiles
#  » ★ QuackHack-McBLindy.com ★ «
# 🦆 ⮞ my house - qwack! entire home automation in natural language!
{ #  » ★ github.com/QuackHack-McBlindy/zigduck ★ «
  config,
  lib,
  self,
  zigduck,
  hosts,
  devices,
  icons,
  pkgs,
  ...
} : let
  # 🦆 says ⮞ load custom pages for da dashboard
  customPages  = import ./dashboard.nix { inherit lib config pkgs; };
  pages        = customPages.pages;
  # 🦆 says ⮞ import ma devicez
  houseDevices    = import ./devices.nix { inherit lib config pkgs icons hosts zigduck; };
  myDevices       = houseDevices.devices;
  myZigbeeDevices = houseDevices.zigbee;

  # 🦆 says ⮞ load css files
  css.tv     = builtins.readFile ./themes/css/duckdash/tv.css;
  css.chat   = builtins.readFile ./themes/css/duckdash/chat.css;

  # 🦆 says ⮞ auto detect summer/winter time (for EPG)
  flakeEpoch =
    if self ? lastModified then toString self.lastModified
    else throw "flake has no lastModified - needs to be a git-backed flake";
  tzProbe = pkgs.runCommand "tz-probe" {
    nativeBuildInputs = [ pkgs.tzdata ];
    env.TZDIR = "${pkgs.tzdata}/share/zoneinfo";
    env.EPOCH = flakeEpoch;
  } ''
    TZ=Europe/Stockholm date -d "@$EPOCH" +%z > $out
  '';
  tzOffset = lib.strings.trim (builtins.readFile tzProbe);
  timezone_offset_hours = {
    "+0100" = -1;
    "+0200" = -2;
  }.${tzOffset} or (throw "unexpected TZ offset from tzdata: ${tzOffset}");

  # 🦆 says ⮞ now we can stream tts yo - from zigduck yo
  yoClientsJson = pkgs.writeText "yo-clients.json" (builtins.toJSON (
    map (c: c // { connected_at = 0; })
    [
      { room = "livingroom"; ip = hosts.desktop.ip;               gain = 1.0; }
      { room = "esp";        ip = devices.ESP32-S3-BOX-3.ip;    gain = 1.0; }
    ]
  ));

in { # 🦆 duck say ⮞ house config
  yo.splitWords = [ ];
  house = {
    languages = [ "sv" ];
    # 🦆 says ⮞ ROOM CONFIGURATION
    rooms = {
      bedroom    = {
        icon     = icons.room.bedroom;
        aliases  = [ "sovrum" "sovrummet" ];
      };
      hallway    = {
        icon     = icons.room.hallway;
        aliases  = [ "hall" "hallen" "entren" ];
      };
      kitchen    = {
        icon     = icons.room.kitchen;
        aliases  = [ "kök" "köket" "matsal" "matsalen" ];
      };
      livingroom = {
        icon     = icons.room.livingroom;
        aliases  = [ "vardagsrum" "vardagsrummet" ];
      };
      wc         = {
        icon     = icons.room.wc;
        aliases  = [ "toa" "toan" "toaletten" "dass" "skithuset" ];
      };
      tv-area    = {
        entertainment = true;
        icon          = icons.tv;
      };
      other.icon      = icons.room.other;
    };

    # 🦆 says ⮞ presence home/away state
    # 🦆 ⮞ collected in various ways for successful detection
    presence = {
      probes      = [ devices.iphone.ip ];
      homeActions = [ "skicka en notis om 🏠 ☑️ BACK HOME!" ];
      delay       = 45; # 🦆 ⮞ away 45 min then
      awayActions = [ "skicka en notis om 🏠 ❌ LEFT HOME! samt släck alla lampor" ];
    };

    # 🦆 says ⮞ media
    https.media.urlFile       = config.sops.secrets.webserver.path;
    media.root                = "/Pool"; # 🦆 ⮞ i like pools!
    media.youtubePasswordFile = config.sops.secrets.youtube_api_key.path;
    media = {
      movies      = "${config.house.media.root}/Movies";
      tv          = "${config.house.media.root}/TV";
      music       = "${config.house.media.root}/Music";
      musicVideos = "${config.house.media.root}/Music_Videos";
      otherVideos = "${config.house.media.root}/Other_Videos";
      podcasts    = "${config.house.media.root}/Podcasts";
      audiobooks  = "${config.house.media.root}/Audiobooks";
    };

    # 🦆 ⮞ DEVICES (non zigbee/NixOS) imported devices.nix ⮜
    devices = myDevices;

# 🦆 ⮞ ZIGBEE ⮜ 🐝
    zigbee = {
      # 🦆 ⮞ DEVICES (loaded from devices.nix) ⮜
      devices = myZigbeeDevices;

      # 🦆 says ⮞ encrypted zigbee network key
      networkKeyFile = config.sops.secrets.z2m_network_key.path;

      # 🦆 says ⮞ mosquitto authentication
      mosquitto = {
        host  = (lib.findFirst
              (h: lib.elem "zigduck" h.modules.services)
              (throw "NO ZIGDUCK HOST")
              (lib.attrValues hosts)).ip;
        username     = "mqtt";
        passwordFile = config.sops.secrets.mosquitto.path;
        baseTopic    = "zigduck";
      };

      # 🦆 says ⮞ TV light syncin'
      hueSyncBox = {
        enable   = true;
        # 🦆 says ⮞ sadly needed (i disable itz internet access - u should too)
        bridge   = {
          passwordFile = config.sops.secrets.hueBridgeAPI.path;
          # 🦆 says ⮞ run the following to get api token:
          # curl -X POST http://192.168.1.33/api -d '{"devicetype":"house#nixos"}'
          ip           = devices.hue-bridge.ip;
        };
        syncBox = { # C42996020AAE
          # 🦆 says ⮞ run the following to get api token for the sync box:
          # curl -k -sS -X POST "https://192.168.1.34/api/v1/registrations" -H "Content-Type: application/json" -d '{"appName": "zigduck", "instanceName": "zigduck"}'
          passwordFile = config.sops.secrets.hueSyncAPI.path;
          ip           = devices.hue-sync.ip;
          tv           = "shield";
        };
      };

      # 🦆says⮞ coordinator configuration
      coordinator = {
        vendorId  =  "10c4";
        productId = "ea60";
        symlink   = "zigbee"; # 🦆 says ⮞ diz symlinkz da serial port to /dev/zigbee
      };

      # 🦆 says ⮞ optional dimmer config
      dimmer.message            = "action";
      # 🦆 ⮞ clickin' fast cyclez scnes in da dimmers room!
      dimmer.doubleClickTimeout = 500;

      # 🦆 says ⮞ when motion triggers lights on
      motion = {
        when.dark.enable = true;
        trigger.lights = {
          after        = 14;
          before       = 9;
          duration     = 720;
          transition   = true;
        };
      };

      # 🦆 says ⮞ when no motion triggers ALL lights off
      no.motion.trigger = {
        all.lights.off  = {
          enable  = true;
          after   = 90;  # 🦆 says ⮞ min
          exclude = [ ]; # 🦆 says ⮞ list of strings, devices to exclude (friendly name/alias, leaves their states as-is)
        };
      };


  # 🦆 ⮞ AUTOMATIONS ⮜
      automations = { # 🦆 says ⮞ here we start quackin'
        string.prefix = "yo do";
        # 🦆 says ⮞ there are 8 different automation types
        # 🦆 ⮞ 1. greeting automation
        greeting  = {
          enable       = true;
          awayDuration = 7200;
          door         = "Door Sensor Hall";
          delay        = 10; # 🦆 ⮞ welcome back home idiot
          actions = [ "säg välkommen hem idiot" ];
        };

        # 🦆 says ⮞ 2. state changed automations
#        state_changed = {
#          test_fan_logs_light = {
#            enable = true;
#            description = "When kitchen fan turns ON, log it + turn on kitchen light";
#            device   = "Golvet";
#            property = "state";
#            from     = "ON";
#            to       = "OFF";
#            actions = [
#              {
#                type      = "device";
#                device    = "Fläkt";
#                operation = "off";
#              }
#            ];
#          };
#        };

        # 🦆 says ⮞ 3. MQTT triggered automations
        mqtt_triggered  = {

          flash_lights  = {
            enable      = true;
            description = "Flash lights";
            topic       = "${zigduck.baseTopic}/effects/flash";
            actions  = [
              # 🦆 ⮞ create a state snapshot and name it before flash & wait two seconds
              # 🦆 ⮞ activate different color rich slow transition scene & wait seven seconds
              # 🦆 ⮞ turn on all lights & wait four seconds & turn off all lights quickly as fuck & wait three secs
              # 🦆 ⮞ turn on all lights & wait four secs & turn off all lights again quick af & wait three secs
              # 🦆 ⮞ turn lights back on again & sleep five sec and finally restore system state to before flash
              "skapa en snapshot och döp den till innan flashen samt vänta två sekunder"
              "tänd alla lampor samt vänta fyra sekunder"
              "släck alla lampor fort som fan samt vänta tre sekunder"
              "tänd alla lampor samt vänta fyra sekunder"
              "släck allt igen fort utav helvete samt vänta tre sekunder"
              "tänd allt samt vänta fem sekunder och slutligen återställ systemet till innan flashen"
            ];
          };

          living_cealing = {
            enable       = true;
            description  = "Give the cealing life. Life in colors.";
            topic        = "${zigduck.baseTopic}/effects/living/cealing";
            actions  = [
              # 🦆 ⮞ activate color rich slow transition scene & wait five seconds
              # 🦆 ⮞ activate different color rich slow transition scene & wait seven seconds
              # 🦆 ⮞ activate different color rich slow transition scene & wait eleven seconds
              "aktivera scen levande tak ett samt vänta fem sekunder"
              "aktivera scen levande tak två samt vänta sju sekunder"
              "aktivera scen levande tak tre samt vänta elva sekunder"
            ];
          };

          loop_cealing   = {
            enable       = true;
            description  = "Give the cealing life. Life in colors.";
            topic        = "${zigduck.baseTopic}/effects/living/cealing/loop";
            actions  = [
            # 🦆 ⮞ loop living cealing until state changes
            "loopa levande taket tills den ändrar tillstånd"
            ];
          };

          alarm_wakeup  = {
            enable      = true;
            description = "Time to wake up!";
            conditions  = [ { type = "someone_home"; } ];
            topic       = "${zigduck.baseTopic}/alarm/triggered";
            actions  = [ # 🦆 say ⮞ GOOD LUCK STAYING IN BED
              # 🦆 ⮞ notify, flash lights, TTS scream, raise the beds head & feet parts upwards at max
              # 🦆 ⮞ wait then start blinking lights like raveparty, play sounds on all ESP32,
              # 🦆 ⮞ wait & roll up blindz & play sum moar sounds, check motion sensors & if no motion - call the TV remote!
              "skicka en notis om ⏰ ALARM: Wake up! samt flasha ljuset"
              "säg UPP MED DIG LATMASK!!! sedan styr sängens fötter upp samt styr sängens huvud uppåt"
              "vänta tio sekunder sedan blinkepartaj"
              "pinga boxen samt pinga klockan sedan vänta tio sekunder"
              "rulla upp persiennerna samt pinga boxen"
              "om det inte är någon i sovrummet så ring fjärrkontrollen"
            ];
          };

          timer_finish  = {
            enable      = true;
            description = "a timer is ringing";
            conditions  = [ { type = "someone_home"; } ];
            topic       = "${zigduck.baseTopic}/timer/finished";
            actions  = [ # 🦆 says ⮞ notify, flash lights, TTS, wait and play sound on ESP32
              "skicka en notis om ⏰ TIMER finish!! samt flasha ljuset"
              "säg timern ringer!! timern ringer!! sedan vänta sju sekunder samt pinga boxen"
            ];
          };




      # 🦆 says ⮞ below are used to create cards
      # 🦆 says ⮞ cards are read & displayed by the frontend
          # 🦆say⮞ crypto tickers
          xmr           = {
            enable      = true;
            description = "Updating XMR price data on dashboard";
            topic       = "${zigduck.baseTopic}/crypto/xmr/price";
            actions     = [ "spara current_price i xmr.json" ];
          };
          btc           = {
            enable      = true;
            description = "Updating BTC price data on dashboard";
            topic       = "${zigduck.baseTopic}/crypto/btc/price";
            actions     = [ "spara current_price i btc.json" ];
          };
          # 🦆say⮞ energy tracking
          energyPrice   = {
            enable      = true;
            description = "Updating energy data on dashboard";
            topic       = "${zigduck.baseTopic}/tibber/energy";
            actions     = [ "spara current_price i energy_price.json" ];
          };
          energyUsage   = {
            enable      = true;
            description = "Updating energy data on dashboard";
            topic       = "${zigduck.baseTopic}/tibber/energy";
            actions     = [ "spara monthly_usage i energy_usage.json" ];
          };
          # 🦆say⮞ hallway temperature
          temperature   = {
            enable      = true;
            description = "Updating temperature data on dashboard";
            topic       = "${zigduck.baseTopic}/Motion Sensor Hall";
            actions     = [ "spara temperature i temperature.json" ];
          };
          # 🦆say⮞ calendar
          calendar      = {
            enable      = true;
            description = "Updated calendar events";
            topic       = "${zigduck.baseTopic}/calendar";
            actions = [
              { type    = "shell"; command = ''
                iso_date=$(echo "$MQTT_PAYLOAD" | jq -r '.today_date')
                formatted_date=$(date -d "$iso_date" +"%b %d")
                MQTT_PAYLOAD=$(echo "$MQTT_PAYLOAD" | jq --arg d "$formatted_date" '.today_date = $d')
                echo "$MQTT_PAYLOAD" > ${zigduck.stateDir}/calendar.json
              ''; }
            ];
          };
        };

        # 🦆 says ⮞ 4. room action automations
        room_actions = {
          hallway = { # 🦆 says ⮞ while door is open say something fun until door closes.
            door_opened = [ "skicka en notis om 🚪 DÖRR ÖPPEN! sedan medans dörren är öppen så säg tittut! tittut!" ];
            door_closed = [];
          };

          kitchen = {
            motion_not_detected = [
              {
                type = "shell";
                command = ''
                  power=$(jq -r '."Fläkt".power' /var/lib/zigduck/state.json)
                  # 🦆 says ⮞ no need 2 turn off if it'z not on
                  if (( power > 20 )); then
                    zigduck-cli --publish --topic "zigduck/Fläkt/set" --payload '{"countdown": 180}'
                  fi
                '';
              } # 🦆 says ⮞  slow go light go bye bye
              { type = "scene"; scene = "kitchenFadeOff"; }
            ];

            motion_detected = [
              # 🦆 ⮞ 1: start lights.
              # 🦆 ⮞ 2: cancel the off-countdown on fan.
              # 🦆 ⮞ 3: if my team is playin' NOW activate scene & if tv is off start the game on TV and TTS dat the game is on now
              { type = "scene"; scene = "kitchenInstant"; }
              { type = "shell";
                command = ''
                  zigduck-cli --publish --topic "zigduck/Fläkt/set" --payload '{"countdown": 0}'
                  STATE=$(jq -r '."Fläkt".state' /var/lib/zigduck/state.json)
                  if [ "$STATE" = "OFF" ]; then
                    zigduck-cli --device "Fläkt" --state on
                  fi

                  GAME=$(yo duckPUCK-games \
                    --team "IF Björklöven" \
                    --type live)

                  if [ "$GAME" != "true" ]; then
                    exit 0
                  fi

                  zigduck-cli --scene löven
                  STATE=$(yo state --device shield --state off)
                  if [ "$STATE" != "true" ]; then
                    exit 0
                  fi
                  yo tv-guide --search björklöven
                  yo say "nu börjar matchen klant"
                '';
              }
            ];
          };
        };

        # 🦆 says ⮞ 5. global actions automations
        global_actions  = {
          leak_detected = [
            # 🦆 ⮞ flash lights, notify and TTS and pling all devices with sound
            "flasha ljuset samt vänta sju sekunder samt tänd alla lampor"
            "notifiera 💧 🚨 WATER LEAK DETECTED! samt plinga klockan samt plinga boxen"
            "säg VATTEN VATTEN VATTEN VATTEN samt vänta femton sekunder sedan säg VATTEN VATTEN VATTEN!"
          ];
          smoke_detected = [
            "flasha ljuset sedan vänta sju sekunder samt tänd alla lampor"
            "notifiera 🔥 🔥 FIRE DETECTED! 🔥 🔥 samt plinga klockan samt plinga boxen"
            "säg ELD ELD ELD ELD samt vänta femton sekunder sedan säg ELD ELD ELD ELD!"
          ];
        };

        # 🦆 says ⮞ 6. dimmer actions automations
        dimmer_actions = {
          bedroom      = {
            off_hold_release   = {
              enable           = true;
              description      = "Turn off all configured light devices and turn of kitchen fan";
              extra_actions    = [];
              override_actions = [ "släck alla lampor sedan stäng av fläkten" ];
            };
          };

          kitchen = {
            on_press_release = {
              enable         = true;
              description    = "Turn on kitchen fan (+ lights)";
              extra_actions  = [ "starta fläkten" ];
              override_actions = [ ];
            };
          };

          livingroom = {
            on_press_release   = {
              enable           = true;
              description      = "Turn on kitchen fan (+ lights).";
              extra_actions    = [ "starta fläkten" ];
            };
            off_hold_release   = {
              enable           = true;
              description      = "Turn off kitchen fan. (+ all lights)";
              extra_actions    = [ "stäng av fläkten" ];
            };
          };
        };

        # 🦆 says ⮞ 7. time based automations
        time_based = {
          morning_wakeup = {
            enable       = true;
            description  = "set morning wakeup alarm (dont miss lunch)";
            conditions  = [ { type = "someone_home"; } ];
            # 🦆 says ⮞ create da alarm at 01 AM mon-fri
            schedule     = {
              start      = "01:00";
              days       = ["mon" "tue" "wed" "thu" "fri"];
            }; #  🦆  ⮞ but we set da alarm to:
            # 🦆 says ⮞ 11.30 AM (i like to sleep in)
            actions      = [ "väck mig klockan elva och trettio'" ];
          };

          cancel_weekend  = {
            enable       = true;
            description  = "No wakeup on weekends";
            schedule     = { start = "04:00"; days = ["sat" "sun"]; };
            actions      = [ "väck mig inte klockan elva och trettio'" ];
          };

          # 🦆 says ⮞ daily tv scraper
          tv_scraping   = {
            enable      = true;
            description = "Scrape TV-guide";
            # 🦆 says ⮞ 03:30 AM everyday
            schedule    = {
              start     = "03:30";
              days      = ["mon" "tue" "wed" "thu" "fri" "sat" "sun"];
            };
            # 🦆 says ⮞ scrape & save so frontend can read it (from zigduck user)
            actions  = [ "skrapa webben efter tv guiden och spara i ${zigduck.stateDir}" ];
          };

          battery_check = {
            enable      = true;
            description = "Check battery driven devices and send notification if any is really low.";
            schedule    = {
              start     = "12:30";
              days      = ["mon" "wed" "sat" ];
            }; # 🦆 says ⮞ if any battery driven device has less battery than six send a notification
            actions  = [ "om någon batteridriven enhet har mindre batteri än sex så skicka en notis om 🪫 BATTERY!!" ];
          };
        };

        # 🦆 says ⮞ 8. presence based automations
        presence_based = {};
      };


  # 🦆 ⮞ SCENES ⮜
      scenes = {
          # 🦆 says ⮞ Scene name
          "Chill Scene"         = {
              # 🦆 says ⮞ alternative wordz for da scene
              _aliases          = [ "chill" ];
              # 🦆 says ⮞ device friendly name & state
              "PC"              = { state = "ON"; brightness = 200; color = { hex = "#8A2BE2"; }; };
              "Golvet"          = { state = "ON"; brightness = 200; color = { hex = "#40E0D0"; }; };
              "Uppe"            = { state = "ON"; brightness = 200; color = { hex = "#FF69B4"; }; };
              "Spotlight kök 1" = { state = "OFF"; brightness = 200; color = { hex = "#FFD700"; }; };
              "Spotlight Kök 2" = { state = "OFF"; brightness = 200; color = { hex = "#FF8C00"; }; };
              "Taket Sovrum 1"  = { state = "ON"; brightness = 200; color = { hex = "#00CED1"; }; };
              "Taket Sovrum 2"  = { state = "ON"; brightness = 200; color = { hex = "#9932CC"; }; };
              "Bloom"           = { state = "ON"; brightness = 200; color = { hex = "#FFB6C1"; }; };
              "Sänggavel"       = { state = "ON"; brightness = 200; color = { hex = "#7FFFD4"; }; };
              "Takkrona 1"      = { state = "ON"; brightness = 200; color = { hex = "#7FFFD4"; }; };
              "Takkrona 2"      = { state = "ON"; brightness = 200; color = { hex = "#7FFFD4"; }; };
              "Takkrona 3"      = { state = "ON"; brightness = 200; color = { hex = "#7FFFD4"; }; };
              "Takkrona 4"      = { state = "ON"; brightness = 200; color = { hex = "#7FFFD4"; }; };
          };

          "Green D"             = {
              _aliases        = [ "devil" "devils" "löven" ];
              "Golvet"          = { state = "ON"; brightness = 200; color = { hex = "#00FF00"; }; };
              "Uppe"            = { state = "ON"; brightness = 200; color = { hex = "#00FF00"; }; };
              "Spotlight kök 1" = { state = "OFF"; brightness = 200; color = { hex = "#00FF00"; }; };
              "Spotlight Kök 2" = { state = "OFF"; brightness = 200; color = { hex = "#00FF00"; }; };
              "Taket Sovrum 1"  = { state = "ON"; brightness = 200; color = { hex = "#00FF00"; }; };
              "Taket Sovrum 2"  = { state = "ON"; brightness = 200; color = { hex = "#00FF00"; }; };
              "Bloom"           = { state = "ON"; brightness = 200; color = { hex = "#00FF00"; }; };
              "Sänggavel"       = { state = "ON"; brightness = 200; color = { hex = "#00FF00"; }; };
              "Takkrona 1"      = { state = "ON"; brightness = 200; color = { hex = "#00FF00"; }; };
              "Takkrona 2"      = { state = "ON"; brightness = 200; color = { hex = "#00FF00"; }; };
              "Takkrona 3"      = { state = "ON"; brightness = 200; color = { hex = "#00FF00"; }; };
              "Takkrona 4"      = { state = "ON"; brightness = 200; color = { hex = "#00FF00"; }; };
          };

          "kitchenInstant"      = {
              _aliases          = [ "instant" "direkt" ];
              "Golvet"          = { state = "ON"; brightness = 124; color = { hex = "#7852A9"; }; };
              "Kök Bänk Slinga" = { state = "ON"; brightness = 254; color = { hex = "#FFFFFF"; }; };
              "Spotlight Kök 2" = { state = "ON"; brightness = 254; color = { hex = "#FFFFFF"; }; };
              "Spotlight kök 1" = { state = "ON"; brightness = 254; color = { hex = "#FFFFFF"; }; };
              "Uppe"            = { state = "ON"; brightness = 254; color = { hex = "#FFFFFF"; }; };
          };

          "kitchenGreenInstant" = {
              "Golvet"          = { state = "ON"; brightness = 124; color = { hex = "#00FF00"; }; };
              "Kök Bänk Slinga" = { state = "ON"; brightness = 254; color = { hex = "#00FF00"; }; };
              "Spotlight Kök 2" = { state = "ON"; brightness = 254; color = { hex = "#00FF00"; }; };
              "Spotlight kök 1" = { state = "ON"; brightness = 254; color = { hex = "#00FF00"; }; };
              "Uppe"            = { state = "ON"; brightness = 254; color = { hex = "#FFFFFF"; }; };
          };

          # 🦆 says ⮞ veeeery slow turn off kitchen
          "kitchenFadeOff"      = {
              _aliases          = [ "fade" "tona" ];
              "Golvet"          = { state = "OFF"; transition = 180; };
              "Kök Bänk Slinga" = { state = "OFF"; transition = 180; };
              "PC"              = { state = "OFF"; transition = 180; };
              "Spotlight Kök 2" = { state = "OFF"; transition = 180; };
              "Spotlight kök 1" = { state = "OFF"; transition = 180; };
              "Uppe"            = { state = "OFF"; transition = 180; };
          };

          "dark"                = { # 🦆 says ⮞ eat darkness... lol YO! You're as blind as me now! HA HA!
              "Bloom"           = { state = "OFF"; transition = 13; };
              "Dörrslinga"      = { state = "OFF"; transition = 13; };
              "Golvet"          = { state = "OFF"; transition = 13; };
              "Kök Bänk Slinga" = { state = "OFF"; transition = 13; };
              "PC"              = { state = "OFF"; transition = 13; };
              "Rustning"        = { state = "OFF"; transition = 13; };
              "Spotlight Kök 2" = { state = "OFF"; transition = 13; };
              "Spotlight kök 1" = { state = "OFF"; transition = 13; };
              "Sänggavel"       = { state = "OFF"; transition = 13; };
              "Tak Hall"        = { state = "OFF"; transition = 13; };
              "Taket Sovrum 1"  = { state = "OFF"; transition = 13; };
              "Taket Sovrum 2"  = { state = "OFF"; transition = 13; };
              "Uppe"            = { state = "OFF"; transition = 13; };
              "Vägg"            = { state = "OFF"; transition = 13; };
              "WC 1"            = { state = "OFF"; transition = 13; };
              "WC 2"            = { state = "OFF"; transition = 13; };
              "Takkrona 1"      = { state = "OFF"; transition = 13; };
              "Takkrona 2"      = { state = "OFF"; transition = 13; };
              "Takkrona 3"      = { state = "OFF"; transition = 13; };
              "Takkrona 4"      = { state = "OFF"; transition = 13; };
              "TV Play Strip"   = { state = "OFF"; transition = 13; };
              "TV Play 1"       = { state = "OFF"; transition = 13; };
              "TV Play 2"       = { state = "OFF"; transition = 13; };
              "TV Play 3"       = { state = "OFF"; transition = 13; };
              "TV Play 4"       = { state = "OFF"; transition = 13; };
              "Play Top L"      = { state = "OFF"; transition = 13; };
              "Play Top R"      = { state = "OFF"; transition = 13; };
          };

          "dark-fast"           = { # 🦆 says ⮞ eat darkness... NAO!
              "Bloom"           = { state = "OFF"; };
              "Dörrslinga"      = { state = "OFF"; };
              "Golvet"          = { state = "OFF"; };
              "Kök Bänk Slinga" = { state = "OFF"; };
              "PC"              = { state = "OFF"; };
              "Rustning"        = { state = "OFF"; };
              "Spotlight Kök 2" = { state = "OFF"; };
              "Spotlight kök 1" = { state = "OFF"; };
              "Sänggavel"       = { state = "OFF"; };
              "Tak Hall"        = { state = "OFF"; };
              "Taket Sovrum 1"  = { state = "OFF"; };
              "Taket Sovrum 2"  = { state = "OFF"; };
              "Uppe"            = { state = "OFF"; };
              "Vägg"            = { state = "OFF"; };
              "WC 1"            = { state = "OFF"; };
              "WC 2"            = { state = "OFF"; };
              "Takkrona 1"      = { state = "OFF"; };
              "Takkrona 2"      = { state = "OFF"; };
              "Takkrona 3"      = { state = "OFF"; };
              "Takkrona 4"      = { state = "OFF"; };
              "TV Play Strip"   = { state = "OFF"; };
              "TV Play 1"       = { state = "OFF"; };
              "TV Play 2"       = { state = "OFF"; };
              "TV Play 3"       = { state = "OFF"; };
              "TV Play 4"       = { state = "OFF"; };
              "Play Top L"      = { state = "OFF"; };
              "Play Top R"      = { state = "OFF"; };
          };

          "max"                 = { # 🦆 says ⮞ let there be light
              _aliases          = [ "maxa" ];
              "Bloom"           = { state = "ON"; brightness = 254; color = { hex = "#FFFFFF"; }; };
              "Dörrslinga"      = { state = "ON"; brightness = 254; color = { hex = "#FFFFFF"; }; };
              "Golvet"          = { state = "ON"; brightness = 124; color = { hex = "#7852A9"; }; };
              "Kök Bänk Slinga" = { state = "ON"; brightness = 254; color = { hex = "#FFFFFF"; }; };
              "PC"              = { state = "ON"; brightness = 254; color = { hex = "#FFFFFF"; }; };
              "Rustning"        = { state = "ON"; brightness = 254; color = { hex = "#FFFFFF"; }; };
              "Spotlight Kök 2" = { state = "ON"; brightness = 254; color = { hex = "#FFFFFF"; }; };
              "Spotlight kök 1" = { state = "ON"; brightness = 254; color = { hex = "#FFFFFF"; }; };
              "Sänggavel"       = { state = "ON"; brightness = 254; color = { hex = "#FFFFFF"; }; };
              "Tak Hall"        = { state = "ON"; brightness = 254; color = { hex = "#FFFFFF"; }; };
              "Taket Sovrum 1"  = { state = "ON"; brightness = 254; color = { hex = "#FFFFFF"; }; };
              "Taket Sovrum 2"  = { state = "ON"; brightness = 254; color = { hex = "#FFFFFF"; }; };
              "Uppe"            = { state = "ON"; brightness = 254; color = { hex = "#FFFFFF"; }; };
              "Vägg"            = { state = "ON"; brightness = 1; }; # 🦆 says ⮞ 1% bright enuff on dis qwackit...
              "WC 1"            = { state = "ON"; brightness = 254; color = { hex = "#FFFFFF"; }; };
              "WC 2"            = { state = "ON"; brightness = 254; color = { hex = "#FFFFFF"; }; };
              "Takkrona 1"      = { state = "ON"; brightness = 254; color = { hex = "#FFFFFF"; }; };
              "Takkrona 2"      = { state = "ON"; brightness = 254; color = { hex = "#FFFFFF"; }; };
              "Takkrona 3"      = { state = "ON"; brightness = 254; color = { hex = "#FFFFFF"; }; };
              "Takkrona 4"      = { state = "ON"; brightness = 254; color = { hex = "#FFFFFF"; }; };
              "TV Play Strip"   = { state = "ON"; brightness = 254; color = { xy = [ 0.3127 0.3290 ]; }; };
              "TV Play 1"       = { state = "ON"; brightness = 254; color = { xy = [ 0.3127 0.3290 ]; }; };
              "TV Play 2"       = { state = "ON"; brightness = 254; color = { xy = [ 0.3127 0.3290 ]; }; };
              "TV Play 3"       = { state = "ON"; brightness = 254; color = { xy = [ 0.3127 0.3290 ]; }; };
              "TV Play 4"       = { state = "ON"; brightness = 254; color = { xy = [ 0.3127 0.3290 ]; }; };
              "Play Top L"      = { state = "ON"; brightness = 254; color = { xy = [ 0.3127 0.3290 ]; }; };
              "Play Top R"      = { state = "ON"; brightness = 254; color = { xy = [ 0.3127 0.3290 ]; }; };
          };

          "Living Cealing 1"    = { # 🦆 says ⮞ makin' living scene dat eazy ?!
              _aliases        = [ "ett" ];
              "Takkrona 1"      = { state = "ON"; brightness = 240; transition = 12; color = { hex = "#FF1744"; }; };
              "Takkrona 2"      = { state = "ON"; brightness = 220; transition = 17; color = { hex = "#FFEA00"; }; };
              "Takkrona 3"      = { state = "ON"; brightness = 200; transition = 22; color = { hex = "#00E676"; }; };
              "Takkrona 4"      = { state = "ON"; brightness = 180; transition = 27; color = { hex = "#2979FF"; }; };
          };
          "Living Cealing 2"    = { # 🦆⮞call "Living Cealing 1", sleep 15, "Living Cealing 2", sleep 15. "Living Cealing 3"
              _aliases        = [ "två" ];
              "Takkrona 1"      = { state = "ON"; brightness = 182; transition = 9; color = { hex = "#2979FF"; }; };
              "Takkrona 2"      = { state = "ON"; brightness = 200; transition = 11; color = { hex = "#00E676"; }; };
              "Takkrona 3"      = { state = "ON"; brightness = 220; transition = 18; color = { hex = "#FFEA00"; }; };
              "Takkrona 4"      = { state = "ON"; brightness = 240; transition = 26; color = { hex = "#FF1744"; }; };
          };
          "Living Cealing 3"    = {
              _aliases        = [ "tre" ];
              "Takkrona 1"      = { state = "ON"; brightness = 200; transition =  8; color = { hex = "#B71C1C"; }; };
              "Takkrona 2"      = { state = "ON"; brightness = 220; transition = 14; color = { hex = "#1B5E20"; }; };
              "Takkrona 3"      = { state = "ON"; brightness = 240; transition = 20; color = { hex = "#0D47A1"; }; };
              "Takkrona 4"      = { state = "ON"; brightness = 200; transition = 26; color = { hex = "#4A148C"; }; };
          };

          "Rainforest"          = {
              "Bloom"           = { state = "ON"; brightness = 254; color = { hex = "#FF1744"; }; };
              "Dörrslinga"      = { state = "ON"; brightness = 180; color = { hex = "#2E7D32"; }; };
              "Golvet"          = { state = "ON"; brightness = 124; color = { hex = "#1B5E20"; }; };
              "PC"              = { state = "ON"; brightness = 220; color = { hex = "#00ACC1"; }; };
              "Rustning"        = { state = "ON"; brightness = 254; color = { hex = "#FF6D00"; }; };
              "Sänggavel"       = { state = "ON"; brightness = 254; color = { hex = "#FF4081"; }; };
              "Taket Sovrum 1"  = { state = "ON"; brightness = 160; color = { hex = "#2E7D32"; }; };
              "Taket Sovrum 2"  = { state = "ON"; brightness = 120; color = { hex = "#1B5E20"; }; };
              "Uppe"            = { state = "ON"; brightness = 254; color = { hex = "#FFD54F"; }; };
              "Takkrona 1"      = { state = "ON"; brightness = 220; color = { hex = "#81C784"; }; };
              "Takkrona 2"      = { state = "ON"; brightness = 200; color = { hex = "#66BB6A"; }; };
              "Takkrona 3"      = { state = "ON"; brightness = 180; color = { hex = "#43A047"; }; };
              "Takkrona 4"      = { state = "ON"; brightness = 160; color = { hex = "#2E7D32"; }; };
          };

          "Galaxy"              = {
              "Bloom"           = { state = "ON"; brightness = 254; color = { hex = "#FFD54F"; }; };
              "Dörrslinga"      = { state = "ON"; brightness = 140; color = { hex = "#4A148C"; }; };
              "Golvet"          = { state = "ON"; brightness = 124; color = { hex = "#12002B"; }; };
              "PC"              = { state = "ON"; brightness = 200; color = { hex = "#7B1FA2"; }; };
              "Rustning"        = { state = "ON"; brightness = 120; color = { hex = "#0D47A1"; }; };
              "Sänggavel"       = { state = "ON"; brightness = 220; color = { hex = "#FF80AB"; }; };
              "Taket Sovrum 1"  = { state = "ON"; brightness = 120; color = { hex = "#4A148C"; }; };
              "Taket Sovrum 2"  = { state = "ON"; brightness = 100; color = { hex = "#311B92"; }; };
              "Uppe"            = { state = "ON"; brightness = 254; color = { hex = "#E1BEE7"; }; };
              "Takkrona 1"      = { state = "ON"; brightness = 200; color = { hex = "#7B1FA2"; }; };
              "Takkrona 2"      = { state = "ON"; brightness = 180; color = { hex = "#6A1B9A"; }; };
              "Takkrona 3"      = { state = "ON"; brightness = 160; color = { hex = "#4A148C"; }; };
              "Takkrona 4"      = { state = "ON"; brightness = 140; color = { hex = "#311B92"; }; };
          };

          "Festival"            = {
              "Bloom"           = { state = "ON"; brightness = 254; color = { hex = "#FF1744"; }; };
              "Dörrslinga"      = { state = "ON"; brightness = 254; color = { hex = "#FF9100"; }; };
              "Golvet"          = { state = "ON"; brightness = 124; color = { hex = "#FFEA00"; }; };
              "PC"              = { state = "ON"; brightness = 254; color = { hex = "#00E676"; }; };
              "Rustning"        = { state = "ON"; brightness = 254; color = { hex = "#00E5FF"; }; };
              "Sänggavel"       = { state = "ON"; brightness = 254; color = { hex = "#D500F9"; }; };
              "Taket Sovrum 1"  = { state = "ON"; brightness = 220; color = { hex = "#FF1744"; }; };
              "Taket Sovrum 2"  = { state = "ON"; brightness = 220; color = { hex = "#FF9100"; }; };
              "Uppe"            = { state = "ON"; brightness = 254; color = { hex = "#FFEA00"; }; };
              "Takkrona 1"      = { state = "ON"; brightness = 254; color = { hex = "#651FFF"; }; };
              "Takkrona 2"      = { state = "ON"; brightness = 254; color = { hex = "#D500F9"; }; };
              "Takkrona 3"      = { state = "ON"; brightness = 254; color = { hex = "#F50057"; }; };
              "Takkrona 4"      = { state = "ON"; brightness = 254; color = { hex = "#FF1744"; }; };
          };

          "Sunset"              = {
              "Bloom"           = { state = "ON"; brightness = 254; color = { hex = "#FF3D00"; }; };
              "Dörrslinga"      = { state = "ON"; brightness = 200; color = { hex = "#FF6E40"; }; };
              "Golvet"          = { state = "ON"; brightness = 124; color = { hex = "#4E342E"; }; };
              "PC"              = { state = "ON"; brightness = 240; color = { hex = "#FFAB40"; }; };
              "Rustning"        = { state = "ON"; brightness = 254; color = { hex = "#FFC107"; }; };
              "Sänggavel"       = { state = "ON"; brightness = 254; color = { hex = "#FF4081"; }; };
              "Taket Sovrum 1"  = { state = "ON"; brightness = 160; color = { hex = "#7E57C2"; }; };
              "Taket Sovrum 2"  = { state = "ON"; brightness = 120; color = { hex = "#3F51B5"; }; };
              "Uppe"            = { state = "ON"; brightness = 254; color = { hex = "#FFD180"; }; };
              "Takkrona 1"      = { state = "ON"; brightness = 240; color = { hex = "#FF8A80"; }; };
              "Takkrona 2"      = { state = "ON"; brightness = 220; color = { hex = "#FF80AB"; }; };
              "Takkrona 3"      = { state = "ON"; brightness = 200; color = { hex = "#CE93D8"; }; };
              "Takkrona 4"      = { state = "ON"; brightness = 180; color = { hex = "#9FA8DA"; }; };
          };

          "Underwater"          = {
              "Bloom"           = { state = "ON"; brightness = 254; color = { hex = "#FF6E40"; }; };
              "Dörrslinga"      = { state = "ON"; brightness = 160; color = { hex = "#006064"; }; };
              "Golvet"          = { state = "ON"; brightness = 124; color = { hex = "#002F4A"; }; };
              "PC"              = { state = "ON"; brightness = 220; color = { hex = "#0091EA"; }; };
              "Rustning"        = { state = "ON"; brightness = 254; color = { hex = "#18FFFF"; }; };
              "Sänggavel"       = { state = "ON"; brightness = 240; color = { hex = "#64FFDA"; }; };
              "Taket Sovrum 1"  = { state = "ON"; brightness = 140; color = { hex = "#01579B"; }; };
              "Taket Sovrum 2"  = { state = "ON"; brightness = 110; color = { hex = "#003366"; }; };
              "Uppe"            = { state = "ON"; brightness = 254; color = { hex = "#84FFFF"; }; };
              "Takkrona 1"      = { state = "ON"; brightness = 220; color = { hex = "#00ACC1"; }; };
              "Takkrona 2"      = { state = "ON"; brightness = 200; color = { hex = "#00838F"; }; };
              "Takkrona 3"      = { state = "ON"; brightness = 180; color = { hex = "#00695C"; }; };
              "Takkrona 4"      = { state = "ON"; brightness = 160; color = { hex = "#26A69A"; }; };
          };

          "tv-area1"          = {
              _aliases        = [ "tv1" "tv area 1" "tv area ett" ];
              "TV Play Strip" = { state = "ON"; brightness = 254; hue = 49460; sat = 242; color = { xy = [ 0.6321 0.2678 ]; }; transition = 15; };
              "TV Play 1"     = { state = "ON"; brightness = 254; hue = 49460; sat = 242; color = { xy = [ 0.1491 0.3012 ]; }; transition = 15; };
              "TV Play 2"     = { state = "ON"; brightness = 254; hue = 49460; sat = 242; color = { xy = [ 0.2654 0.6680 ]; }; transition = 15; };
              "TV Play 3"     = { state = "ON"; brightness = 254; hue = 49460; sat = 242; color = { xy = [ 0.4995 0.4697 ]; }; transition = 15; };
              "TV Play 4"     = { state = "ON"; brightness = 254; hue = 49460; sat = 242; color = { xy = [ 0.2293 0.0945 ]; }; transition = 15; };
              "Play Top L"    = { state = "ON"; brightness = 254; hue = 49460; sat = 242; color = { xy = [ 0.6187 0.3687 ]; }; transition = 15; };
              "Play Top R"    = { state = "ON"; brightness = 254; hue = 49460; sat = 242; color = { xy = [ 0.1611 0.5294 ]; }; transition = 15; };
          };

          "tv-area2"          = {
              _aliases        = [ "tv2" "tv area 2" "tv area två" ];
              "TV Play Strip" = { state = "ON"; brightness = 254; hue = 56100; sat = 250; color = { xy = [ 0.3824 0.1600 ]; }; transition = 15; };
              "TV Play 1"     = { state = "ON"; brightness = 240; hue = 56100; sat = 250; color = { xy = [ 0.1682 0.0410 ]; }; transition = 15; };
              "TV Play 2"     = { state = "ON"; brightness = 240; hue = 56100; sat = 250; color = { xy = [ 0.1532 0.0475 ]; }; transition = 15; };
              "TV Play 3"     = { state = "ON"; brightness = 240; hue = 56100; sat = 250; color = { xy = [ 0.2746 0.1320 ]; }; transition = 15; };
              "TV Play 4"     = { state = "ON"; brightness = 240; hue = 56100; sat = 250; color = { xy = [ 0.4088 0.5170 ]; }; transition = 15; };
              "Play Top L"    = { state = "ON"; brightness = 254; hue = 56100; sat = 250; color = { xy = [ 0.2255 0.3299 ]; }; transition = 15; };
              "Play Top R"    = { state = "ON"; brightness = 254; hue = 56100; sat = 250; color = { xy = [ 0.1670 0.3520 ]; }; transition = 15; };
          };

          "tv-area3"          = {
              _aliases        = [ "tv3" "tv area 3" "tv area tre" ];
              "TV Play Strip" = { state = "ON"; brightness = 254; color = { xy = [ 0.7006 0.2993 ]; }; transition =  2; };
              "TV Play 1"     = { state = "ON"; brightness = 210; color = { xy = [ 0.5530 0.4100 ]; }; transition =  4; };
              "TV Play 2"     = { state = "ON"; brightness = 254; color = { xy = [ 0.4432 0.5151 ]; }; transition =  6; };
              "TV Play 3"     = { state = "ON"; brightness = 200; color = { xy = [ 0.1700 0.7000 ]; }; transition =  8; };
              "TV Play 4"     = { state = "ON"; brightness = 254; color = { xy = [ 0.1700 0.3400 ]; }; transition = 10; };
              "Play Top L"    = { state = "ON"; brightness = 220; color = { xy = [ 0.1350 0.0400 ]; }; transition = 12; };
              "Play Top R"    = { state = "ON"; brightness = 254; color = { xy = [ 0.2654 0.1080 ]; }; transition = 14; };
          };
        };
    };

    # 🦆 ⮞ TV ⮜
    # 🦆says⮞ configure TV devices with: room, ip, apps & channel information
    tv       = {
      privateKeyFile = config.sops.secrets.adb.path;
      publicKey      = "QAAAACEJNfsfRV4PQ9Ah87MbTVbMkbXC6CAMDOR+0K6mIpv/4TSzYMkc2qit3Kryc55IVOjwR3fJRjj/uL549gZ7nEemWtcd3AsYQBp0iIEor8nu1L/V6jfsTY6Xe/pl06xoroy6OwZRWuDbZ4wD2xQRRQjfPd+JtYnMAWneM6r1V15uR67w4ITvjk3ckyfgNeLZMUwahMRjC3wSjaU9sAdKNmg8yPd8uHZ+mK6mstxJFAGEpnnm1lE7Z2r0DF6h6MKY1++dwhU+WM5BRDNiBg+D4i6fDW4+Z1I9ENuFnjT17zAxZXch04SNlG3O94BANYP7jmKp60OvtDL6msfphntuIUzMCkndF9De0Kv4lJdQxe1d+wf+AFpmtd/xtrk45YdMV+eWCJf2OkidaHmSj4ffkAobpun0VrkZN2Z1JymmdsvUbyMjAsby3Zun0xr3EocUS8Jy5TcsK/dcpD6CB5dqzlHhsHSAWt2TDwPzZYXgV1xc+q+PqM09OVN1xActJu75UMkg5b84U15hwQvYdwB8UaopMWWk6p064c7gxYSfH7fSxwkW2Jy1CElgJa55Pp4SZG9b/3B+VcNL1WSf6v/lvJqPbrRvBqvS0+e9wcFMNZtQKTX3n5X0wW1/czZPCQX+hmM8Uu1qrtaz4rKViIEGf4YR0/9eUGYQVfuAxAh8ZmsroJlnAAEAAQA= pungkula@desktop";

      # 🦆 says ⮞ Bedroom
      shield = {
        enable       = true;
        isDefault    = false;
        room         = "bedroom";
        ip           = devices.shield.ip;
        apps = {
          telenor    = "se.telenor.stream/.MainActivity";
          tv4        = "se.tv4.tv4playtab/se.tv4.tv4play.ui.mobile.main.BottomNavigationActivity";
        };

        # 🦆 says ⮞ EPG scraper/builder (can be overridden per-channel too)
        scraper      = {
          row_xpath                = ''//table[@id="channel-schedule"]//tr'';
          time_xpath               = ".//time";
          time_attr                = "datetime";
          title_xpath              = ''.//a[contains(@class, "program-title")]'';
          desc_xpath               = ".//p";
          time_formats             = [ "%H:%M" "%H.%M" ];
          time_strip_pattern       = ''[^\d:\.]'';
          default_duration_minutes = 30;
          timezone_offset_hours    = timezone_offset_hours;
          pm_heuristic_after_hour  = null;
        };

        # 🦆 says ⮞ channels on diz TV!
        channels       = {
          "1"          = {
            name       = "SVT1";
            id         = 1; # 🦆 says ⮞ adb channel ID
            # 🦆 says ⮞ OR
            # stream_url = "https://url.com/";
            # 🦆 ⮞ commandz to start this channel!
            cmd        = "open_telenor && wait 5 && start_channel_1";
            # 🦆 says ⮞ automagi generated tv-guide web & EPG
            icon       = ./themes/icons/tv/1.png;
            scrape_url = "https://tv-tabla.se/tabla/svt1/";
            # 🦆 says ⮞ tv-scraper PER-CHANNEL overrides
            # scraper  = {};
          };
          "2"          = {
            id         = 2;
            name       = "SVT2";
            cmd        = "open_telenor && wait 5 && start_channel_2";
            icon       = ./themes/icons/tv/2.png;
            scrape_url = "https://tv-tabla.se/tabla/svt2/";
          };
          "3"          = {
            id         = 3;
            name       = "Kanal 3";
            cmd        = "open_telenor && wait 5 && start_channel_3";
            icon       = ./themes/icons/tv/3.png;
            scrape_url = "https://tv-tabla.se/tabla/tv3/";
          };
          "4"          = {
            id         = 4;
            name       = "TV4";
            cmd        = "open_telenor && wait 5 && start_channel_4";
            icon       = ./themes/icons/tv/4.png;
            scrape_url = "https://tv-tabla.se/tabla/tv4/";
          };
          "5"          = {
            id         = 5;
            name       = "Kanal 5";
            cmd        = "open_telenor && wait 5 && start_channel_5";
            icon       = ./themes/icons/tv/5.png;
            scrape_url = "https://tv-tabla.se/tabla/kanal_5/";
          };
          "6"          = {
            id         = 6;
            name       = "Kanal 6";
            cmd        = "open_telenor && wait 5 && start_channel_6";
            icon       = ./themes/icons/tv/6.png;
            scrape_url = "https://tv-tabla.se/tabla/tv6/";
          };
          "7"          = {
            id         = 7;
            name       = "Sjuan";
            cmd        = "open_telenor && wait 5 && start_channel_7";
            icon       = ./themes/icons/tv/7.png;
            scrape_url = "https://tv-tabla.se/tabla/sjuan/";
          };
          "8"          = {
            id         = 8;
            name       = "TV8";
            icon       = ./themes/icons/tv/8.png;
            scrape_url = "https://tv-tabla.se/tabla/tv8/";
          };
          "9"          = {
            id         = 9;
            name       = "Kanal 9";
            icon       = ./themes/icons/tv/9.png;
            scrape_url = "https://tv-tabla.se/tabla/kanal_9/";
          };
          "10"         = {
            id         = 10;
            name       = "Kanal 10";
            icon       = ./themes/icons/tv/10.png;
            scrape_url = "https://tv-tabla.se/tabla/tv10/";
          };
          "11"         = {
            id         = 11;
            name       = "Kanal 11";
            icon       = ./themes/icons/tv/11.png;
            scrape_url = "https://tv-tabla.se/tabla/tv11/";
          };
          "12"         = {
            id         = 12;
            name       = "Kanal 12";
            icon       = ./themes/icons/tv/12.png;
            scrape_url = "https://tv-tabla.se/tabla/tv12/";
          };
          "13"         = {
            id         = 13;
            name       = "TV4 Hockey";
            icon       = ./themes/icons/tv/13.png;
            cmd        = "open_tv4 && nav_select && nav_left && nav_down && nav_down && nav_down && nav_select && wait 3 && nav_down && nav_down && nav_down && nav_down && nav_down && nav_select";
            scrape_url = "https://tv-tabla.se/tabla/tv4_hockey/";
          };
          "14"         = {
            id         = 14;
            name       = "TV4 Sport Live 1";
            icon       = ./themes/icons/tv/14.png;
            cmd        = "open_tv4 && nav_left && nav_down && nav_down && nav_down && nav_select && wait 3 && nav_down && nav_down && nav_down && nav_down && nav_down && nav_right && nav_right && nav_select";
            scrape_url = "https://tv-tabla.se/tabla/tv4_sport_live_1/";
          };
          "15"         = {
            id         = 15;
            name       = "TV4 Sport Live 2";
            icon       = ./themes/icons/tv/15.png;
            cmd        = "open_tv4 && nav_select && nav_left && nav_down && nav_down && nav_down && nav_select && wait 3 && nav_down && nav_down && nav_down && nav_down && nav_down && nav_down && nav_select";
            scrape_url = "https://tv-tabla.se/tabla/tv4_sport_live_2/";
          };
          "16"         = {
            id         = 16;
            name       = "TV4 Sport Live 3";
            icon       = ./themes/icons/tv/16.png;
            cmd        = "open_tv4 && nav_down && nav_right && nav_right && nav_center";
            scrape_url = "https://tv-tabla.se/tabla/tv4_sport_live_3/";
          };
          "17"         = {
            id         = 17;
            name       = "TV4 Sport Live 4";
            icon       = ./themes/icons/tv/17.png;
            cmd        = "open_tv4 && nav_left && nav_down && nav_down && nav_down && nav_select && wait 3 && nav_down && nav_down && nav_down && nav_down && nav_down && nav_down && nav_right && nav_right && nav_select";
            scrape_url = "https://tv-tabla.se/tabla/tv4_sport_live_4/";
          };
        };
      };

      arris = {
        enable       = true;
        isDefault    = true;
        aliases      = [ "tv" "tvn" "teven" ];
        room         = "tv-area";
        ip           = devices.arris.ip;
        apps = {
          telenor    = "se.telenor.stream/.MainActivity";
          tv4        = "se.tv4.tv4playtab/se.tv4.tv4play.ui.mobile.main.BottomNavigationActivity";
        };

        # 🦆 says ⮞ EPG scraper/builder (can be overridden per-channel too)
        scraper      = {
          row_xpath                = ''//table[@id="channel-schedule"]//tr'';
          time_xpath               = ".//time";
          time_attr                = "datetime";
          title_xpath              = ''.//a[contains(@class, "program-title")]'';
          desc_xpath               = ".//p";
          time_formats             = [ "%H:%M" "%H.%M" ];
          time_strip_pattern       = ''[^\d:\.]'';
          default_duration_minutes = 30;
          timezone_offset_hours    = timezone_offset_hours;
          pm_heuristic_after_hour  = null;
        };

        # 🦆 says ⮞ channels on diz TV!
        channels       = {
          "1"          = {
            name       = "SVT1";
            id         = 1; # 🦆 says ⮞ adb channel ID
            # 🦆 says ⮞ OR
            # stream_url = "https://url.com/";
            # 🦆 ⮞ commandz to start this channel!
            cmd        = "open_telenor && wait 5 && start_channel_1";
            # 🦆 says ⮞ automagi generated tv-guide web & EPG
            icon       = ./themes/icons/tv/1.png;
            scrape_url = "https://tv-tabla.se/tabla/svt1/";
            # 🦆 says ⮞ tv-scraper PER-CHANNEL overrides
            # scraper  = {};
          };
          "2"          = {
            id         = 2;
            name       = "SVT2";
            cmd        = "open_telenor && wait 5 && start_channel_2";
            icon       = ./themes/icons/tv/2.png;
            scrape_url = "https://tv-tabla.se/tabla/svt2/";
          };
          "3"          = {
            id         = 3;
            name       = "Kanal 3";
            cmd        = "open_telenor && wait 5 && start_channel_3";
            icon       = ./themes/icons/tv/3.png;
            scrape_url = "https://tv-tabla.se/tabla/tv3/";
          };
          "4"          = {
            id         = 4;
            name       = "TV4";
            cmd        = "open_telenor && wait 5 && start_channel_4";
            icon       = ./themes/icons/tv/4.png;
            scrape_url = "https://tv-tabla.se/tabla/tv4/";
          };
          "5"          = {
            id         = 5;
            name       = "Kanal 5";
            cmd        = "open_telenor && wait 5 && start_channel_5";
            icon       = ./themes/icons/tv/5.png;
            scrape_url = "https://tv-tabla.se/tabla/kanal_5/";
          };
          "6"          = {
            id         = 6;
            name       = "Kanal 6";
            cmd        = "open_telenor && wait 5 && start_channel_6";
            icon       = ./themes/icons/tv/6.png;
            scrape_url = "https://tv-tabla.se/tabla/tv6/";
          };
          "7"          = {
            id         = 7;
            name       = "Sjuan";
            cmd        = "open_telenor && wait 5 && start_channel_7";
            icon       = ./themes/icons/tv/7.png;
            scrape_url = "https://tv-tabla.se/tabla/sjuan/";
          };
          "8"          = {
            id         = 8;
            name       = "TV8";
            icon       = ./themes/icons/tv/8.png;
            scrape_url = "https://tv-tabla.se/tabla/tv8/";
          };
          "9"          = {
            id         = 9;
            name       = "Kanal 9";
            icon       = ./themes/icons/tv/9.png;
            scrape_url = "https://tv-tabla.se/tabla/kanal_9/";
          };
          "10"         = {
            id         = 10;
            name       = "Kanal 10";
            icon       = ./themes/icons/tv/10.png;
            scrape_url = "https://tv-tabla.se/tabla/tv10/";
          };
          "11"         = {
            id         = 11;
            name       = "Kanal 11";
            icon       = ./themes/icons/tv/11.png;
            scrape_url = "https://tv-tabla.se/tabla/tv11/";
          };
          "12"         = {
            id         = 12;
            name       = "Kanal 12";
            icon       = ./themes/icons/tv/12.png;
            scrape_url = "https://tv-tabla.se/tabla/tv12/";
          };
          "13"         = {
            id         = 13;
            name       = "TV4 Hockey";
            icon       = ./themes/icons/tv/13.png;
            cmd        = "open_tv4 && nav_select && nav_left && nav_down && nav_down && nav_down && nav_select && wait 3 && nav_down && nav_down && nav_down && nav_down && nav_down && nav_select";
            scrape_url = "https://tv-tabla.se/tabla/tv4_hockey/";
          };
          "14"         = {
            id         = 14;
            name       = "TV4 Sport Live 1";
            icon       = ./themes/icons/tv/14.png;
            cmd        = "open_tv4 && nav_left && nav_down && nav_down && nav_down && nav_select && wait 3 && nav_down && nav_down && nav_down && nav_down && nav_down && nav_right && nav_right && nav_select";
            scrape_url = "https://tv-tabla.se/tabla/tv4_sport_live_1/";
          };
          "15"         = {
            id         = 15;
            name       = "TV4 Sport Live 2";
            icon       = ./themes/icons/tv/15.png;
            cmd        = "open_tv4 && nav_select && nav_left && nav_down && nav_down && nav_down && nav_select && wait 3 && nav_down && nav_down && nav_down && nav_down && nav_down && nav_down && nav_select";
            scrape_url = "https://tv-tabla.se/tabla/tv4_sport_live_2/";
          };
          "16"         = {
            id         = 16;
            name       = "TV4 Sport Live 3";
            icon       = ./themes/icons/tv/16.png;
            cmd        = "open_tv4 && nav_down && nav_right && nav_right && nav_center";
            scrape_url = "https://tv-tabla.se/tabla/tv4_sport_live_3/";
          };
          "17"         = {
            id         = 17;
            name       = "TV4 Sport Live 4";
            icon       = ./themes/icons/tv/17.png;
            cmd        = "open_tv4 && nav_left && nav_down && nav_down && nav_down && nav_select && wait 3 && nav_down && nav_down && nav_down && nav_down && nav_down && nav_down && nav_right && nav_right && nav_select";
            scrape_url = "https://tv-tabla.se/tabla/tv4_sport_live_4/";
          };
        };
      };
    };


# 🦆 says ⮞ DASHBOARD CONFIOGURATION
    https.dashboard.urlFile = config.sops.secrets.dashboard.path;

    dashboard   = {
      # 🦆 says ⮞  home page information cards
      statusCards          = {
        calendar           = {
          enable           = true;
          title            = "𝑪𝑨𝑳𝑬𝑵𝑫𝑨𝑹";
          group            = "1";
          icon             = "fas fa-calendar";
          color            = "#ff0000";
          theme            = "glass";
          filePath         = "${zigduck.stateDir}/calendar.json";
          jsonField        = "today_date";
          format           = "{value}";
          detailsJsonField = "today_events";
          detailsFormat    = "{value}";
          chart            = false;
        };

        # 🦆 says ⮞ Monero USD price ticker
        xmr                = {
          enable           = true;
          title            = "𝑿𝑴𝑹";
          group            = "tickers";
          icon             = "fab fa-monero";
          color            = "#a78bfa";
          theme            = "colorful";
          filePath         = "${zigduck.stateDir}/xmr.json";
          jsonField        = "current_price";
          format           = "{value}";
          detailsJsonField = "7d_change";
          detailsFormat    = "7d: {value}%";
          chart            = true;
          historyField     = "history";
        };

        # 🦆 says ⮞ Bitcoin USD price ticker
        btc                = {
          enable           = true;
          title            = "𝑩𝑻𝑪";
          group            = "tickers";
          icon             = "fab fa-bitcoin";
          color            = "#ff6600";
          filePath         = "${zigduck.stateDir}/btc.json";
          jsonField        = "current_price";
          format           = "{value}";
          detailsJsonField = "7d_change";
          detailsFormat    = "7d: {value}%";
          chart            = true;
          historyField     = "history";
        };

        # 🦆 says ⮞ kWh/price chart card
        energyPrice    = {
          enable       = true;
          title        = "𝑷𝑹𝑰𝑪𝑬";
          group        = "energy";
          icon         = "fas fa-bolt";
          color        = "#ffff00";
          filePath     = "${zigduck.stateDir}/energy_price.json";
          jsonField    = "current_price";
          format       = "{value} SEK/kWh";
          chart        = true;
          historyField = "history";
        };

        # 🦆 says ⮞ energy usage card
        energyUsage    = {
          enable       = true;
          title        = "USAGE";
          group        = "energy";
          icon         = "fas fa-bolt";
          color        = "#ffff00";
          filePath     = "${zigduck.stateDir}/energy_usage.json";
          jsonField    = "monthly_usage";
          format       = "{value} kWh";
          chart        = true;
          historyField = "history";
        };

        # 🦆 says ⮞ show indoor temperature
        temperature     = {
          enable        = true;
          title         = "TEMPERATURE C";
          group         = "sensors";
          icon          = "fas fa-thermometer-half";
          color         = "#e74c3c";
          theme         = "glass";
          filePath      = "${zigduck.stateDir}/temperature.json";
          jsonField     = "temperature";
          format        = "{value} °C";
          detailsFormat = "Temperature in Hallway";
          chart         = true;
          historyField  = "history";
        };
      };
    };
  };


      # 🦆 says ⮞ DASHBOARD PAGES (extra tabs)
#      pages  = {
        # 🦆says⮞ ChatBot (no LLM) - Less thinkin', more doin'!
#        "5"     = {
#          icon  = "fas fa-comments";
#          title = "chat";
#          css   = css.chat;
          # 🦆 says ⮞ symlink TTS audio to frontend webserver
#          files = { tts = "${zigduck.stateDir}/tts"; };
#          code  = pages.chat;
#        };

  systemd.tmpfiles.rules = lib.mkIf (lib.elem "zigduck" config.this.host.modules.services) [
    "d  ${zigduck.stateDir}/.config/yo             0700 zigduck zigduck - -"
    "C  ${zigduck.stateDir}/.config/yo/clients.json 0600 zigduck zigduck - ${yoClientsJson}"
  ];

  users.users.zigduck = { extraGroups = [ "zigbee2mqtt" ]; };

  # 🦆 says ⮞ hush little duckie don't say a word....
  sops = {
    secrets =  {
      api = {
        sopsFile = ./../secrets/api.yaml;
        owner    = "zigduck";
        group    = "zigduck";
        mode     = "0440"; # Read-only for owner and group
      };
      hueBridgeAPI = {
        sopsFile   = ./../secrets/hueBridgeAPI.yaml;
        owner      = "zigduck";
        group      = "zigduck";
        mode       = "0440"; # Read-only for owner and group
      };
      hueSyncAPI = {
        sopsFile = ./../secrets/hueSyncAPI.yaml;
        owner    = "zigduck";
        group    = "zigduck";
        mode     = "0440"; # Read-only for owner and group
      };
      mosquitto  = { # 🦆 says ⮞ quack, stupid!
        sopsFile = ./../secrets/mosquitto.yaml;
        owner    = config.this.user.me.name;
        group    = config.this.user.me.name;
        mode     = "0444"; # 🦆 says ⮞ Read-only for owner and group
      }; # 🦆 says ⮞ Z2MQTT encryption key - if changed needs re-pairing devices
      z2m_network_key = {
        sopsFile      = ./../secrets/z2m_network_key.yaml;
        owner         = "zigbee2mqtt";
        group         = "zigbee2mqtt";
        mode          = "0440"; # 🦆 says ⮞ Read-only for owner and group
      };
      webserver  = { # 🦆 says ⮞ https required
        sopsFile = ./../secrets/webserver.yaml;
        owner    = config.this.user.me.name;
        group    = "zigduck";
        mode     = "0440";
      };
      dashboard  = { # 🦆 says ⮞ i likez TLS
        sopsFile = ./../secrets/dashboard.yaml;
        owner    = config.this.user.me.name;
        group    = "zigduck";
        mode     = "0440";
      }; # 🦆 says ⮞ required for youtube
      youtube_api_key = {
        sopsFile = ./../secrets/youtube.yaml;
        owner    = config.this.user.me.name;
        group    = "zigduck";
        mode     = "0440";
      };
      adb = {
        sopsFile = ./../secrets/adb.yaml;
        owner = config.this.user.me.name;
        group = "zigduck";
        mode = "0440";
      };
      z2m_mosquitto = {
        sopsFile = ./../secrets/z2m_mosquitto.yaml;
        owner    = "zigbee2mqtt";
        group    = "zigbee2mqtt";
        mode     = "0440"; # 🦆 says ⮞ Read-only for owner and group
      };
    };
  # 🦆 says ⮞ BYEEEEEEEEE
  };}
```

<!-- SMARTHOME_END -->

</details>


<details><summary><strong>
I like my flakes tiny & ny modules dynamically loaded,
</strong></summary>

<!-- FLAKE_START -->
```nix
# dotfiles/flake.nix ⮞ https://github.com/quackhack-mcblindy/dotfiles
# » ★ QuackHack-McBLindy.com ★ «
{
    description = "❄️🦆 ⮞ QuackHack-McBLindy's NixOS flake";
    inputs = {
        nixpkgs.url                     = "github:nixos/nixpkgs/nixos-unstable";
        sops-nix.url                    = "github:Mic92/sops-nix";
        sops-nix.inputs.nixpkgs.follows = "nixpkgs";
        hyprscreenshot.url   = "github:hyprwm/hyprscreenshot";
        ducktrace-python.url = "github:QuackHack-McBlindy/ducktrace-python";
        yo.url               = "github:QuackHack-McBlindy/yo";
        #yo.url               = "path:/home/pungkula/new/yo";
        #zigduck.url          = "github:QuackHack-McBlindy/zigduck";
        zigduck.url          = "path:/home/pungkula/zigduck";
        pokenix.url          = "github:QuackHack-McBlindy/pokenix";
        caddy-duckdns.url    = "github:QuackHack-McBlindy/nix-caddy-duckdns";
        installer.url        = "github:QuackHack-McBlindy/auto-installer-nixos";
        # 🦆 ⮞ mobile specific inputs
        mobile-pkgs.url      = "nixpkgs/dfd82985c273aac6eced03625f454b334daae2e8";
        mobile-nixos = {
          url        = "github:nixos/mobile-nixos/efbe2c3c5409c868309ae0770852638e623690b5";
          flake      = false;
        };
    };
    outputs = inputs @ { self, systems, nixpkgs, mobile-pkgs, mobile-nixos, ... }:
        let
            lib = import ./lib {
                inherit self inputs;
                lib = nixpkgs.lib;
            };
        in lib.makeFlake {
            systems     = [ "x86_64-linux" "aarch64-linux" ];
            overlays    = lib.mapOverlays ./overlays { inherit lib self inputs; };
            hosts       = lib.mapHosts    ./hosts;
            packages    = lib.mapModules  ./packages import;
            devShells   = lib.mapModules  ./devShells (path: import path);
            #checks      = lib.mapModules ./tests (path: import path);
            specialArgs = { pkgs = system: nixpkgs.legacyPackages.${system}; };
        };} # 🦆 duck say ⮞ flakes all set, with no debating - next nix file awaiting, ducks be there waitin'
```

<!-- FLAKE_END -->
</details>

<br>

<details><summary><strong>
View Flake Outputs
</strong></summary>

  <!-- TREE_START -->
```nix
git+file:///home/pungkula/dotfiles
├───devShells
│   ├───aarch64-linux
│   │   ├───android omitted (use '--all-systems' to show)
│   │   ├───default omitted (use '--all-systems' to show)
│   │   ├───esp32-rs omitted (use '--all-systems' to show)
│   │   ├───esphome omitted (use '--all-systems' to show)
│   │   ├───go omitted (use '--all-systems' to show)
│   │   ├───java omitted (use '--all-systems' to show)
│   │   ├───node omitted (use '--all-systems' to show)
│   │   ├───python312 omitted (use '--all-systems' to show)
│   │   ├───python38 omitted (use '--all-systems' to show)
│   │   ├───rust omitted (use '--all-systems' to show)
│   │   └───simple omitted (use '--all-systems' to show)
│   └───x86_64-linux
│       ├───android: development environment 'nix-shell'
│       ├───default: development environment 'nix-shell'
│       ├───esp32-rs: development environment 'nix-shell'
│       ├───esphome: development environment 'nix-shell'
│       ├───go: development environment 'nix-shell'
│       ├───java: development environment 'nix-shell'
│       ├───node: development environment 'nix-shell'
│       ├───python312: development environment 'nix-shell'
│       ├───python38: development environment 'nix-shell'
│       ├───rust: development environment 'nix-shell'
│       └───simple: development environment 'nix-shell'
├───nixosConfigurations
│   ├───desktop: NixOS configuration
│   ├───fatlap: NixOS configuration
│   ├───homie: NixOS configuration
│   ├───laptop: NixOS configuration
│   ├───nasty: NixOS configuration
│   └───pinephone: NixOS configuration
├───overlays
│   ├───noisereduce: Nixpkgs overlay
│   └───quackhack-mcpkgs: Nixpkgs overlay
└───packages
    ├───aarch64-linux
    │   ├───health-rs omitted (use '--all-systems' to show)
    │   ├───hypr_magnifier omitted (use '--all-systems' to show)
    │   └───kagi omitted (use '--all-systems' to show)
    └───x86_64-linux
        ├───health-rs: package 'health-rs-0.1.0'
        ├───hypr_magnifier: package 'hypr-magnifier-0.1.0'
        ├───installer: package 'nixos-auto-installer-24.05.20240406.ff0dbd9-x86_64-linux.iso'
        └───kagi: package 'kagi'
```

  <!-- TREE_END -->

</details>

<br>

<a id="toc-installation"></a>
## **🛟 Quick Start**

**Build automated, offline USB NixOS installer**

```bash
$ sudo bash usb-installer.sh \
  --user "pungkula" \
  --host "laptop" \
  --ssid "IfYouDontHaveEthernet" \
  --wifipass "CanBeOmitted" \
  --publickey "ssh-ed25519 AAAAC3FoRSsHCoNnEcTiOn..." # so you can SSH into the fresh machine
```

<br>

```bash
# dd result to flash drive (replace sdX)
$ sudo dd if="$(readlink -f ./result/iso/*.iso)" of=/dev/sdX bs=4M status=progress oflag=sync
```

Plug in flash drive into laptop and boot. Let it work and wait until it powers down.
Remove flash drive, boot it up again and deploy configuration from your main machine:

```bash
# 🦆🔓 First deploy? Get your Yubikey: PIN+Touch unlocks host specific AGE key for sops-nix
$ yo deploy laptop
```

**Any builds after first deployment will use local cached binaries for enhanced build time.**

<br>


<a id="toc-yo"></a>
<!-- YO_DOCS_START -->
## 🚀 **yo CLI 🦆**
The yo CLI is a framework designed to execute scripts defined in the ./bin directory.
It provides a unified interface for script execution, centralizes all help commands, and automatically validates parametrs and updates the documentation.

**Usage:** \`yo <command> [arguments]\`

### **Usage Examples:**
The yo CLI supports flexible parameter parsing through two primary mechanisms:

```bash
# Named Parameters
$ yo deploy --host pinephone --flake /home/pungkula/dotfiles

# Positional Parameters
$ yo deploy pinephone /home/pungkula/dotfiles

# Scripts can also be executed with natural language text by typing:
$ yo do "is pinephone overheating"
# Natural language voice commands are also supported, say:
"yo bitch reboot the pinephone"

# If the server is not running, it can be manually started with:
$ yo-rs
```

### ✨ Available Commands
Set default values for your parameters to have them marked [optional]
Add \`?\` to any command to run it in DEBUG mode

<details><summary><strong>
View All Scripts
</strong></summary>

| Command Syntax               | Aliases    | Description | VoiceReady |
|------------------------------|------------|-------------|--|
| **🖥️ System Management** | | | |
| [yo deploy](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/bin/system/deploy.nix) --host [--flake] [--user] [--repo] [--port] [--test] [--watchdog] [--watchdog-timer] [--all] |  | Build and deploy a NixOS configuration to a remote host. Bootstraps, builds locally, activates remotely, and auto-tags the generation. | ✅ |
| [yo dev](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/bin/system/dev.nix) [--devShell] [--list] |  | Start development enviorment with local flake inputs | 📛 |
| [yo dry](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/bin/system/dry.nix)  |  | Build and deploy a NixOS configuration to a remote host. Bootstraps, builds locally, activates remotely, and auto-tags the generation. | 📛 |
| [yo pkgs](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/bin/system/pkgs.nix) [--host] --pkgs [--file] |  | Add system package to specified hosts nixosConfiguration. | 📛 |
| [yo reboot](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/bin/system/reboot.nix) [--host] | restart | Force reboot and wait for host | ✅ |
| [yo rollback](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/bin/system/rollback.nix) --host [--flake] [--user] |  | Rollback a host to a previous NixOS generation. Fetches Git tags and reverts system+config to a synced, tagged state. | 📛 |
| [yo services](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/bin/system/services.nix) --operation --service --host [--user] [--port] [--!] |  | Systemd service handler. | ✅ |
| [yo switch](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/bin/system/switch.nix) [--flake] [--!] | rb | Rebuild and switch with dry runs as default ('!' to save new system generation) | ✅ |
| [yo watch](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/bin/system/watch.nix) [--device] --setting [--value] |  | API controller for ESP32-S3-WATCH-rs. | ✅ |
| [yo zoom](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/bin/system/zoom.nix) [--action] |  | Magnify the display enough even a blind duck can see a little.. | ✅ |
| **Core** | | | |
| [yo automate](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/bin/misc/automate.nix) [--dimmer_gesture] [--dimmer_room] [--door_event] [--door_room] [--motion_room] [--schedule_days] [--schedule_time] [--event] [--topic] --actions |  | Define an automation in natural language. Trigger + actions are compiled to the shared IR and persisted for runtime pickup. | ✅ |
| [yo chain](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/bin/misc/chain.nix) --a --b [--c] [--d] |  | Chain commands.  Splits and dispatches each part sequentially. | ✅ |
| [yo if](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/bin/misc/if.nix) --condition --then [--efter] [--plus] [--annars] |  | Run a command when a condition holds. Condition is any natural-language query that returns true/false. | ✅ |
| [yo until](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/bin/misc/until.nix) [--condition] [--body] [--every] [--max_minutes] |  | Repeat a command until a condition becomes true. | ✅ |
| [yo wait](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/bin/misc/wait.nix) --seconds |  | Wait for x seconds before continue. | ✅ |
| [yo while](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/bin/misc/while.nix) --condition --body [--every] [--max_minutes] |  | Repeat a command while a condition holds. | ✅ |
| **Media** | | | |
| [yo tv](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/bin/misc/tv.nix) [--typ] [--search] [--room] [--season] [--shuffle] |  | Android TV Controller. Fuzzy search all media types and creates playlist and serves over webserver for casting. | ✅ |
| [yo tv-guide](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/bin/misc/tv-guide.nix) [--search] [--channel] [--jsonFilePath] |  | Show the current TV-guide with progress bars | ✅ |
| [yo tv-scrape](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/bin/misc/tv-scrape.nix) [--dir] [--wildcard] |  | Scrape the web for TV-guide data and save data for frontend. | ✅ |
| **Misc** | | | |
| [yo alarm](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/bin/misc/alarm.nix) [--hours] [--minutes] [--minuteWord] [--prep] [--list] [--cancel] |  | Set an alarm for a specified time | ✅ |
| [yo joke](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/bin/misc/joke.nix)  |  | Duck says s funny joke. | ✅ |
| [yo notify](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/bin/misc/notify.nix) [--message] [--tag] |  | Send a Zigduck notification. | ✅ |
| [yo time](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/bin/misc/time.nix)  |  | Tells time, day, date & week | ✅ |
| [yo timer](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/bin/misc/timer.nix) [--minutes] [--seconds] [--hours] [--list] [--sound] |  | Set a timer | ✅ |
| [yo weather](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/bin/misc/weather.nix) [--location] [--day] [--condition] |  | Weather Assistant. Ask anything weather related (3 day forecast) | ✅ |
| **Zigbee** | | | |
| [yo compare](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/bin/misc/compare.nix) [--device] [--scope] [--metric] [--above] [--below] |  | Return true/false whether a device's numeric metric (power, battery, temperature, humidity, brightness, signal, lux) is above or below a threshold. | ✅ |
| [yo countdown](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/bin/misc/countdown.nix) --device [--seconds] |  | Set a countdown on a Zigduck device (turns off after N seconds). | ✅ |
| [yo house](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/bin/misc/house.nix) [--device] [--state] [--brightness] [--color] [--temperature] [--scene] [--room] [--blinds] [--all-lights] [--get-state] [--pair] |  | High-performance unified CLI for controlling all smart home devices. | ✅ |
| [yo scene](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/bin/misc/scene.nix) [--name] |  | Activate a scene by name. | ✅ |
| [yo snapshot](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/bin/misc/snapshot.nix) --action --name |  | Create or restore a named snapshot of the Zigduck light/device states. | ✅ |
| [yo state](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/bin/misc/state.nix) [--device] [--room] [--state] [--reverse] |  | High-performance unified CLI for controlling all smart home devices. | ✅ |
| **☎️ Phone** | | | |
| [yo call](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/bin/misc/call.nix) --contactName --contactFile |  | Calls phone number from contact list | ✅ |
| [yo text](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/bin/misc/text.nix) --contactName --contactFile |  | Text message a phone number from contact list | ✅ |
| **⚡ Productivity** | | | |
| [yo calculator](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/bin/productivity/calculator.nix) --expression | calc | Calculate math expressions | ✅ |
| [yo calendar](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/bin/productivity/calendar.nix) [--operation] [--calenders] | kal | Calendar assistant. Provides easy calendar access. Interactive terminal calendar, or manage the calendar through yo commands or with voice. | ✅ |
| [yo ci-report](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/bin/productivity/ci-report.nix) [--running] [--percent] --repo | cir | CI checks check-ups | 📛 |
| [yo clip2phone](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/bin/productivity/clip2phone.nix) --copy |  | Send clipboard to an iPhone, for quick copy paste | ✅ |
| [yo find](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/bin/productivity/find.nix)  | f | Interactive fzf file search with quick jump | 📛 |
| [yo fr](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/bin/productivity/fr.nix) --find --replace |  | find and replace in .nix files and subdirs | ✅ |
| [yo fzf](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/bin/productivity/fzf.nix)  |  | Interactive fzf search for file content with quick edit & jump to line | 📛 |
| [yo hitta](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/bin/productivity/hitta.nix) --search |  | Locate a persons address with help of Hitta.se | ✅ |
| [yo img2phone](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/bin/productivity/img2phone.nix) --image |  | Send images to an iPhone | 📛 |
| [yo pr-release](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/bin/productivity/pr-release.nix) [--confirm] |  | Creates PR dev > main to release, changelog as description. | 📛 |
| [yo pull](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/bin/productivity/pull.nix) [--flake] [--host] |  | Pull the latest changes from your dotfiles repo. Resets tracked files to origin/main but keeps local extras. | ✅ |
| [yo pull-request](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/bin/productivity/pull-request.nix)  | pr | Copies git diff to clipboard for summarizing | 📛 |
| [yo push](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/bin/productivity/push.nix) [--flake] [--repo] [--host] [--generation] | ps | Commit, tag, and push dotfiles and system state to GitHub. Tags based on host + generation, auto-updates README, and preserves history. | 📛 |
| [yo release](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/bin/productivity/release.nix) [--confirm] |  | Bumps project version & commit, tag, and push to Git. | 📛 |
| [yo scp](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/bin/productivity/scp.nix) --host [--path] [--username] [--downloadPath] |  | Move files between hosts interactively | 📛 |
| [yo search](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/bin/productivity/search.nix) --search [--token-file] [--num-results] |  | Perform web search using Kagi with Quick Answer | ✅ |
| [yo sum-pr](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/bin/productivity/sum-pr.nix)  |  | Copies git diff to clipboard for summarizing | 📛 |
| [yo update-readme](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/bin/productivity/update-readme.nix) [--readmePath] |  | Updates documentation in README.md with current system state (uses build-time config) | 📛 |
| **🌍 Localization** | | | |
| [yo stores](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/bin/misc/stores.nix) --store_name [--location] [--radius] | store, shop | Finds nearby stores using OpenStreetMap data with fuzzy name matching. Returns results with opening hours. | ✅ |
| [yo travel](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/bin/misc/travel.nix) [--to] [--from] [--type] [--apikeyPath] |  | Public transportation helper. Fetches current bus, boat, train and air travel schedules. (Sweden) | ✅ |
| **🌐 Networking** | | | |
| [yo block](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/bin/network/block.nix) --url [--blocklist] | ad | Block URLs using DNS | 📛 |
| [yo esp-get](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/bin/network/esp-get.nix)  | get-esp | Microcontroller control script - enabling full device configuration on the fly with voice commands. | 📛 |
| [yo ip-updater](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/bin/network/ip-updater.nix) [--token1] [--token2] [--token3] |  | DDNS updater | ✅ |
| [yo notify-me](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/bin/network/notify-me.nix) [--address] [--port] [--dataDir] |  | Notification server for iOS devices | 📛 |
| [yo shareWiFi](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/bin/network/shareWiFi.nix) [--ssidFile] [--passwordFile] |  | creates a QR code of guest WiFi and push image to iPhone | ✅ |
| [yo speed](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/bin/network/speed.nix)  | st | Test internet download speed | ✅ |
| [yo vpn](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/bin/network/vpn.nix) [--mode] [--type] |  | Toggle WireGuard sate/config. | 📛 |
| **🎧 Media Management** | | | |
| [yo call-remote](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/bin/media/call-remote.nix)  |  | Used to call the tv remote, for easy localization. | ✅ |
| [yo hacker-news](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/bin/media/hacker-news.nix) [--show] [--item] [--user] [--clear] [--number] | hn | Hacker news API controller | 📛 |
| [yo news](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/bin/media/news.nix) [--apis] [--clear] |  | API caller and playlist manager for latest Swedish news from SR. | ✅ |
| [yo transcode](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/bin/media/transcode.nix) [--directory] | trans | Transcode media files | 📛 |
| [yo tv-rs](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/bin/media/tv-rs.nix) [--type] [--search] [--dir] [--build] |  | High performance Media Management written in Rust. | 📛 |
| [yo vlc](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/bin/media/vlc.nix) [--add] [--addDir] [--remove] [--list] [--shuffle] [--clear] [--playlist] |  | Playlist management for the local machine | 📛 |
| **📁 File Operations** | | | |
| [yo copy](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/bin/files/copy.nix) --from --to | cp | Copy a file or directory to a new location | ✅ |
| [yo list](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/bin/files/list.nix) [--path] | ls | List directory contents with details | ✅ |
| [yo makedir](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/bin/files/makedir.nix) --path | mkd | Create a new directory with parents if needed | ✅ |
| [yo move](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/bin/files/move.nix) --from --to | mv | Move a file or directory to a new location | ✅ |
| [yo nano](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/bin/files/nano.nix) --file --content |  | Write content to filepath | ✅ |
| [yo remove](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/bin/files/remove.nix) --target | rm, delete | Remove files or directories safely | ✅ |
| **🔐 Security & Encryption** | | | |
| [yo sops](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/bin/security/sops.nix) --input [--operation] [--value] [--output] [--agePub] | e | Encrypts a file with sops-nix | 📛 |
| [yo yubi](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/bin/security/yubi.nix) --operation --input | yk | Encrypts and decrypts files using a Yubikey and AGE | 📛 |
| **🗣️ Voice** | | | |
| [yo do](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/bin/voice/do.nix) [--input] [--room] |  | do is a natural language to shell script translator that runs exact and fuzzy pattern matching at runtime with automatic parameter resolution and seamless shell script execution | 📛 |
| [yo say](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/bin/voice/say.nix) --text [--model] [--blocking] [--path] [--length-scale] |  | Text to speech with baked in model and full duplex audio streaming | 📛 |
| **🛖 Home Automation** | | | |
| [yo bed](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/bin/home/bed.nix) [--part] [--state] |  | Bed controller | ✅ |
| [yo chair](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/bin/home/chair.nix) [--part] [--state] |  | Chair controller | ✅ |
| [yo display](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/bin/home/display.nix) --path |  | Creates a HTML image that can be displayed on the chat frontend. | ✅ |
| [yo findPhone](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/bin/home/findPhone.nix)  |  | Helper for locating Phone | ✅ |
| [yo flash\_lights](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/bin/home/flash_lights.nix)  |  | Flash lights 3 times then restore previous state. | ✅ |
| [yo mqtt2history](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/bin/home/mqtt2history.nix) --field --file |  | Save an MQTT payload field into a JSON history file for the frontend. | ✅ |
| [yo ping](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/bin/home/ping.nix) [--device] |  | Turns kitchen fan on/off | ✅ |
| [yo robobot](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/bin/home/robobot.nix) --device [--mode] [--state] [--delay] [--reverse] [--lower] [--upper] [--touch] [--user] [--passwordfile] |  | Designed to simplify configuring the Zigbee Fingerbot Plus | 📛 |
| [yo tibber](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/bin/home/tibber.nix) [--mode] [--homeIDFile] [--APIKeyFile] [--filePath] [--user] [--pwfile] | el | Fetches home electricity price data and starts/stops XMRig based on price.  | ✅ |
| [yo toilet](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/bin/home/toilet.nix)  |  | Flush the toilet | ✅ |
| **🧩 Miscellaneous** | | | |
| [yo btc](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/bin/misc/btc.nix) [--filePath] [--user] [--pwfile] |  | Crypto currency BTC price tracker | ✅ |
| [yo chat](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/bin/misc/chat.nix) --text |  | No fwendz? Let's chat yo! | ✅ |
| [yo duckPUCK-games](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/bin/misc/duckPUCK-games.nix) [--type] [--days] [--league] [--team] [--home] [--away] [--json] [--dataDir] [--debug] [--check] | hockeyGames, hag | Hockey Game Assistant. Fetches game schedule/results from SHL or HockeyAllsvenskan and delivers analyzed natural-language responses (TTS). | ✅ |
| [yo duckPUCK-ha](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/bin/misc/duckPUCK-ha.nix) [--mode] [--team] [--stat] [--count] [--dataDir] | puck-ha | \[🏒🦆\] - Your Personal Hockey Assistant! - Expert commentary and analyzer specialized on Hockey Allsvenskan (SWE). Analyzing games, scraping scoreboards and keeping track of all dates and numbers. | ✅ |
| [yo duckPUCK-shl](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/bin/misc/duckPUCK-shl.nix) [--mode] [--team] [--stat] [--count] [--dataDir] | puck, shl | \[🏒🦆\] - Your Personal Hockey Assistant! - Expert commentary and analyzer specialized on Swedish Hockey League (SHL). Analyzing games, scraping scoreboards and keeping track of all dates and numbers. | ✅ |
| [yo extract](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/bin/misc/extract.nix) [--x] [--y] [--variable] |  | Extract the value between two segments in MQTT\_TOPIC and overwrite it. | ✅ |
| [yo invokeai](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/bin/misc/invokeai.nix) --prompt [--host] [--port] [--outputDir] [--width] [--height] [--steps] [--cfgScale] [--seed] [--model] | genimg | AI generated images powered by InvokeAI | ✅ |
| [yo pokemon](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/bin/misc/pokemon.nix) [--pokemon] [--ball] [--dex] [--iv] [--ev] [--stats] [--level] [--many] [--question] [--ribbon] [--eggMoves] [--move] [--ability] [--shiny] [--ha] [--em] [--ribbons] [--listMissing] [--shinyLeft] [--speak] |  | Search user defined Pokémon using PokéNix, or ask the Pokédex any Pokémon related question. | ✅ |
| [yo post](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/bin/misc/post.nix) [--postalCodeFile] [--postalCode] |  | Check for the next postal delivery day. (Sweden) | ✅ |
| [yo qr](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/bin/misc/qr.nix) --input [--icon] [--output] |  | Create fun randomized QR codes from input. | 📛 |
| [yo reminder](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/bin/misc/reminder.nix) [--about] [--list] [--clear] [--user] [--pwfile] | remind | Reminder Assistant | ✅ |
| [yo shop-list](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/bin/misc/shop-list.nix) [--operation] [--item] [--list] [--mqttUser] [--mqttPWFile] |  | Shopping list management | ✅ |
| [yo suno](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/bin/misc/suno.nix) --prompt [--genre] | mg | AI generated lyrics and music files powered by Suno | ✅ |
| [yo xmr](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/bin/misc/xmr.nix) [--filePath] [--user] [--pwfile] |  | Crypto currency XMR price tracker | ✅ |
| [yo yo](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/bin/misc/yo.nix) --phrase |  | Say after me | ✅ |
| **🧹 Maintenance** | | | |
| [yo clean](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/bin/maintenance/clean.nix)  | gc | Run a total garbage collection: Removes old NixOS generations, empty trash, flush tmp files, whipes cache and runs a docker prune | 📛 |
| [yo duckTrace](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/bin/maintenance/duckTrace.nix) [--script] [--host] [--errors] [--monitor] | log | View duckTrace logs quick and quack, unified logging system | ✅ |
| [yo health](https://github.com/QuackHack-McBlindy/dotfiles/blob/main/bin/maintenance/health.nix)  | hc | Check system health report for tihs host & ESP32 devices. Returns JSON structured response and forwards to zigduck. | ✅ |

</details>

### ❓ Detailed Help
For specific command help:
\`yo <command> --help\`
\`yo <command> -h\`

<!-- YO_DOCS_END -->


<br>


<a id="toc-contact"></a>
## **Contact**

**Nix Talk? Or just say tiny flake sucks?**<br>
**That's cool!**<br>
**I am all ears. 👀**<br>

<br>


<!-- CONTACT_START -->
[![Matrix](https://img.shields.io/badge/Matrix-Chat-000000?style=flat-square&logo=matrix&logoColor=white)](https://matrix.to/#/@quackhack-mcblindy:matrix.org)
[![Discord](https://img.shields.io/badge/Discord-Chat-5865F2?style=flat-square&logo=discord&logoColor=white)](https://discordapp.com/users/675530282849533952)
[![Email](https://img.shields.io/badge/Email-Contact-6D4AFF?style=flat-square&logo=protonmail&logoColor=white)](mailto:isthisrandomenough@protonmail.com)

<!-- CONTACT_END -->

> [!NOTE]
> __Im not blind.__ <br>
> **I just can't see.** 🧑‍🦯
<br>

<a id="toc-sponsor"></a>
## **Sponsor**

[![Sponsors](https://img.shields.io/github/sponsors/QuackHack-McBlindy?logo=githubsponsors&label=Sponsor&style=flat&labelColor=ff1493&logoColor=fff&color=rgba(234,74,170,0.5) "")](https://github.com/sponsors/QuackHack-McBlindy) [![Buy Me a Coffee](https://img.shields.io/badge/Buy%20Me%20a%20Coffee-Sponsor?style=flat&logo=buymeacoffee&logoColor=fff&labelColor=ff1493&color=ff1493)](https://buymeacoffee.com/quackhackmcblindy)
> 🦆🧑‍🦯 says ⮞ Hi! I'm QuackHack-McBlindy!<br>
> 🦆🧑‍🦯 says ⮞ Like my work?<br>
> Buy me a coffee, or become a sponsor.<br>
> Thanks for supporting open source/hungry developers ♥️🦆!<br>


__I'll stop qwackin' here, qwack..__
