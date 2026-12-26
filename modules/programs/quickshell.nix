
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
