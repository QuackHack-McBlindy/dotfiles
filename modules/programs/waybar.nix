# dotfiles/modules/programs/waybar.nix ⮞ https://github.com/quackhack-mcblindy/dotfiles
# » ★ QuackHack-McBLindy.com ★ «
# ★ ─────────────────────────────────────────────────────────────────────── ★
{ # 🦆 duck say ⮞ waybar config files
  config,
  lib,
  pkgs,
  ...
}: let

in {

  config = lib.mkIf (lib.elem "hypr" config.this.host.modules.programs) {

    environment.systemPackages = [
      pkgs.waybar
    ];

    file.".config/waybar/config" = builtins.toJSON {
      layer    = "top";
      position = "top";
      height   = 32;
      spacing  = 8;

      modules-left   = [ "hyprland/workspaces" ];
      modules-center = [ ];
      modules-right  = [ "custom/vpn" "network" "pulseaudio" "clock" ];

      "hyprland/workspaces" = {
        disable-scroll = true;
        all-outputs    = true;
        format         = "{name}";
        on-click       = "activate";
      };

      "custom/vpn" = {
        exec = "${pkgs.writeShellScript "waybar-vpn-state" ''
          ip=${pkgs.iproute2}/bin/ip

          ifaces=$($ip -o link show type wireguard 2>/dev/null | awk -F': ' '{print $2}')

          if [ -n "$ifaces" ]; then
            first=$(printf '%s\n' "$ifaces" | head -n1)
            printf '{"text":"󰦝","alt":"up","tooltip":"VPN Connected (%s)"}\n' "$first"
          else
            printf '%s\n' '{"text":"󰦞","alt":"down","tooltip":"VPN Disconnected"}'
          fi
        ''}";
        return-type = "json";
        format      = "{}";
        on-click    = "yo vpn";
        tooltip     = true;
        interval    = 5;
      };

      clock = {
        format         = "{:%H:%M}";
        format-alt     = "{:%d/%m/%Y}";
        tooltip-format = "{:%A, %d %B %Y}";
      };

      network = {
        format-wifi         = "󰤨 {essid}";
        format-ethernet     = "󰈀";
        format-disconnected = "󰤭 Offline";
        on-click            = "nm-connection-editor";
      };

      pulseaudio = {
        format       = "{icon} {volume}%";
        format-muted = "󰝟";
        format-icons = [ "󰕿" "󰖀" "󰕾" ];
        on-scroll-up   = "wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%+";
        on-scroll-down = "wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-";
        on-click       = "wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle";
      };
    };

    file.".config/waybar/style.css" = ''
      * {
        font-family: "JetBrainsMono Nerd Font", monospace;
        font-size: 13px;
        border: none;
        border-radius: 0;
      }

      window#waybar {
        background-color: #1e1e2e;
        color: #cdd6f4;
        border: 1px solid #1f4d2e;

        box-shadow:
          0 0 3px 1px rgba(53, 216, 117, 1.0),
          0 0 8px 3px rgba(53, 216, 117, 0.95),
          0 0 16px 5px rgba(40, 180, 90, 0.75),
          0 0 28px 8px rgba(31, 140, 70, 0.55),
          inset 0 0 8px rgba(53, 216, 117, 0.25);
      }

      #workspaces button { padding: 0 8px; color: #cdd6f4; }
      #workspaces button.active { background-color: #89b4fa; color: #1e1e2e; }
      #clock, #battery, #network, #cpu, #memory, #pulseaudio, #tray, #custom-vpn { padding: 0 10px; }
    '';

  };}
