---
title: hypr
description: Auto-generated docs for the hypr module (programs).
---

# hypr

**Category:** `programs`  
**Source:** `modules/programs/hyprland.nix`  
**Auto-enabled:** no

## Enabling

Add `"hypr"` to `config.this.host.modules.programs`:

```nix
this.host.modules.programs = [ "hypr" ];
```

## Source

```nix
# dotfiles/modules/programs/hyprland.nix ⮞ https://github.com/quackhack-mcblindy/dotfiles
# » ★ QuackHack-McBLindy.com ★ «
# ★ ─────────────────────────────────────────────────────────────────────── ★
{ # 🦆 duck say ⮞ Hyprland / Hyprpaper / Hyprlock / Hypridle and so on...
  config,
  lib,
  inputs,
  pkgs,
  ...
}: let
  luaFiles = [
    ./hyprland/settings.lua
    ./hyprland/theme.lua
    ./hyprland/rules.lua
    ./hyprland/gaps.lua
    ./hyprland/animations.lua
    ./hyprland/keybinds.lua
    ./hyprland/hyprland.lua
  ];

  # if luaCheck don't pass - system rebuild will fail
  luaCheck = pkgs.runCommand "lua-syntax-check" {
    nativeBuildInputs = [ pkgs.lua ];
  } ''
    for f in ${lib.concatMapStringsSep " " (f: "${f}") luaFiles}; do
      luac -p "$f"
    done
    mkdir -p $out/share/lua-syntax-check
    echo "all files validated" > $out/share/lua-syntax-check/ok
  '';
in {
 config = lib.mkIf (lib.elem "hypr" config.this.host.modules.programs) {
    environment.systemPackages = [
      luaCheck
      pkgs.hyprland
      pkgs.hyprland-guiutils
      pkgs.hyprpaper         # wallpaper
      pkgs.hyprmag           # magnifier
      pkgs.hyprnotify        # dbus
      pkgs.hyprsunset        # blue light filter
      pkgs.hyprpicker        # color picker
      pkgs.hyprdim
      pkgs.hyprshade
      pkgs.hyprlauncher      # launcher
      pkgs.wlogout
      pkgs.wl-clipboard
      pkgs.mako              # notifications
      pkgs.quickshell
      pkgs.cmatrix           # screebsaver
      pkgs.grim              # required for overview capture
      config.this.theme.cursorTheme.package
      config.this.theme.iconTheme.package
    ] ++ config.this.theme.fonts.packages;

    # copy lua files into etc
    environment.etc =
      builtins.listToAttrs (map (e: {
        name = "xdg/hypr/${lib.baseNameOf e}";
        value.source = e;
      }) luaFiles) // {

        # point to nix generated lua files
        "xdg/hypr/hyprland.lua".text = ''
          package.path = "/etc/xdg/hypr/?.lua;/etc/xdg/hypr/?/init.lua;" .. package.path
        '' + builtins.readFile ./hyprland/hyprland.lua;

        # just in case Hyprland would try to use .conf
        "xdg/hypr/hyprland.conf".text = ''
          source = /etc/xdg/hypr/hyprland.lua
        '';

        # one lua file with desired Nix injected variables
        "xdg/hypr/variables.lua".text = ''
          cursorName = "${config.this.theme.cursorTheme.name}"
          cursorSize = "${toString config.this.theme.cursorTheme.size}"

          HOME         = "~/"
          BROWSER      = "firefox"
          FILES        = "thunar"
          TERMINAL     = "kitty"

          rounding = 10
          rounding_power = 2.5

          gaps_in = 4
          gaps_out = 8

          mod = "SUPER"

          bell_sound = "${pkgs.kdePackages.ocean-sound-theme}/share/sounds/ocean/stereo/bell.oga"

          screencopy_perms = {"${config.programs.hyprland.portalPackage}/libexec/.xdg-desktop-portal-hyprland-wrapped", "${lib.getExe pkgs.grim}", "${lib.getExe pkgs.wl-screenrec}"}
        '';

        # wallust template
        "wallust/templates/theme.lua".source = ./hyprland/theme.lua;


        # Hyprlock
        "xdg/hypr/hyprlock.conf".text = ''
          general {
              disable_loading_bar = true
              grace = 300
              hide_cursor = false
              no_fade_in = false
          }

          background {
              monitor =
              path = ${./../../home/.config/.wallpaper.png}
              blur_passes = 2
              blur_size = 5
          }

          image {
              monitor =
              path = ${./../../home/.face}
              size = 200
              border_size = 4
              border_color = rgba(202, 211, 245, 0.5)
              rounding = -1
              position = 0, 320
              halign = center
              valign = center
              shadow_passes = 3
          }

          label {
              monitor =
              text = cmd[update:1000] date +"%H:%M"
              color = rgb(202, 211, 245)
              font_size = 180
              font_family = sans-serif
              position = 0, 130
              halign = center
              valign = center
              shadow_passes = 3
          }

          label {
              monitor =
              text = cmd[update:1000] date +"%A, %B %d"
              color = rgba(202, 211, 245, 0.75)
              font_size = 32
              font_family = sans-serif
              position = 0, 10
              halign = center
              valign = center
          }

          input-field {
              size = 250, 50
              position = 0, -150
              monitor =
              dots_center = true
              fade_on_empty = false
              font_color = rgb(202, 211, 245)
              inner_color = rgb(91, 96, 120)
              outer_color = rgb(24, 25, 38)
              outline_thickness = 5
              placeholder_text = <i>Password...</i>
              shadow_passes = 2
          }
        '';

        # Hyprpaper
        "xdg/hypr/hyprpaper.conf".text = ''
          wallpaper {
              monitor =
              path = ${./../../home/.config/.wallpaper.png}
              fit_mode = cover
          }
          splash = false
        '';

        # Hypridle
        "xdg/hypr/hypridle.conf".text = ''
          general {
            lock_cmd = pidof hyprlock || hyprlock
            before_sleep_cmd = loginctl lock-session
          }

          # screensaver after 5 minutes
          listener {
            timeout = 300
            on-timeout = pidof cmatrix || ${config.yo.pkgs}/bin/yo-screensaver
            on-resume = pkill cmatrix && pkill ghostty
          }

          # lock after 15 minutes
          listener {
            timeout = 900
            on-timeout = pidof hyprlock || hyprlock
          }

          # display after 20 minutes
          listener {
            timeout = 1200
            on-timeout = pidof dpms-off || dpms-off
          }
        '';
      };



    environment.variables = {
      XDG_CURRENT_DESKTOP = "hyprland";
      XDG_SESSION_DESKTOP = "hyprland";
      XCURSOR_THEME       = config.this.theme.cursorTheme.name;
      XCURSOR_SIZE        = toString config.this.theme.cursorTheme.size;
      HYPRCURSOR_THEME    = config.this.theme.cursorTheme.name;
      HYPRCURSOR_SIZE     = toString config.this.theme.cursorTheme.size;
    };

    security.pam.services.hyprlock = {};

    programs = {
      hyprland = {
        enable = true;
        xwayland.enable = true;
        withUWSM = true;
      };
      hyprlock = {
        enable = true;
      };
      uwsm.waylandCompositors.hyprland = {
        prettyName = "Hyprland";
        comment = "Hyprland compositor managed by UWSM";
        binPath = "/run/current-system/sw/bin/start-hyprland";
        extraArgs = [ "--" "--config" "/etc/xdg/hypr/hyprland.lua" ];
      };
    };


    # services
    services = {
      # skip greetd login - go straight to hyprlock
      greetd =
        let
          session = {
            command = "${pkgs.greetd}/bin/agreety --cmd 'uwsm start -- start-hyprland -- --config /etc/xdg/hypr/hyprland.lua'";
            user = "greeter";
          };
          hypr_session = {
            command = "${lib.getExe config.programs.uwsm.package} start -- start-hyprland -- --config /etc/xdg/hypr/hyprland.lua";
            user = config.this.user.me.name;
          };
        in
        {
          enable = true;
          restart = false;

          settings = {
            terminal.vt = 1;
            default_session = session;
            initial_session = hypr_session;
          };
        };

      hypridle.enable = true;
      dbus.implementation = lib.mkForce "dbus";
    };


  };}
```

