# dotfiles/modules/programs/hyprland.nix ⮞ https://github.com/quackhack-mcblindy/dotfiles
# » ★ QuackHack-McBLindy.com ★ «
# ★ ─────────────────────────────────────────────────────────────────────── ★
{ # 🦆 duck say ⮞ Hyprland / Hyprpaper / Hyprlock / Hypridle and so on...
  config,
  lib,
  pkgs,
  ...
}: let

in {

  config = lib.mkIf (lib.elem "hypr" config.this.host.modules.programs) {
    security.pam.services.hyprlock = {};


    # cioy lua files into etc
    environment.etc =
      let
        lua = [
          ./../../home/hyprland/animations.lua
          ./../../home/hyprland/keybinds.lua
          ./../../home/hyprland/settings.lua
        ];
      in
      builtins.listToAttrs (
        map (e: {
          name = "xdg/hypr/${lib.baseNameOf e}";
          value = { source = e; };
        }) lua
      ) // {

        # point to nix generated lua files
        "xdg/hypr/hyprland.lua".text = ''
          package.path = "/etc/xdg/hypr/?.lua;/etc/xdg/hypr/?/init.lua;" .. package.path
        '' + builtins.readFile ./../../home/hyprland/hyprland.lua;

        "xdg/hypr/hyprland.conf".text = ''
          source = /etc/xdg/hypr/hyprland.lua
        '';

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
              hide_cursor = true
              no_fade_in = false
          }

          background {
              monitor =
              path = ${./../../home/.background-image.png}
              blur_passes = 3
              blur_size = 8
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
              position = 0, 30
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

      };


    environment.variables = {
      XDG_CURRENT_DESKTOP = "hyprland";
      XDG_SESSION_DESKTOP = "hyprland";
      XCURSOR_THEME       = config.this.theme.cursorTheme.name;
      XCURSOR_SIZE        = toString config.this.theme.cursorTheme.size;
      HYPRCURSOR_THEME    = config.this.theme.cursorTheme.name;
      HYPRCURSOR_SIZE     = toString config.this.theme.cursorTheme.size;
    };


    environment.systemPackages = [
      pkgs.hyprland
      pkgs.hyprland-guiutils
      pkgs.hyprpaper
      pkgs.wlogout
      pkgs.wl-clipboard
      pkgs.waybar
      pkgs.vicinae
      config.this.theme.cursorTheme.package
      config.this.theme.iconTheme.package
    ] ++ config.this.theme.fonts.packages;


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


    # skip login prompt go straight to hyprlock
    services = {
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

    # dynamic magnification for tilling
    systemd.user.services.hypr-magnifier-toggle = {
      description = "Hyprland magnifier toggle based on tiling layout";
      wantedBy = [ "graphical-session.target" ];
      partOf   = [ "graphical-session.target" ];
      after    = [ "graphical-session.target" ];

      path = with pkgs; [
        hyprland
        jq
        socat
        coreutils
      ];

      serviceConfig = {
        Type      = "simple";
        ExecStart = "${pkgs.writeShellScript "hypr-magnifier-toggle" ''
          set -u

          SOCKET="''${XDG_RUNTIME_DIR}/hypr/''${HYPRLAND_INSTANCE_SIGNATURE}/.socket2.sock"

          on_tiling_view()    { ${pkgs.hypr_magnifier}/bin/hypr-magnifier set-zoom 1; }
          on_no_tiling_view() { ${pkgs.hypr_magnifier}/bin/hypr-magnifier set-zoom 3; }

          tiling_view_state() {
              local ws_id
              ws_id=$(hyprctl activeworkspace -j | jq -r '.id') || return 1
              hyprctl clients -j | jq -r --argjson ws "$ws_id" '
                  [ .[]
                    | select(.workspace.id == $ws
                             and .mapped == true
                             and (.hidden  | not)
                             and (.floating| not))
                  ] as $tiled
                  | if (($tiled | length) > 1)
                       and ($tiled | any(.fullscreen != 0) | not)
                    then "1" else "0" end
              '
          }

          prev=""
          sync_state() {
              local cur
              cur=$(tiling_view_state) || return
              [ "$cur" = "$prev" ] && return
              if [ "$cur" = "1" ]; then on_tiling_view; else on_no_tiling_view; fi
              prev="$cur"
          }

          sync_state

          while IFS= read -r line; do
              case "''${line%%>>*}" in
                  openwindow|closewindow|fullscreen|workspace|\
                  movewindow|movewindowv2|changefloatingmode|\
                  createworkspace|destroyworkspace)
                      sync_state
                      ;;
              esac
          done < <(socat -u UNIX-CONNECT:"$SOCKET" STDOUT)
        ''}";
        Restart    = "always";
        RestartSec = 2;
      };
    };

  };}
