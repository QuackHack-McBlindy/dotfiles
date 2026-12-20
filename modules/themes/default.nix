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
