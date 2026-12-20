# dotfiles/bin/network/vpn.nix ⮞ https://github.com/quackhack-mcblindy/dotfiles
#  » ★ QuackHack-McBLindy.com ★ «
{
  self,
  lib,
  config,
  pkgs,
  ...
} : let
  nmcli = "${pkgs.networkmanager}/bin/nmcli";
in {
  yo.scripts.wifi = {
    description =  "WiFi controller via nmcli.";
    category = "🌐 Networking";
    parameters = [
      { name = "ssid";   description = "SSID to connect to"; default = "pungkula5-guest"; }
      { name = "password"; description = "Password to use"; optional = true; }
      { name = "passwordFile"; description = "Passwordfile to use"; type = "path"; optional = true; }
      { name = "scan"; description = "Scan for available networks"; type = "bool"; optional = true; }
      { name = "list"; description = "List available devices"; type = "bool"; optional = true; }

    ];
    code = ''

      NMCLI="${nmcli}"

      ACTION="''${action:-status}"
      SSID="''${ssid:-}"
      PASSWORD="''${password:-}"
      PASSWORD_FILE="''${passwordFile:-}"
      SCAN="''${scan:-false}"


      if ! "$NMCLI" general status >/dev/null 2>&1; then
        echo "Error: NetworkManager is unavailable." >&2
        exit 1
      fi

      if [ "$SCAN" = "true" ]; then
        ACTION="scan"
      fi

      case "$ACTION" in

        up)
          if [ -z "$SSID" ]; then
            echo "Error: SSID is required." >&2
            exit 1
          fi


          if [ -n "$PASSWORD_FILE" ]; then
            if [ ! -r "$PASSWORD_FILE" ]; then
              echo "Error: Cannot read password file." >&2
              exit 1
            fi

            PASSWORD="$(cat -- "$PASSWORD_FILE")"
          fi

          "$NMCLI" radio wifi on

          echo "Connecting to: $SSID"

          if [ -n "$PASSWORD" ]; then
            "$NMCLI" device wifi connect "$SSID" password "$PASSWORD"
          else
            "$NMCLI" device wifi connect "$SSID"
          fi
          ;;

        down)
          "$NMCLI" radio wifi off
          echo "WiFi disabled."
          ;;

        toggle)
          if [ "$("$NMCLI" -t -f WIFI radio)" = "enabled" ]; then
            "$NMCLI" radio wifi off
            echo "WiFi disabled."
          else
            "$NMCLI" radio wifi on
            echo "WiFi enabled."
          fi
          ;;

        list)
          "$NMCLI" device wifi list --rescan yes
          ;;

        status)
          echo "WiFi radio:"
          "$NMCLI" -f WIFI radio

          echo
          echo "WiFi devices:"
          "$NMCLI" -f DEVICE,TYPE,STATE,CONNECTION device status

          echo
          echo "Active connections:"
          "$NMCLI" -f NAME,TYPE,DEVICE connection show --active
          ;;
        scan)
          echo "Scanning for WiFi networks..."

          if ! "$NMCLI" radio wifi | grep -q enabled; then
            echo "Enabling WiFi radio..."
            "$NMCLI" radio wifi on
          fi

          if ! "$NMCLI" device wifi rescan; then
            echo "Error: WiFi scan failed." >&2
            exit 1
          fi

          sleep 2

          echo
          echo "Available WiFi networks:"

          "$NMCLI" -f IN-USE,SSID,BSSID,CHAN,RATE,SIGNAL,SECURITY \
            device wifi list --rescan no
          ;;
        *)
          echo "Error: Unknown action: $ACTION" >&2
          echo "Available actions: up, down, toggle, list, status" >&2
          exit 1
          ;;
      esac
    '';

  };}
