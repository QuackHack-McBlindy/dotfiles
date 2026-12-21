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

    environment.etc."waybar/duckPCUK.svg".text = ''
      <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 512 512">
        <defs>
          <linearGradient id="duck" x1="0" y1="0" x2="0.8" y2="1">
            <stop offset="0" stop-color="#fff34b"/>
            <stop offset="0.55" stop-color="#ffce00"/>
            <stop offset="1" stop-color="#f79400"/>
          </linearGradient>
          <linearGradient id="puck" x1="0" y1="0" x2="0" y2="1">
            <stop stop-color="#555963"/>
            <stop offset="1" stop-color="#111319"/>
          </linearGradient>
        </defs>

        <path d="M75 310 Q75 275 256 275 Q437 275 437 310
          L437 390 Q437 465 256 465 Q75 465 75 390Z"
          fill="url(#puck)" stroke="#08090d" stroke-width="12"/>

        <ellipse cx="256" cy="310" rx="181" ry="48"
          fill="#30343d" stroke="#08090d" stroke-width="12"/>

        <path d="M90 390 Q256 480 422 390"
          fill="none" stroke="#626773" stroke-width="5"/>

        <path d="M145 290 Q65 260 65 315 Q110 335 164 322Z"
          fill="url(#duck)" stroke="#111" stroke-width="12"/>

        <path d="M105 300
          Q100 215 190 190
          Q225 135 300 150
          Q395 160 410 270
          Q425 300 390 315
          Q300 355 160 330Z"
          fill="url(#duck)" stroke="#111" stroke-width="13"/>

        <path d="M175 235
          Q155 170 200 112
          Q250 55 320 105
          Q375 140 370 210
          Q365 255 325 275
          Q260 300 205 270Z"
          fill="url(#duck)" stroke="#111" stroke-width="13"/>

        <ellipse cx="245" cy="190" rx="20" ry="27" fill="#08090d"/>
        <ellipse cx="325" cy="178" rx="17" ry="23" fill="#08090d"/>
        <circle cx="251" cy="182" r="7" fill="white"/>
        <circle cx="330" cy="171" r="6" fill="white"/>

        <path d="M325 220 Q380 205 405 235
          Q420 255 390 270
          Q345 290 290 267
          Q270 252 290 237Z"
          fill="#ff7415" stroke="#111" stroke-width="11"/>

        <path d="M290 250 Q340 275 395 245"
          fill="none" stroke="#b83d0b" stroke-width="7"/>

        <path d="M200 135 Q225 110 250 110"
          fill="none" stroke="#fff9bd" stroke-width="9"
          stroke-linecap="round"/>

        <path d="M140 290 Q165 305 190 305"
          fill="none" stroke="#fff9bd" stroke-width="8"
          stroke-linecap="round"/>
      </svg>
    '';

    environment.systemPackages = [
      pkgs.waybar
      pkgs.waybar
      pkgs.wofi
      pkgs.fd
      pkgs.xdg-utils
    ];

    file.".config/waybar/config" = builtins.toJSON {
      layer    = "top";
      position = "top";
      height   = 32;
      spacing  = 8;


      modules-left   = [
        "hyprland/workspaces"
        "custom/new-workspace"
        "custom/blank"
        "custom/blank"
        "custom/blank"
        "custom/separator"
        "custom/launcher"
        "custom/search"
        "custom/separator"

      ];
      modules-center = [
        "custom/mako-history"
      ];
      modules-right  = [
        "custom/separator"
        "custom/transport"
        "custom/weather"
        "custom/separator"
        "custom/duckpuck"
        "custom/zigduck"
        "custom/separator"
        "custom/vpn"
        "network"
        "custom/separatoor"
        "custom/mic"
        "pulseaudio"
        "custom/separator"
        "clock"
        "custom/separator"
        "custom/power"
      ];


      # 🦆 says ⮞ WORKSPACES
      "hyprland/workspaces" = {
        disable-scroll = true;
        all-outputs    = true;
        format         = "{name}";
        on-click       = "activate";
      };


      # 🦆 says ⮞ NEW WORKSPACE
      "custom/new-workspace" = {
        exec        = "printf '+'";
        format      = "{}";
        on-click    = "hyprctl dispatch workspace e+1";
        tooltip     = true;
      };

      # 🦆 says ⮞ BLANK
      "custom/blank" = {
        exec    = "printf '   '";
        format  = "{}";
        tooltip = false;
      };

      # 🦆 says ⮞ SEPARATOR
      "custom/separator" = {
        exec    = "printf '│'";
        format  = "{}";
        tooltip = false;
      };

      # 🦆 says ⮞ LAUNCHER
      "custom/launcher" = {
        exec        = "echo '󰀻'";
        format      = "{}";
        on-click    = "${pkgs.wofi}/bin/wofi --show drun";
        tooltip     = true;
      };


      # 🦆 says ⮞ SEARCH
      "custom/search" = {
        exec        = "echo '󰍉 Search ..'";
        format      = "{}";
        on-click    = "${pkgs.writeShellScript "waybar-search" ''
          result=$(${pkgs.fd}/bin/fd \
            --type f \
            --hidden \
            --exclude .git \
            --exclude node_modules \
            --exclude .cache \
            --absolute-path \
            --max-depth 6 \
            . "$HOME" 2>/dev/null | \
            ${pkgs.wofi}/bin/wofi --dmenu \
              --prompt "Search.." \
              --width 900 \
              --insensitive)
          [ -n "$result" ] && ${pkgs.xdg-utils}/bin/xdg-open "$result"
        ''}";
        tooltip     = true;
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


      # 🦆 says ⮞ TRANSPORT
      "custom/transport" = {
        exec        = "printf '󰚌'";
        format      = "{}";
        tooltip     = true;
      };


      "custom/weather" = {
        exec = "${pkgs.writeShellScript "waybar-weather" ''
          weather=$(${pkgs.curl}/bin/curl -fsS --connect-timeout 5 --max-time 10 \
            'https://wttr.in/Ume%C3%A5?format=%c+%t' 2>/dev/null) || weather=""
          [ -z "$weather" ] && weather="--"
          case "$weather" in
            *"Unknown location"*|*"rate limited"*) weather="--" ;;
          esac
          printf '{"text":"󰖐 %s","tooltip":"%s"}\n' "$weather" "$weather"
        ''}";
        return-type = "json";
        format      = "{}";
        interval    = 120;
      };

      # 🦆🏒 says ⮞ DUCKPUCK
      "custom/duckpuck" = {
        exec       = "echo '🏒'";
        return-type = "text";
        format      = "{}";
        on-click    = "duckPUCK";
        tooltip     = true;
        interval    = "once";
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
        format-ethernet     = "󰈀 Ethernet";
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


      # 🦆 says ⮞ POWER
      "custom/power" = {
        exec        = "printf '󰐥'";
        format      = "{}";
        on-click    = "${pkgs.wlogout}/bin/wlogout";
        tooltip     = false;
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

      #custom-weather {
        padding: 0 10px;
        color: #89dceb;
      }

      #custom-weather:hover {
        background-color: rgba(137, 220, 235, 0.2);
      }

      #custom-launcher {
        padding: 0 10px;
        color: #89b4fa;
        font-size: 15px;
      }
      #custom-launcher:hover {
        background-color: rgba(137, 180, 250, 0.2);
      }

      #custom-search {
        padding: 0 12px;
        margin: 4px 8px;
        background-color: rgba(137, 220, 235, 0.12);
        border: 1px solid rgba(137, 220, 235, 0.30);
        border-radius: 4px;
        color: #89dceb;
        min-width: 140px;
      }
      #custom-search:hover {
        background-color: rgba(137, 220, 235, 0.25);
      }

      #custom-separator {
        padding: 0 8px;
        color: #6c7086;
      }

      #custom-transit {
        padding: 0 8px;
        color: #94e2d5;
      }
      #custom-transit:hover {
        background-color: rgba(148, 226, 213, 0.2);
      }

      #custom-power {
        padding: 0 10px;
        color: #f38ba8;
        font-size: 15px;
      }
      #custom-power:hover {
        background-color: rgba(243, 139, 168, 0.25);
      }
    '';

  };}
