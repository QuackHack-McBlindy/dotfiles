# dotfiles/bin/network/vpn.nix ⮞ https://github.com/quackhack-mcblindy/dotfiles
#  » ★ QuackHack-McBLindy.com ★ «
{
  self,
  lib,
  config,
  pkgs,
  ...
} : let
  wgQuick = "${pkgs.wireguard-tools}/bin/wg-quick";
in {
  yo.scripts.vpn = {
    description =  "Toggle WireGuard sate/config.";
    category = "🌐 Networking";
    parameters = [
      { name = "mode";   description = "up/down or toggle";   default = "toggle";
        values = [ "up" "down" "toggle" ]; }
      { name = "type";   description = "home/hide"; optional = true; default = "hide";
        values = [ "home" "hide" ]; }
    ];
    code = ''
      MODE=$mode
      TYPE=$type
      TOGGLE=$toggle

      CONFIG="/home/wgUser/$TYPE.conf"


      STATE_DIR="''${XDG_STATE_HOME:-$HOME/.local/state}/wireguard"
      STATE_FILE="$STATE_DIR/state.json"
      mkdir -p "$STATE_DIR"


      case "$MODE" in
        up)
          sudo ${wgQuick} up "$CONFIG"
          printf '%s\n' '{"text":"󰦝","alt":"up","tooltip":"VPN Connected"}' > "$STATE_FILE"
          ;;
        down)
          sudo ${wgQuick} down "$CONFIG"
          printf '%s\n' '{"text":"󰦞","alt":"down","tooltip":"VPN Disconnected"}' > "$STATE_FILE"
          ;;
        toggle)
          if [ "$(${pkgs.jq}/bin/jq -r '.alt' "$STATE_FILE" 2>/dev/null)" = "up" ]; then
            sudo ${wgQuick} down "$CONFIG" &&
            printf '%s\n' '{"text":"󰦞","alt":"down","tooltip":"VPN Disconnected"}' > "$STATE_FILE"
          else
            sudo ${wgQuick} up "$CONFIG" &&
            printf '%s\n' '{"text":"󰦝","alt":"up","tooltip":"VPN Connected"}' > "$STATE_FILE"
          fi
          ;;
      esac


      curl icanhazip.com
    '';

  };}
