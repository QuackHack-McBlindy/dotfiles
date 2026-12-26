# dotfiles/options/qs.nix ⮞ https://github.com/quackhack-mcblindy/dotfiles
# » ★ QuackHack-McBlindy.com ★ «

{
  config,
  lib,
  pkgs,
  ...
}:

let
  inherit (lib) mkOption types;

  cfg = config.qs.notifications;

  jsonFormat = pkgs.formats.json { };

  shortcutType = types.submodule ({ ... }: {
    options = {
      text = mkOption {
        type = types.str;
        example = "Web Browser";
        description = "Display name shown for the shortcut.";
      };

      icon = mkOption {
        type = types.str;
        default = "";
        example = "firefox";
        description = "Icon name or path displayed alongside the shortcut.";
      };

      command = mkOption {
        type = types.nullOr types.str;
        default = null;
        example = "firefox";
        description = "Optional shell command executed when the shortcut is activated.";
      };

      path = mkOption {
        type = types.nullOr types.str;
        default = null;
        example = "/home/myUser/Downloads";
        description = "Optional filesystem path associated with the shortcut.";
      };

      children = mkOption {
        type = types.listOf (types.attrsOf types.anything);
        default = [];
        example = [
          {
            text = "Downloads";
            icon = "folder-download";
            path = "/home/myUser/Downloads";
            command = null;
            children = [];
          }
        ];
        description = "Nested shortcuts used to create hierarchical shortcut folders and submenus.";
      };
    };
  });

  jsonStatic = {
    inherit (cfg)
      soundFile
      excludedApps
      excludedDesktopEntries
      excludeTransient
      timeout
      historyLimit
      popupWidth
      popupHeight
      popupTop
      popupRight
      popupRadius
      popupPadding
      popupSpacing
      popupAppFontSize
      popupTitleFontSize
      popupBodyFontSize
      popupMetaFontSize
      historyWidth
      historyHeight
      historyMinWidth
      historyMinHeight
      historyPadding
      historySpacing
      historyCardSpacing
      historyCardPadding
      historyCardRadius
      historyAppFontSize
      historyTitleFontSize
      historyBodyFontSize
      historyMetaFontSize;
  };

  jsonColorsStatic = {
    inherit (cfg)
      background
      foreground
      bodyColor
      appColor
      mutedColor
      borderColor
      urgentBorderColor
      historyBackground
      historyForeground
      historyMutedColor
      historyCardBackground
      historyCardBorder
      historyUrgentBorder
      historySeparatorColor;
  };

  jsonColorsTemplate = {
    background = "{{ background }}";
    foreground = "{{ foreground }}";
    bodyColor = "{{ color7 }}";
    appColor = "{{ color6 }}";
    mutedColor = "{{ color8 }}";
    borderColor = "{{ color8 }}";
    urgentBorderColor = "{{ color1 }}";
    historyBackground = "{{ background }}";
    historyForeground = "{{ foreground }}";
    historyMutedColor = "{{ color8 }}";
    historyCardBackground = "{{ color0 }}";
    historyCardBorder = "{{ color8 }}";
    historyUrgentBorder = "{{ color1 }}";
    historySeparatorColor = "{{ color8 }}";
  };


  shortcutsConfig = {
    inherit (config.qs)
      idleOpacity
      shortcuts;
  };

