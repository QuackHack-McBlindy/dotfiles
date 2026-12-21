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
    ./../../home/hyprland/settings.lua
    ./../../home/hyprland/rules.lua
    ./../../home/hyprland/gaps.lua
    ./../../home/hyprland/animations.lua
    ./../../home/hyprland/keybinds.lua
    ./../../home/hyprland/hyprland.lua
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
      inputs.hyprscreenshot.packages.${pkgs.stdenv.hostPlatform.system}.default
      pkgs.wlogout
      pkgs.wl-clipboard
      pkgs.mako              # notifications
      pkgs.quickshell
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
        '' + builtins.readFile ./../../home/hyprland/hyprland.lua;

        # just in case Hyprland would try to use .conf
        "xdg/hypr/hyprland.conf".text = ''
          source = /etc/xdg/hypr/hyprland.lua
        '';

        # one lua file with desired Nix injected variables
        "xdg/hypr/variables.lua".text = ''
          cursorName = "${config.this.theme.cursorTheme.name}"
          cursorSize = "${toString config.this.theme.cursorTheme.size}"

          HOME         = "~/"
          BROWSER      = "firefox-esr"
          FILE_MANAGER = "thunar"
          TERMINAL     = "ghostty"

          rounding = 10
          rounding_power = 2.5

          gaps_in = 4
          gaps_out = 8

          mod = "SUPER"

          dark_active_border = "rgba(88888888)"
          dark_inactive_border = "rgba(00000088)"
          dark_text_color = "rgb(000000)"
          dark_text_color_inactive = "rgba(ffffff66)"
          dark_group_active_color = "rgba(ffffff66)"
          dark_group_inactive_color = "rgba(00000066)"

          light_active_border="rgb(000000)"
          light_inactive_border="rgba(00000000)"
          light_text_color="rgb(ffffff)"
          light_text_color_inactive="rgba(00000066)"
          light_group_active="rgba(00000066)"
          light_group_inactive="rgba(ffffff66)"

          bell_sound = "${pkgs.kdePackages.ocean-sound-theme}/share/sounds/ocean/stereo/bell.oga"

          screencopy_perms = {"${config.programs.hyprland.portalPackage}/libexec/.xdg-desktop-portal-hyprland-wrapped", "${lib.getExe pkgs.grim}", "${lib.getExe pkgs.wl-screenrec}"}
        '';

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
              path = ${./../../home/.background-image.png}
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
              path = ${./../../home/.background-image.png}
              fit_mode = cover
          }
          splash = false
        '';

        # Hypridle
        "xdg/hypr/hypridle.conf".text = ''
          general {
              lock_cmd = pidof hyprlock || hyprlock
              before_sleep_cmd = loginctl lock-session
              after_sleep_cmd = hyprctl dispatch dpms on
          }

          listener {
              timeout = 600
              on-timeout = loginctl lock-session
              on-resume = hyprctl dispatch dpms on
          }

          listener {
              timeout = 1200
              on-timeout = hyprctl dispatch dpms off
              on-resume = hyprctl dispatch dpms on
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


    # Hyprpaper systemd service
    systemd.user.services.hyprpaper = {
      description = "Hyprpaper wallpaper daemon";
      wantedBy = [ "graphical-session.target" ];
      partOf   = [ "graphical-session.target" ];
      after    = [ "graphical-session.target" ];

      serviceConfig = {
        ExecStart  = "${lib.getExe pkgs.hyprpaper} --config /etc/xdg/hypr/hyprpaper.conf";
        Restart    = "on-failure";
        RestartSec = 2;
      };
    };

  };}
