# dotfiles/options/kitty.nix ⮞ https://github.com/quackhack-mcblindy/dotfiles
# » ★ QuackHack-McBLindy.com ★ «
{
  config,
  lib,
  pkgs,
  ...
} : let

  cfg = config.programs.kitty;
  cfgTheme = config.programs.kitty.theme;
  inherit (lib)
    mkOption mkEnableOption mkIf mkMerge types mkDefault
    concatStringsSep mapAttrsToList optional concatLists filter;

  renderValue = v:
    if builtins.isBool v then (if v then "yes" else "no")
    else if builtins.isFloat v then
      let s = toString v; in
      if builtins.match ".*\\.[0-9]+" s != null then s else "${s}.0"
    else toString v;

  renderSettings = settings:
    concatStringsSep "\n" (
      mapAttrsToList (k: v: "${k} ${renderValue v}") settings
    );

  renderMaps = maps:
    concatStringsSep "\n" (
      concatLists (mapAttrsToList (key: actions:
        map (action: "map ${key} ${action}") actions) maps)
    );

  renderMouseMaps = maps:
    concatStringsSep "\n" (
      concatLists (mapAttrsToList (key: actions:
        map (action: "mouse_map ${key} ${action}") actions
      ) maps)
    );

  confText =
    let
      s = renderSettings cfg.settings;
      m = renderMaps cfg.maps;
      mm = renderMouseMaps cfg.mouseMaps;
    in
      concatStringsSep "\n" (filter (x: x != "") [ s m mm ]) + "\n";

  renderOpenActions = blocks:
    concatStringsSep "\n\n" (map (concatStringsSep "\n") blocks) + "\n";

  hexColor = types.addCheck types.str
    (s: builtins.match "#[0-9a-fA-F]{6}" s != null);

  hexOrSystem = types.addCheck types.str
    (s: s == "system" || builtins.match "#[0-9a-fA-F]{6}" s != null);

  mkColorOpt = default: description: mkOption {
    type = types.nullOr hexColor;
    default = default;
    inherit description;
  };

  mkTitlebarOpt = default: description: mkOption {
    type = types.nullOr hexOrSystem;
    default = default;
    inherit description;
  };

  opt = k: v: optional (v != null) "${k} ${v}";

  themeLines =
    opt "foreground"            cfgTheme.foreground
    ++ opt "background"         cfgTheme.background
    ++ opt "selection_foreground" cfgTheme.selection.foreground
    ++ opt "selection_background" cfgTheme.selection.background
    ++ opt "cursor"             cfgTheme.cursor.color
    ++ opt "cursor_text_color"  cfgTheme.cursor.textColor
    ++ opt "url_color"          cfgTheme.urlColor
    ++ opt "active_border_color"   cfgTheme.borders.active
    ++ opt "inactive_border_color" cfgTheme.borders.inactive
    ++ opt "bell_border_color"     cfgTheme.borders.bell
    ++ opt "wayland_titlebar_color" cfgTheme.titlebar.wayland
    ++ opt "macos_titlebar_color"   cfgTheme.titlebar.macos
    ++ opt "active_tab_foreground"   cfgTheme.tabBar.activeForeground
    ++ opt "active_tab_background"   cfgTheme.tabBar.activeBackground
    ++ opt "inactive_tab_foreground" cfgTheme.tabBar.inactiveForeground
    ++ opt "inactive_tab_background" cfgTheme.tabBar.inactiveBackground
    ++ opt "tab_bar_background"      cfgTheme.tabBar.background
    ++ opt "mark1_foreground" cfgTheme.marks.mark1.foreground
    ++ opt "mark1_background" cfgTheme.marks.mark1.background
    ++ opt "mark2_foreground" cfgTheme.marks.mark2.foreground
    ++ opt "mark2_background" cfgTheme.marks.mark2.background
    ++ opt "mark3_foreground" cfgTheme.marks.mark3.foreground
    ++ opt "mark3_background" cfgTheme.marks.mark3.background
    ++ opt "color0"  cfgTheme.colors.normal.black
    ++ opt "color1"  cfgTheme.colors.normal.red
    ++ opt "color2"  cfgTheme.colors.normal.green
    ++ opt "color3"  cfgTheme.colors.normal.yellow
    ++ opt "color4"  cfgTheme.colors.normal.blue
    ++ opt "color5"  cfgTheme.colors.normal.magenta
    ++ opt "color6"  cfgTheme.colors.normal.cyan
    ++ opt "color7"  cfgTheme.colors.normal.white
    ++ opt "color8"  cfgTheme.colors.bright.black
    ++ opt "color9"  cfgTheme.colors.bright.red
    ++ opt "color10" cfgTheme.colors.bright.green
    ++ opt "color11" cfgTheme.colors.bright.yellow
    ++ opt "color12" cfgTheme.colors.bright.blue
    ++ opt "color13" cfgTheme.colors.bright.magenta
    ++ opt "color14" cfgTheme.colors.bright.cyan
    ++ opt "color15" cfgTheme.colors.bright.white;

  themeText = concatStringsSep "\n" themeLines + "\n";

