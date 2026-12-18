# dotfiles/modules/programs/waybar.nix ⮞ https://github.com/quackhack-mcblindy/dotfiles
# » ★ QuackHack-McBLindy.com ★ «
# ★ ─────────────────────────────────────────────────────────────────────── ★
{ # 🦆 says ⮞ waybar config files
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
      modules-center = [ "custom/mako-history" ];
      modules-right  = [ "custom/zigduck" "custom/vpn" "network" "custom/mic" "pulseaudio" "clock" ];

      # 🦆 says ⮞ WORKSPACES
      "hyprland/workspaces" = {
        disable-scroll = true;
        all-outputs    = true;
        format         = "{name}";
        on-click       = "activate";
      };


      # 🦆 says ⮞ DESKTOP NOTIFICATIONS
      "custom/mako-history" = {
        exec = "${pkgs.writeShellScript "waybar-mako-history" ''
          count=$(${pkgs.mako}/bin/makoctl history | ${pkgs.gnugrep}/bin/grep -c '^Notification')
          printf '{"text":"󰂚 %s","tooltip":"Mako history: %s"}\n' "$count" "$count"
        ''}";
        return-type = "json";
        format = "{}";

        # 🦆 says ⮞ rerun all notifications
        on-click = "${pkgs.writeShellScript "waybar-mako-restore" ''
          for ((i=0; i<$(${pkgs.mako}/bin/makoctl history | ${pkgs.gnugrep}/bin/grep -c        '^Notification'); i++)); do
            ${pkgs.mako}/bin/makoctl restore
          done
        ''}";

        # 🦆 says ⮞ clear all notifications
        on-click-right = "${pkgs.writeShellScript "waybar-mako-clear" ''
          ${pkgs.mako}/bin/makoctl dismiss --all --no-history
          ${pkgs.procps}/bin/pkill mako
          ${pkgs.mako}/bin/mako &
        ''}";

        interval = 5;
      };


      # 🦆 says ⮞ ZIGDUCK (with notifications)
      "custom/zigduck" = {
        exec = "${pkgs.writeShellScript "waybar-zigduck" ''
          count=$(zigduck-cli --get-notify 2>/dev/null | ${pkgs.jq}/bin/jq 'length' 2>/dev/null)
          [ -z "$count" ] && count=0

          img='🦆'

          if [ "$count" -gt 0 ]; then
            badge="<span background='#e64553' foreground='#ffffff' rise='6000' size='small'> $count </span>"
          else
            badge=""
          fi

          printf '{"text":"%s%s","tooltip":"Zigduck notifications: %s"}\n' "$img" "$badge" "$count"
        ''}";
        return-type = "json";
        format      = "{}";
        on-click    = "zigduck-qt";
        tooltip     = true;
        interval    = 10;
      };


      # 🦆 says ⮞ VPN TOGGLE
      "custom/vpn" = {
        exec = "${pkgs.writeShellScript "waybar-vpn-state" ''
          ip=${pkgs.iproute2}/bin/ip

          ifaces=$($ip -o link show type wireguard 2>/dev/null | awk -F': ' '{print $2}')

          if [ -n "$ifaces" ]; then
            first=$(printf '%s\n' "$ifaces" | head -n1)
            printf '{"text":"󰦝","alt":"up","class":"connected","tooltip":"VPN Connected (%s)"}\n' "$first"
          else
            printf '%s\n' '{"text":"󰦞","alt":"down","class":"disconnected","tooltip":"VPN Disconnected"}'
          fi
        ''}";
        return-type = "json";
        format      = "{}";
        on-click    = "yo vpn";
        tooltip     = true;
        interval    = 5;
      };


      # 🦆 says ⮞ NETWORK CONNECTIVITY
      network = {
        format-wifi         = "󰤨 {essid}";
        format-ethernet     = "󰈀";
        format-disconnected = "󰤭 Offline";
        on-click            = "nm-connection-editor";
      };


      # 🦆 says ⮞ MICROPHONE
      "custom/mic" = {
        exec = "${pkgs.writeShellScript "waybar-mic" ''
          wpctl=${pkgs.wireplumber}/bin/wpctl

          if $wpctl get-volume @DEFAULT_AUDIO_SOURCE@ 2>/dev/null | grep -q MUTED; then
            printf '{"text":"󰍭","tooltip":"Microphone muted","class":"muted"}\n'
          else
            printf '{"text":"󰍬","tooltip":"Microphone active","class":"active"}\n'
          fi
        ''}";
        return-type = "json";
        format      = "{}";
        on-click    = "${pkgs.wireplumber}/bin/wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle";
        interval    = 2;
      };


      # 🦆 says ⮞ SPEAKER
      pulseaudio = {
        format       = "{icon} {volume}%";
        format-muted = "{icon}";
        format-icons = [ "󰕿" "󰖀" "󰕾" ];

        on-scroll-up   = "wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%+";
        on-scroll-down = "wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-";
        on-click       = "wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle";
      };


      # 🦆 says ⮞ TIME
      clock = {
        format         = "{:%H:%M}";
        format-alt     = "{:%d/%m/%Y}";
        tooltip-format = "{:%A, %d %B %Y}";
      };
    };


    # 🦆 says ⮞ CSS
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
        border-bottom: 2px solid #35d875;

        box-shadow:
          0 3px 5px  rgba(53, 216, 117, 0.95),
          0 8px 12px rgba(53, 216, 117, 0.75),
          0 15px 25px rgba(53, 216, 117, 0.55),
          0 25px 40px rgba(40, 180, 90, 0.35),
          0 40px 65px rgba(31, 140, 70, 0.20);
      }

      #custom-zigduck { padding: 0 6px; }

      #custom-mic { padding: 0 10px; }
      #custom-mic.muted  { color: #f38ba8; }
      #custom-mic.active { color: #a6e3a1; }

      #custom-mako-history {
        padding: 0 10px;
        color: #cdd6f4;
      }

      #custom-mako-history:hover {
        background-color: rgba(137, 180, 250, 0.2);
      }

      #workspaces button:nth-child(1) { background-color: #f38ba8; color: #1e1e2e; }
      #workspaces button:nth-child(2) { background-color: #fab387; color: #1e1e2e; }
      #workspaces button:nth-child(3) { background-color: #f9e2af; color: #1e1e2e; }
      #workspaces button:nth-child(4) { background-color: #a6e3a1; color: #1e1e2e; }
      #workspaces button:nth-child(5) { background-color: #94e2d5; color: #1e1e2e; }
      #workspaces button:nth-child(6) { background-color: #89dceb; color: #1e1e2e; }
      #workspaces button:nth-child(7) { background-color: #89b4fa; color: #1e1e2e; }
      #workspaces button:nth-child(8) { background-color: #cba6f7; color: #1e1e2e; }

      #workspaces button { padding: 0 8px; }
      #workspaces button.active { background-color: #89b4fa; color: #1e1e2e; font-weight: bold; }

      #clock, #battery, #network, #cpu, #memory, #pulseaudio, #tray, #custom-vpn { padding: 0 10px; }

      #custom-vpn.connected {
        color: #a6e3a1;
      }

      #custom-vpn.disconnected {
        color: #f38ba8;
      }

      #pulseaudio {
        color: #a6e3a1;
      }

      #pulseaudio.muted {
        color: #f38ba8;
      }
    '';

  };}
