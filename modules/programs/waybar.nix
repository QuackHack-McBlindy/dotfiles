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
        exec = ''sh -c 'cat "''${XDG_STATE_HOME:-$HOME/.local/state}/wireguard/state.json" 2>/dev/null || echo "{\"text\":\"\",\"alt\":\"down\",\"tooltip\":\"VPN Disconnected\"}"' '';
        return-type  = "json";
        format       = "{icon}";
        format-icons = {
          up   = "󰦝";
          down = "󰦞";
        };
        on-click = ''sh -c 'if ip link show type wireguard 2>/dev/null | grep -q wireguard; then yo vpn down hide; else yo vpn up hide; fi' '';
        tooltip  = true;
        interval = 5;
      };

      clock = {
        format         = "{:%H:%M}";
        format-alt     = "{:%d/%m/%Y}";
        tooltip-format = "{:%A, %d %B %Y}";
      };

      network = {
        format-wifi         = "🌐 {essid}";
        format-ethernet     = "🌐";
        format-disconnected = "Offline";
        on-click            = "nm-connection-editor";
      };

      pulseaudio = {
        format         = "🔊 {volume}%";
        format-muted   = "🔇";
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
      window#waybar { background-color: #1e1e2e; color: #cdd6f4; }
      #workspaces button { padding: 0 8px; color: #cdd6f4; }
      #workspaces button.active { background-color: #89b4fa; color: #1e1e2e; }
      #clock, #battery, #network, #cpu, #memory, #pulseaudio, #tray, #custom-vpn { padding: 0 10px; }
    '';

  };}