in {
  options.qs = {
    idleOpacity = mkOption {
      type = types.int;
      default = 35;
      example = 50;
      description = "Opacity percentage applied to shortcuts while idle.";
    };

    playlist = mkOption {
      type = types.str;
      default = "/Pool/favourites.m3u";
      example = "/home/myUser/Music/playlists/favourites.m3u";
      description = "Path to the M3U playlist automatically loaded by the media player.";
    };

    shortcuts = mkOption {
      type = types.listOf shortcutType;
      default = [];
      example = [
        {
          text = "Browser";
          icon = "firefox";
          command = "firefox";
          path = null;
          children = [];
        }
        {
          text = "Files";
          icon = "folder";
          command = null;
          path = "/home/myUser/Files";
          children = [];
        }
      ];
      description = "List of application shortcuts and nested folders, including their display names, icons, commands, and associated paths.";
    };
  };

  options.qs.notifications = {
    enable = mkOption {
      type = types.bool;
      default = true;
      example = false;
      description = "Whether to generate and install the notification configuration file.";
    };

    soundFile = mkOption {
      type = types.str;
      default = "/home/pungkula/dotfiles/modules/themes/sounds/quack.mp3";
      example = "/home/myUser/.config/sounds/notification.mp3";
      description = "Path to the audio file played when a notification is received.";
    };

    useWallpaperColors = mkOption {
      type = types.bool;
      default =
        let w = config.this.theme.wallpaper or null;
        in w != null && toString w != "";
      example = true;
      description = "Generate notification colors from the wallpaper via wallust. Sizes and layout still come from these options.";
    };

    excludedApps = mkOption {
      type = types.listOf types.str;
      default = [];
      example = [ "firefox" "discord" "spotify" ];
      description = "List of application names excluded from displaying notifications.";
    };

    excludedDesktopEntries = mkOption {
      type = types.listOf types.str;
      default = [];
      example = [ "org.mozilla.firefox.desktop" "discord.desktop" ];
      description = "List of desktop entry identifiers excluded from displaying notifications.";
    };

    excludeTransient = mkOption {
      type = types.bool;
      default = true;
      example = false;
      description = "Whether transient notifications should be excluded from notification handling.";
    };

    timeout = mkOption {
      type = types.int;
      default = 9000;
      example = 5000;
      description = "Duration in milliseconds before a notification popup automatically disappears.";
    };

    historyLimit = mkOption {
      type = types.int;
      default = 500;
      example = 250;
      description = "Maximum number of notifications retained in the notification history.";
    };

    popupWidth = mkOption {
      type = types.int;
      default = 560;
      example = 600;
      description = "Width of notification popups in pixels.";
    };

    popupHeight = mkOption {
      type = types.int;
      default = 230;
      example = 250;
      description = "Maximum height of notification popups in pixels.";
    };

    popupTop = mkOption {
      type = types.int;
      default = 48;
      example = 32;
      description = "Distance in pixels between the notification popup and the top edge of the screen.";
    };

    popupRight = mkOption {
      type = types.int;
      default = 24;
      example = 32;
      description = "Distance in pixels between the notification popup and the right edge of the screen.";
    };

    popupRadius = mkOption {
      type = types.int;
      default = 18;
      example = 12;
      description = "Corner radius of notification popups in pixels.";
    };

    popupPadding = mkOption {
      type = types.int;
      default = 24;
      example = 20;
      description = "Internal padding of notification popups in pixels.";
    };

    popupSpacing = mkOption {
      type = types.int;
      default = 12;
      example = 16;
      description = "Spacing between elements inside notification popups in pixels.";
    };

    background = mkOption {
      type = types.str;
      default = "#1e1e2e";
      example = "#181825";
      description = "Background color of notification popups in hexadecimal format.";
    };

    foreground = mkOption {
      type = types.str;
      default = "#cdd6f4";
      example = "#f5e0dc";
      description = "Primary foreground color used for notification popup text.";
    };

    bodyColor = mkOption {
      type = types.str;
      default = "#bac2de";
      example = "#a6adc8";
      description = "Text color used for notification body content.";
    };

    appColor = mkOption {
      type = types.str;
      default = "#89dceb";
      example = "#94e2d5";
      description = "Text color used for application names in notification popups.";
    };

    mutedColor = mkOption {
      type = types.str;
      default = "#6c7086";
      example = "#7f849c";
      description = "Muted text color used for secondary notification information.";
    };

    borderColor = mkOption {
      type = types.str;
      default = "#554b89b4";
      example = "#585b70";
      description = "Border color applied to standard notification popups.";
    };

    urgentBorderColor = mkOption {
      type = types.str;
      default = "#f38ba8";
      example = "#eba0ac";
      description = "Border color used to visually distinguish urgent notifications.";
    };

    popupAppFontSize = mkOption {
      type = types.int;
      default = 14;
      example = 13;
      description = "Font size in pixels used for application names in notification popups.";
    };

    popupTitleFontSize = mkOption {
      type = types.int;
      default = 24;
      example = 22;
      description = "Font size in pixels used for notification titles.";
    };

    popupBodyFontSize = mkOption {
      type = types.int;
      default = 17;
      example = 16;
      description = "Font size in pixels used for notification body text.";
    };

    popupMetaFontSize = mkOption {
      type = types.int;
      default = 11;
      example = 10;
      description = "Font size in pixels used for notification metadata and timestamps.";
    };

    historyWidth = mkOption {
      type = types.int;
      default = 720;
      example = 800;
      description = "Preferred width of the notification history window in pixels.";
    };

    historyHeight = mkOption {
      type = types.int;
      default = 820;
      example = 900;
      description = "Preferred height of the notification history window in pixels.";
    };

    historyMinWidth = mkOption {
      type = types.int;
      default = 520;
      example = 480;
      description = "Minimum allowed width of the notification history window in pixels.";
    };

    historyMinHeight = mkOption {
      type = types.int;
      default = 420;
      example = 400;
      description = "Minimum allowed height of the notification history window in pixels.";
    };

    historyPadding = mkOption {
      type = types.int;
      default = 22;
      example = 24;
      description = "Internal padding of the notification history window in pixels.";
    };

    historySpacing = mkOption {
      type = types.int;
      default = 14;
      example = 16;
      description = "Spacing between major elements in the notification history window in pixels.";
    };

    historyCardSpacing = mkOption {
      type = types.int;
      default = 9;
      example = 12;
      description = "Vertical spacing between notification cards in the history window in pixels.";
    };

    historyCardPadding = mkOption {
      type = types.int;
      default = 12;
      example = 14;
      description = "Internal padding of individual notification history cards in pixels.";
    };

    historyCardRadius = mkOption {
      type = types.int;
      default = 11;
      example = 14;
      description = "Corner radius of individual notification history cards in pixels.";
    };

    historyBackground = mkOption {
      type = types.str;
      default = "#1e1e2e";
      example = "#181825";
      description = "Background color of the notification history window in hexadecimal format.";
    };

    historyForeground = mkOption {
      type = types.str;
      default = "#cdd6f4";
      example = "#f5e0dc";
      description = "Primary foreground color used for text in the notification history window.";
    };

    historyMutedColor = mkOption {
      type = types.str;
      default = "#6c7086";
      example = "#7f849c";
      description = "Muted text color used for secondary information in notification history.";
    };

    historyCardBackground = mkOption {
      type = types.str;
      default = "#242436";
      example = "#313244";
      description = "Background color of individual notification history cards in hexadecimal format.";
    };

    historyCardBorder = mkOption {
      type = types.str;
      default = "#38394e";
      example = "#45475a";
      description = "Border color applied to standard notification history cards.";
    };

    historyUrgentBorder = mkOption {
      type = types.str;
      default = "#6b354b";
      example = "#f38ba8";
      description = "Border color applied to urgent notification history cards.";
    };

    historySeparatorColor = mkOption {
      type = types.str;
      default = "#45475a";
      example = "#585b70";
      description = "Color of separators between sections or elements in the notification history window.";
    };

    historyAppFontSize = mkOption {
      type = types.int;
      default = 12;
      example = 13;
      description = "Font size in pixels used for application names in notification history cards.";
    };

    historyTitleFontSize = mkOption {
      type = types.int;
      default = 17;
      example = 18;
      description = "Font size in pixels used for notification titles in history cards.";
    };

    historyBodyFontSize = mkOption {
      type = types.int;
      default = 13;
      example = 14;
      description = "Font size in pixels used for notification body text in history cards.";
    };

    historyMetaFontSize = mkOption {
      type = types.int;
      default = 10;
      example = 11;
      description = "Font size in pixels used for timestamps and secondary metadata in history cards.";
    };
  };


  config = lib.mkMerge [
    (lib.mkIf cfg.enable {
      file.".config/quickshell/media-config.json" =
        toString (jsonFormat.generate "media-config.json" {
          defaultPlaylist = config.qs.playlist;
        });

      file.".config/quickshell/media-cava.conf" = ''
        # four-band CAVA stream for the media artwork frame.
        [general]
        bars = 4
        framerate = 30
        autosens = 1
        sensitivity = 100

        [input]
        method = pipewire
        source = auto
        active = 1

        [output]
        method = raw
        raw_target = /dev/stdout
        data_format = ascii
        ascii_max_range = 100
        bar_delimiter = 59
        frame_delimiter = 10

        [smoothing]
        monstercat = 0
        waves = 0
        noise_reduction = 0.77
      '';

    })

    (lib.mkIf (cfg.enable && !cfg.useWallpaperColors) {
      file.".config/quickshell/notification-config.json" =
        toString (jsonFormat.generate "notifications.json"
          (jsonStatic // jsonColorsStatic));
    })

    (lib.mkIf (cfg.enable && cfg.useWallpaperColors) {
      environment.etc."wallust/templates/quickshell-notifications.json".text =
        builtins.toJSON (jsonStatic // jsonColorsTemplate);
    })

    {
      file.".config/quickshell/shortcut-config.json" =
        toString (jsonFormat.generate "shortcuts.json" shortcutsConfig);
    }

  ];}