in {

  options.programs.kitty = {
    enable = mkEnableOption "kitty configuration";

    settings = mkOption {
      type = types.attrsOf (types.either
        (types.either types.str types.float)
        (types.either types.int types.bool));
      default = {};
      description = "Regular `key value` settings in kitty.conf.";
    };

    maps = mkOption {
      type = types.attrsOf (types.listOf types.str);
      default = {};
      description = "Keybindings: attrset from key-combo to list of actions.";
    };

    mouseMaps = mkOption {
      type = types.attrsOf (types.listOf types.str);
      default = {};
      description = ''
        Mouse bindings: attrset from mouse button and event to list of actions.
        Generates mouse_map directives in kitty.conf.
      '';
    };

    openActions = mkOption {
      type = types.listOf (types.listOf types.str);
      default = [];
      description = "open-actions.conf blocks; each inner list is one block of lines.";
    };

    kittens = mkOption {
      type = types.attrsOf types.lines;
      default = {};
      description = ''
        Custom kittens: attrset from kitten name (without .py) to Python source.
        Written to ~/.config/kitty/kitty/<name>.py and runnable as
        `kitty +kitten <name>`.
      '';
    };


    theme = {
      enable = mkEnableOption "kitty theme.conf generation";

      foreground = mkColorOpt "#CDD6F4" "Default text color.";
      background = mkColorOpt "#1E1E2E" "Default background color.";

      selection = {
        foreground = mkColorOpt "#1E1E2E" "Selection text color.";
        background = mkColorOpt "#F5E0DC" "Selection background color.";
      };

      cursor = {
        color     = mkColorOpt "#F5E0DC" "Cursor color.";
        textColor = mkColorOpt "#1E1E2E" "Text color under cursor.";
      };

      urlColor = mkColorOpt "#B4BEFE" "URL underline color when hovering.";

      borders = {
        active   = mkColorOpt "#CBA6F7" "Active window border color.";
        inactive = mkColorOpt "#8E95B3" "Inactive window border color.";
        bell     = mkColorOpt "#EBA0AC" "Bell border color.";
      };

      titlebar = {
        wayland = mkTitlebarOpt "system" "Wayland titlebar color ('system' or #RRGGBB).";
        macos   = mkTitlebarOpt "system" "macOS titlebar color ('system' or #RRGGBB).";
      };

      tabBar = {
        activeForeground   = mkColorOpt "#11111B" "Active tab text color.";
        activeBackground   = mkColorOpt "#CBA6F7" "Active tab background.";
        inactiveForeground = mkColorOpt "#CDD6F4" "Inactive tab text color.";
        inactiveBackground = mkColorOpt "#181825" "Inactive tab background.";
        background         = mkColorOpt "#11111B" "Tab bar background.";
      };

      marks = {
        mark1 = {
          foreground = mkColorOpt "#1E1E2E" "Mark 1 text color.";
          background = mkColorOpt "#87B0F9" "Mark 1 background.";
        };
        mark2 = {
          foreground = mkColorOpt "#1E1E2E" "Mark 2 text color.";
          background = mkColorOpt "#CBA6F7" "Mark 2 background.";
        };
        mark3 = {
          foreground = mkColorOpt "#1E1E2E" "Mark 3 text color.";
          background = mkColorOpt "#74C7EC" "Mark 3 background.";
        };
      };

      colors = {
        normal = {
          black   = mkColorOpt "#43465A" "color0";
          red     = mkColorOpt "#F38BA8" "color1";
          green   = mkColorOpt "#A6E3A1" "color2";
          yellow  = mkColorOpt "#F9E2AF" "color3";
          blue    = mkColorOpt "#87B0F9" "color4";
          magenta = mkColorOpt "#F5C2E7" "color5";
          cyan    = mkColorOpt "#94E2D5" "color6";
          white   = mkColorOpt "#CDD6F4" "color7";
        };
        bright = {
          black   = mkColorOpt "#43465A" "color8";
          red     = mkColorOpt "#F38BA8" "color9";
          green   = mkColorOpt "#A6E3A1" "color10";
          yellow  = mkColorOpt "#F9E2AF" "color11";
          blue    = mkColorOpt "#87B0F9" "color12";
          magenta = mkColorOpt "#F5C2E7" "color13";
          cyan    = mkColorOpt "#94E2D5" "color14";
          white   = mkColorOpt "#A1A8C9" "color15";
        };
      };
    };
  };

  config = mkMerge [
    (mkIf cfg.enable {
      environment.systemPackages = [ pkgs.kitty ];
      file.".config/kitty/kitty.conf" = confText;
      file.".config/kitty/open-actions.conf" = renderOpenActions cfg.openActions;
    })
    (mkIf cfgTheme.enable {
      file.".config/kitty/theme.conf" = themeText;
    })

    (mkIf (cfg.enable && cfg.kittens != {}) {
      file = lib.mapAttrs' (name: content:
        lib.nameValuePair
          ".config/kitty/${lib.removeSuffix ".py" name}.py"
          content
      ) cfg.kittens;
    })

  ];}