## Also declared in `modules/programs/quickshell.nix`

```nix

# dotfiles/modules/programs/quickshell.nix ⮞ https://github.com/quackhack-mcblindy/dotfiles
#  » ★ QuackHack-McBLindy.com ★ «
{ # 🦆 say ⮞ setting QuickShell settings
  config,
  lib,
  pkgs,
  ...
} : let

in {
  config = lib.mkIf (lib.elem "hypr" config.this.host.modules.programs) {
    qs = {
      idleOpacity = 40;
      playlist = "/Pool/favourites.m3u";

      shortcuts = [
        {
          text = "DOTFILES";
          icon = "󰉋";
          command = "$FILES";
          path = "~/dotfiles";
          children = [
            {
              text = "KEYBINDS";
              icon = "󰉋";
              command = "$EDITOR";
              path = "~/dotfiles/home/hyprland/keybinds.lua";
              children = [];
            }
          ];
        }
        {
          text = "FLAKE";
          icon = "󱄅";
          command = "$EDITOR";
          path = "~/dotfiles/flake.nix";
          children = [];
        }
      ];


      notifications = {
        enable = true;
        soundFile = "/home/pungkula/dotfiles/modules/themes/sounds/quack.mp3";
        useWallpaperColors = true;

        excludedApps = [];
        excludedDesktopEntries = [];
        excludeTransient = true;

        timeout = 8000;
        historyLimit = 500;

        popupWidth = 560;
        popupHeight = 230;
        popupTop = 48;
        popupRight = 24;
        popupRadius = 18;
        popupPadding = 24;
        popupSpacing = 12;


        background = "#1e1e2e";
        foreground = "#cdd6f4";
        bodyColor = "#bac2de";
        appColor = "#89dceb";
        mutedColor = "#6c7086";
        borderColor = "#554b89b4";
        urgentBorderColor = "#f38ba8";


        popupAppFontSize = 0;
        popupTitleFontSize = 0;
        popupBodyFontSize = 42;
        popupMetaFontSize = 0;


        historyWidth = 720;
        historyHeight = 820;
        historyMinWidth = 520;
        historyMinHeight = 420;
        historyPadding = 22;
        historySpacing = 14;


        historyCardSpacing = 9;
        historyCardPadding = 12;
        historyCardRadius = 11;

        historyBackground = "#1e1e2e";
        historyForeground = "#cdd6f4";
        historyMutedColor = "#6c7086";
        historyCardBackground = "#242436";
        historyCardBorder = "#38394e";
        historyUrgentBorder = "#6b354b";
        historySeparatorColor = "#45475a";

        historyAppFontSize = 12;
        historyTitleFontSize = 17;
        historyBodyFontSize = 13;
        historyMetaFontSize = 10;
      };
    };

  };}
```
