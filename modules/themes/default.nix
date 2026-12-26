# dotfiles/modules/themes/default.nix ⮞ https://github.com/quackhack-mcblindy/dotfiles
{ # 🦆 duck say ⮞ declarative global theme settings
  lib,
  config,
  pkgs,
  ...
} : with lib;
let
  cfg = config.this.theme;
  themePath = ./css + "/${cfg.name}";

  wallustConfig = ''
    backend = "full"
    color_space = "lab"
    palette = "softdark"
    check_contrast = true
    threshold = 20

    [[entry]]
    src = "kitty.conf"
    dst = "~/.config/kitty/current-theme.conf"

    [[entry]]
    src = "theme.lua"
    dst = "~/.config/hypr/theme.lua"
  '';

  kittyTemplate = ''
    background              {{ background }}
    foreground              {{ foreground }}
    cursor                  {{ cursor }}
    cursor_text_color       {{ background }}
    selection_foreground    {{ background }}
    selection_background    {{ cursor }}
    url_color               {{ color6 }}

    active_border_color     {{ color5 }}
    inactive_border_color   {{ color8 }}
    bell_border_color       {{ color3 }}

    active_tab_foreground   {{ background }}
    active_tab_background   {{ color3 }}
    inactive_tab_foreground {{ color7 }}
    inactive_tab_background {{ color8 }}
    tab_bar_background      {{ background }}

    color0  {{ color0 }}
    color8  {{ color8 }}
    color1  {{ color1 }}
    color9  {{ color9 }}
    color2  {{ color2 }}
    color10 {{ color10 }}
    color3  {{ color3 }}
    color11 {{ color11 }}
    color4  {{ color4 }}
    color12 {{ color12 }}
    color5  {{ color5 }}
    color13 {{ color13 }}
    color6  {{ color6 }}
    color14 {{ color14 }}
    color7  {{ color7 }}
    color15 {{ color15 }}
  '';
in {

  # 🦆 duck say ⮞ Configuration
  config = mkMerge [
    {

      # 🦆 duck say ⮞ Font configuration
      fonts = {
        packages = mkIf (cfg.fonts.packages != []) cfg.fonts.packages;
        fontconfig = {
          enable = true;
          defaultFonts = {
            sansSerif = [ cfg.fonts.system ];
            monospace = [ cfg.fonts.monospace ];
          };
        };
      };

    }

    (mkIf (cfg.wallpaper != null && cfg.wallpaper != "") {
      environment.systemPackages = [ pkgs.wallust ];
      environment.etc."wallust/wallust.toml".text    = wallustConfig;
      environment.etc."wallust/templates/kitty.conf".text = kittyTemplate;
      systemd.user.services.wallust = {
        description = "Wallust — generate terminal palette from wallpaper";
        wantedBy = [ "default.target" ];
        serviceConfig = {
          Type  = "oneshot";
          ExecStart = "${pkgs.wallust}/bin/wallust -d /etc/wallust run ${cfg.wallpaper}";
          RemainAfterExit = true;
        };
      };
    })


    (mkIf (cfg.iconTheme != {}) {
      # 🦆 duck say ⮞ Icon theme configuration
      environment.systemPackages = [ cfg.iconTheme.package ];
      programs.dconf.profiles.user.databases = [{
        settings = {
          "org/gnome/desktop/interface" = {
            icon-theme = cfg.iconTheme.name;
          };
        };
      }];
    })

    (mkIf (cfg.cursorTheme != {}) {
      # 🦆 duck say ⮞ Cursor theme configuration
      environment.systemPackages = [ cfg.cursorTheme.package ];
      environment.sessionVariables = {
        XCURSOR_THEME = cfg.cursorTheme.name;
        XCURSOR_SIZE = toString cfg.cursorTheme.size;
      };
      programs.dconf.profiles.user.databases = [{
        settings = {
          "org/gnome/desktop/interface" = {
            cursor-theme = cfg.cursorTheme.name;
          };
        };
      }];
    })

  ];}
